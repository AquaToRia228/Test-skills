export interface Order {
  id: string;
  totalCents: number;
  createdAt: string; // ISO 8601
}

export async function getOrder(id: string): Promise<Order> {
  if (!id) throw new Error("id is required");
  return { id, totalCents: 4999, createdAt: new Date().toISOString() };
}
