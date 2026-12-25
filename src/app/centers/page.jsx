import Link from "next/link";
import { prisma } from "@/lib/prisma";
import { CITIES } from "@/lib/utils";
import { CenterAvatar, Stars, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function CentersPage({ searchParams }) {
  const sp = await searchParams;
  const q = (sp.q || "").trim();
  const city = sp.city || "";
  const centers = await prisma.serviceCenter.findMany({
    where: {
      ...(city ? { city } : {}),
      ...(q ? { OR: [{ name: { contains: q } }, { address: { contains: q } }, { description: { contains: q } }] } : {}),
    },
    orderBy: { rating: "desc" },
    include: { services: true, _count: { select: { bookings: true } } },
  });

  return (
    <div className="container" style={{ paddingBottom: 20 }}>
      <div className="dash-head">
        <div>
          <h1>Service Centers</h1>
          <p style={{ color: "var(--muted)", margin: "6px 0 0" }}>Trusted workshops in Sangli, Miraj and nearby areas.</p>
        </div>
      </div>
      {sp.error && <div className="error-box">{sp.error}</div>}
      <form className="searchbar" method="get">
        <input name="q" placeholder="Search by name, area, service…" defaultValue={q} />
        <select name="city" defaultValue={city}>
          <option value="">All cities</option>
          {CITIES.map((c) => <option key={c} value={c}>{c}</option>)}
        </select>
        <button className="btn" type="submit">Search</button>
        <Link href="/centers" className="btn secondary">Reset</Link>
      </form>

      {centers.length === 0 ? (
        <Empty title="No centers found">Try a different city or search term.</Empty>
      ) : (
        <div className="grid grid-3">
          {centers.map((c) => (
            <div className="card" key={c.id}>
              <div className="center-head">
                <CenterAvatar name={c.name} color={c.color} />
                <div>
                  <h3 style={{ margin: 0 }}>{c.name}</h3>
                  <Stars rating={c.rating} /> <span style={{ color: "var(--muted)", fontSize: 13 }}>{c.rating} · {c.reviews} reviews</span>
                </div>
              </div>
              <p>{c.description}</p>
              <div className="meta">
                <span className="pill">{c.city}</span>
                <span className="pill">{c.address}</span>
                <span className="pill">{c.services.length} services</span>
                <span className="pill">{c._count.bookings} bookings</span>
              </div>
              <p style={{ fontSize: 13.5 }}>🕘 {c.timings} &nbsp;·&nbsp; 📞 {c.phone}</p>
              <Link href={`/centers/${c.id}`} className="btn sm">View Services &amp; Book</Link>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
