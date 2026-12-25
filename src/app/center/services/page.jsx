import { redirect } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";
import { inr, CATEGORIES } from "@/lib/utils";
import { saveServiceAction, deleteServiceAction } from "@/lib/actions";
import { Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function CenterServicesPage({ searchParams }) {
  const sp = await searchParams;
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  const editing = sp.edit ? await prisma.service.findFirst({ where: { id: Number(sp.edit), centerId: session.centerId } }) : null;
  const services = await prisma.service.findMany({ where: { centerId: session.centerId }, orderBy: { price: "asc" } });

  return (
    <>
      <div className="dash-head"><h1 style={{ margin: 0 }}>{editing ? "Edit Service" : "Add Service"}</h1></div>
      {sp.ok && <div className="ok-box">{sp.ok}</div>}
      <form action={saveServiceAction} className="card" style={{ maxWidth: 760 }}>
        {editing && <input type="hidden" name="id" value={editing.id} />}
        <div className="form-grid">
          <div>
            <label>Service name *</label>
            <input name="name" required defaultValue={editing?.name || ""} />
          </div>
          <div>
            <label>Category *</label>
            <select name="category" defaultValue={editing?.category || CATEGORIES[0]}>
              {CATEGORIES.map((c) => <option key={c}>{c}</option>)}
            </select>
          </div>
          <div>
            <label>Price (₹) *</label>
            <input name="price" type="number" min="1" required defaultValue={editing?.price ?? ""} />
          </div>
          <div>
            <label>Duration (minutes)</label>
            <input name="durationMins" type="number" min="5" defaultValue={editing?.durationMins ?? 60} />
          </div>
        </div>
        <label>Description</label>
        <textarea name="description" rows={3} required defaultValue={editing?.description || ""} />
        <button className="btn" type="submit" style={{ marginTop: 18 }}>{editing ? "Update Service" : "Add Service"}</button>
        {editing && <a href="/center/services" className="btn secondary" style={{ marginLeft: 10 }}>Cancel edit</a>}
      </form>

      <h2 style={{ marginTop: 36 }}>Your services ({services.length})</h2>
      {services.length === 0 ? (
        <Empty title="No services yet">Add your first service using the form above.</Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>Service</th><th>Category</th><th>Price</th><th>Duration</th><th>Actions</th></tr></thead>
            <tbody>
              {services.map((s) => (
                <tr key={s.id}>
                  <td>{s.name}<br /><span style={{ color: "var(--muted)", fontSize: 12.5 }}>{s.description}</span></td>
                  <td>{s.category}</td>
                  <td>{inr(s.price)}</td>
                  <td>{s.durationMins} min</td>
                  <td>
                    <div style={{ display: "flex", gap: 8 }}>
                      <a href={`/center/services?edit=${s.id}`} className="btn sm secondary">Edit</a>
                      <form action={deleteServiceAction}>
                        <input type="hidden" name="id" value={s.id} />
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
