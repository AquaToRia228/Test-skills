export interface Order {
  id: string;
  totalCents: number;
  createdAt: string; // ISO 8601
}

export interface ApiError {
  error: { category: "validation" | "not_found" | "internal"; isRetryable: boolean; message: string };
}

export async function listOrders(customerId: string): Promise<Order[] | ApiError> {
  try {
    if (!customerId) {
      return { error: { category: "validation", isRetryable: false, message: "customerId is required" } };
    }
    return [await getOrder(`${customerId}-1`)];
  } catch {
    return { error: { category: "internal", isRetryable: true, message: "Failed to list orders" } };
  }
}

export async function getOrder(id: string): Promise<Order> {
  if (!id) throw new Error("id is required");
  return { id, totalCents: 4999, createdAt: new Date().toISOString() };
}
