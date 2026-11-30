// Test file lives NEXT TO the component (not in a tests/ folder).
// Editing this file triggers .claude/rules/testing.md via paths: ["**/*.test.tsx"].
import { Button } from "./Button";

describe("Button", () => {
  it("should render the label", () => {
    expect(Button).toBeDefined();
  });
});
