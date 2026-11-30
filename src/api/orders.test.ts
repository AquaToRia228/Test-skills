import { listOrders } from "./orders";

describe("listOrders", () => {
  it("should return the customer's orders", async () => {
    const result = await listOrders("cust42");
    expect(Array.isArray(result)).toBe(true);
    expect(result).toHaveLength(1);
    expect((result as { id: string }[])[0].id).toBe("cust42-1");
  });

  it("should return a non-retryable validation error when customerId is empty", async () => {
    const result = await listOrders("");
    expect(result).toEqual({
      error: { category: "validation", isRetryable: false, message: "customerId is required" },
    });
  });
});
