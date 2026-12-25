import Link from "next/link";
import { redirect } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";
import { inr } from "@/lib/utils";
import { removeCartAction } from "@/lib/actions";
import { Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function CartPage() {
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  const items = await prisma.cartItem.findMany({
    where: { userId: session.id },
    include: { service: { include: { center: true } } },
    orderBy: { id: "asc" },
  });

  const byCenter = new Map();
  for (const it of items) {
    const key = it.service.centerId;
    if (!byCenter.has(key)) byCenter.set(key, { center: it.service.center, rows: [] });
    byCenter.get(key).rows.push(it);
  }

  return (
    <>
      <div className="dash-head"><h1 style={{ margin: 0 }}>My Cart</h1></div>
      {items.length === 0 ? (
        <Empty title="Your cart is empty">
          Browse centers and add services to your cart.
          <div style={{ marginTop: 14 }}><Link href="/centers" className="btn">Find a Center</Link></div>
        </Empty>
      ) : (
        [...byCenter.values()].map(({ center, rows }) => (
          <div className="card" key={center.id} style={{ marginBottom: 20 }}>
            <div className="row-between">
              <h3 style={{ margin: 0 }}>{center.name} <span style={{ color: "var(--muted)", fontWeight: 500, fontSize: 14 }}>· {center.city}</span></h3>
              <Link href={`/customer/book?centerId=${center.id}`} className="btn sm">Checkout at this center</Link>
            </div>
            <div className="table-wrap" style={{ boxShadow: "none", marginTop: 14 }}>
              <table>
                <thead><tr><th>Service</th><th>Category</th><th>Price</th><th></th></tr></thead>
                <tbody>
                  {rows.map((it) => (
                    <tr key={it.id}>
                      <td>{it.service.name}</td>
                      <td>{it.service.category}</td>
                      <td>{inr(it.service.price)}</td>
                      <td>
                        <form action={removeCartAction}>
                          <input type="hidden" name="id" value={it.id} />
                          <button className="btn sm danger" type="submit">Remove</button>
                        </form>
                      </td>
                    </tr>
                  ))}
                  <tr>
                    <td colSpan={2}><b>Subtotal (before GST)</b></td>
                    <td colSpan={2}><b>{inr(rows.reduce((s, r) => s + r.service.price, 0))}</b></td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        ))
      )}
    </>
  );
}
