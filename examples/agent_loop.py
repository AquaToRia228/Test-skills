"""Minimal agentic loop showing stop_reason handling and tool_choice options.

pip install anthropic   |   set ANTHROPIC_API_KEY=...
"""
import anthropic

client = anthropic.Anthropic()

TOOLS = [
    {
        "name": "lookup_order",
        "description": (
            "Retrieve order details by order number (format: '#12345'). "
            "Use for questions about order status, items, shipping or returns. "
            "Do NOT use for customer profile questions - use get_customer instead."
        ),
        "input_schema": {
            "type": "object",
            "properties": {"order_id": {"type": "string"}},
            "required": ["order_id"],
        },
    }
]


def run_tool(name, args):
    if name == "lookup_order":
        return {"order_id": args["order_id"], "status": "shipped", "shipped_at": "2026-11-20"}
    return {"isError": True, "errorCategory": "validation", "isRetryable": False,
            "message": f"Unknown tool {name}"}


def agent(user_text):
    messages = [{"role": "user", "content": user_text}]
    while True:
        resp = client.messages.create(
            model="claude-sonnet-5-5",
            max_tokens=1024,
            tools=TOOLS,
            # tool_choice options (exam!):
            #   {"type": "auto"}                          -> may reply with plain text
            #   {"type": "any"}                           -> must call SOME tool
            #   {"type": "tool", "name": "lookup_order"}  -> must call THIS tool
            tool_choice={"type": "auto"},
            messages=messages,
        )
        messages.append({"role": "assistant", "content": resp.content})

        # CORRECT termination: driven by stop_reason, not by text content,
        # not by parsing "DONE", not by an iteration cap.
        if resp.stop_reason == "end_turn":
            return "".join(b.text for b in resp.content if b.type == "text")

        if resp.stop_reason == "tool_use":
            results = []
            for block in resp.content:
                if block.type == "tool_use":
                    results.append({
                        "type": "tool_result",
                        "tool_use_id": block.id,
                        "content": str(run_tool(block.name, block.input)),
                    })
            # Append results so the model can reason about the next step.
            messages.append({"role": "user", "content": results})
            continue

        return f"Stopped: {resp.stop_reason}"  # e.g. max_tokens


if __name__ == "__main__":
    print(agent("Where is my order #12345?"))
