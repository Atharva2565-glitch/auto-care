import Link from "next/link";
import { prisma } from "@/lib/prisma";
import { deleteCenterAction } from "@/lib/actions";
import { Stars, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function AdminCentersPage({ searchParams }) {
  const sp = await searchParams;
  const centers = await prisma.serviceCenter.findMany({
    orderBy: { createdAt: "desc" },
    include: { _count: { select: { services: true, bookings: true } } },
  });

  return (
    <>
      <div className="dash-head"><h1 style={{ margin: 0 }}>Service Centers</h1></div>
      {sp.ok && <div className="ok-box">{sp.ok}</div>}
      {centers.length === 0 ? (
        <Empty title="No centers registered yet">Centers can register from the “Register Your Center” page.</Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>Center</th><th>Owner / Contact</th><th>Rating</th><th>Services</th><th>Bookings</th><th>Actions</th></tr></thead>
            <tbody>
              {centers.map((c) => (
                <tr key={c.id}>
                  <td><b>{c.name}</b><br /><span style={{ color: "var(--muted)", fontSize: 12.5 }}>{c.address}, {c.city}</span></td>
                  <td>{c.ownerName}<br />{c.email}<br />{c.phone}</td>
                  <td><Stars rating={c.rating} /> {c.rating}</td>
                  <td>{c._count.services}</td>
                  <td>{c._count.bookings}</td>
                  <td>
                    <div style={{ display: "flex", gap: 8 }}>
                      <Link href={`/centers/${c.id}`} className="btn sm secondary">View</Link>
                      <form action={deleteCenterAction} onSubmit={undefined}>
                        <input type="hidden" name="id" value={c.id} />
                        <button className="btn sm danger" type="submit">Delete</button>
                      </form>
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </>
  );
}
