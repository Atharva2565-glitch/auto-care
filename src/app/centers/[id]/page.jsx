import Link from "next/link";
import { notFound } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { inr } from "@/lib/utils";
import { addToCartAction } from "@/lib/actions";
import { getSession } from "@/lib/auth";
import { CenterAvatar, Stars, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function CenterDetailPage({ params }) {
  const { id } = await params;
  const session = await getSession();
  const center = await prisma.serviceCenter.findUnique({
    where: { id: Number(id) },
    include: { services: { orderBy: { price: "asc" } } },
  });
  if (!center) notFound();

  return (
    <div className="container" style={{ paddingBottom: 20 }}>
      <div className="dash-head">
        <div className="center-head">
          <CenterAvatar name={center.name} color={center.color} size={72} />
          <div>
            <h1 style={{ margin: "0 0 4px" }}>{center.name}</h1>
            <Stars rating={center.rating} /> <span style={{ color: "var(--muted)" }}>{center.rating} · {center.reviews} reviews</span>
          </div>
        </div>
        <Link href="/centers" className="btn secondary">All Centers</Link>
      </div>

      <div className="card" style={{ marginBottom: 26 }}>
        <p style={{ marginTop: 0 }}>{center.description}</p>
        <div className="meta">
          <span className="pill">📍 {center.address}, {center.city}</span>
          <span className="pill">🕘 {center.timings}</span>
          <span className="pill">📞 {center.phone}</span>
          <span className="pill">Owner: {center.ownerName}</span>
        </div>
        <Link href={`/customer/book?centerId=${center.id}`} className="btn">Book a Service</Link>
        {!session && (
          <span style={{ marginLeft: 12, color: "var(--muted)", fontSize: 14 }}>
            You&apos;ll be asked to <Link href="/login">login</Link> before booking.
          </span>
        )}
      </div>

      <h2>Services at {center.name}</h2>
      {center.services.length === 0 ? (
        <Empty title="No services listed yet">This center has not added services yet. Check back soon.</Empty>
      ) : (
        <div className="grid grid-3">
          {center.services.map((s) => (
            <div className="card" key={s.id}>
              <span className="pill">{s.category}</span>
              <h3>{s.name}</h3>
              <p>{s.description}</p>
              <div className="row-between">
                <span className="price">{inr(s.price)}</span>
                <span style={{ color: "var(--muted)", fontSize: 13 }}>{s.durationMins} mins</span>
              </div>
              <div style={{ display: "flex", gap: 8, marginTop: 12, flexWrap: "wrap" }}>
                <Link href={`/customer/book?centerId=${center.id}&serviceId=${s.id}`} className="btn sm">Book Now</Link>
                {session?.role === "CUSTOMER" && (
                  <form action={addToCartAction.bind(null, s.id)}>
                    <button className="btn sm secondary" type="submit">Add to Cart</button>
                  </form>
                )}
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
