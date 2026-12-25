import { prisma } from "@/lib/prisma";
import { deleteUserAction } from "@/lib/actions";
import { Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function AdminCustomersPage({ searchParams }) {
  const sp = await searchParams;
  const customers = await prisma.user.findMany({
    where: { role: "CUSTOMER" },
    orderBy: { createdAt: "desc" },
    include: { _count: { select: { bookings: true } } },
  });

  return (
    <>
      <div className="dash-head"><h1 style={{ margin: 0 }}>Customers</h1></div>
      {sp.ok && <div className="ok-box">{sp.ok}</div>}
      {customers.length === 0 ? (
        <Empty title="No customers yet">Customers appear here after they register.</Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>Name</th><th>Email</th><th>Phone</th><th>City</th><th>Bookings</th><th>Joined</th><th>Actions</th></tr></thead>
            <tbody>
              {customers.map((u) => (
                <tr key={u.id}>
                  <td><b>{u.name}</b></td>
                  <td>{u.email}</td>
                  <td>{u.phone || "—"}</td>
                  <td>{u.city || "—"}</td>
                  <td>{u._count.bookings}</td>
                  <td>{new Date(u.createdAt).toLocaleDateString("en-IN")}</td>
                  <td>
                    <form action={deleteUserAction}>
                      <input type="hidden" name="id" value={u.id} />
                      <button className="btn sm danger" type="submit">Delete</button>
                    </form>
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
