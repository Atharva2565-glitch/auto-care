import Link from "next/link";
import { prisma } from "@/lib/prisma";
import { inr, CATEGORIES } from "@/lib/utils";
import { Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function ServicesPage({ searchParams }) {
  const sp = await searchParams;
  const q = (sp.q || "").trim();
  const category = sp.category || "";
  const services = await prisma.service.findMany({
    where: {
      ...(category ? { category } : {}),
      ...(q ? { OR: [{ name: { contains: q } }, { description: { contains: q } }] } : {}),
    },
    orderBy: { price: "asc" },
    include: { center: true },
    take: 60,
  });

  return (
    <div className="container" style={{ paddingBottom: 20 }}>
      <div className="dash-head">
        <div>
          <h1>All Services</h1>
          <p style={{ color: "var(--muted)", margin: "6px 0 0" }}>Compare prices across verified Sangli–Miraj centers.</p>
        </div>
      </div>
      <form className="searchbar" method="get">
        <input name="q" placeholder="Search services…" defaultValue={q} />
        <select name="category" defaultValue={category}>
          <option value="">All categories</option>
          {CATEGORIES.map((c) => <option key={c} value={c}>{c}</option>)}
        </select>
        <button className="btn" type="submit">Search</button>
        <Link href="/services" className="btn secondary">Reset</Link>
      </form>

      {services.length === 0 ? (
        <Empty title="No services found">Try another category or search term.</Empty>
      ) : (
        <div className="grid grid-3">
          {services.map((s) => (
            <div className="card" key={s.id}>
              <span className="pill">{s.category}</span>
              <h3>{s.name}</h3>
              <p>{s.description}</p>
              <div className="row-between">
                <span className="price">{inr(s.price)}</span>
                <span style={{ color: "var(--muted)", fontSize: 13 }}>{s.durationMins} mins</span>
              </div>
              <p style={{ marginTop: 6 }}>at <Link href={`/centers/${s.centerId}`}>{s.center.name}</Link> · {s.center.city}</p>
              <Link href={`/customer/book?centerId=${s.centerId}&serviceId=${s.id}`} className="btn sm">Book Now</Link>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
