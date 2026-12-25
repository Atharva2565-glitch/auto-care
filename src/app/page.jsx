import Link from "next/link";
import { prisma } from "@/lib/prisma";
import { inr, CATEGORIES } from "@/lib/utils";
import { CenterAvatar, Stars } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function HomePage() {
  const [centerCount, serviceCount, bookingCount, centers, services] = await Promise.all([
    prisma.serviceCenter.count(),
    prisma.service.count(),
    prisma.booking.count(),
    prisma.serviceCenter.findMany({ orderBy: { rating: "desc" }, take: 3, include: { services: true } }),
    prisma.service.findMany({ take: 6, include: { center: true } }),
  ]);

  return (
    <>
      <section className="hero">
        <div className="container">
          <span className="kicker">Trusted Vehicle Care · Sangli–Miraj</span>
          <h1>Complete Auto Care,<br />Under One Roof</h1>
          <p>
            Book reliable maintenance and repair from verified local service centers.
            Transparent pricing, pickup &amp; drop, and online payment — COD, UPI or card.
          </p>
          <div className="hero-actions">
            <Link href="/centers" className="btn">Find a Service Center</Link>
            <Link href="/services" className="btn secondary">Browse Services</Link>
          </div>
          <div className="hero-stats">
            <div><b>{centerCount}+</b><span>Service centers</span></div>
            <div><b>{serviceCount}+</b><span>Services listed</span></div>
            <div><b>{bookingCount}+</b><span>Bookings completed</span></div>
            <div><b>4.6★</b><span>Average rating</span></div>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="container">
          <div className="center-title">
            <span className="kicker" style={{ background: "#fff7ed", color: "#9a3412" }}>What we offer</span>
            <h2>Our Services</h2>
            <p className="sub">Everything your vehicle needs, handled by trusted professionals.</p>
          </div>
          <div className="grid grid-3">
            {CATEGORIES.slice(0, 6).map((c) => (
              <div className="card" key={c}>
                <h3>{c}</h3>
                <p>
                  {c === "General Service" && "Routine maintenance, oil changes and inspections to keep you running safely."}
                  {c === "Car Wash & Detailing" && "Thorough cleaning, polishing and detailing inside and out."}
                  {c === "Engine & Diagnostics" && "Expert engine repairs and advanced diagnostics with precision."}
                  {c === "Denting & Painting" && "Professional dent removal and paintwork to restore the finish."}
                  {c === "Brake & Safety" && "Brake inspection, repairs and complete safety checks."}
                  {c === "AC Service" && "Cooling checks, gas filling and AC repair for summer comfort."}
                </p>
                <Link href={`/services?category=${encodeURIComponent(c)}`}>View services →</Link>
              </div>
            ))}
          </div>
        </div>
      </section>

      <section className="section" style={{ paddingTop: 0 }}>
        <div className="container">
          <div className="row-between">
            <div>
              <h2 style={{ margin: "0 0 6px" }}>Top-rated centers</h2>
              <p style={{ color: "var(--muted)", margin: 0 }}>Verified workshops near you.</p>
            </div>
            <Link href="/centers" className="btn secondary">View all centers</Link>
          </div>
          <div className="grid grid-3" style={{ marginTop: 24 }}>
            {centers.map((c) => (
              <div className="card" key={c.id}>
                <div className="center-head">
                  <CenterAvatar name={c.name} color={c.color} />
                  <div>
                    <h3 style={{ margin: 0 }}>{c.name}</h3>
                    <Stars rating={c.rating} /> <span style={{ color: "var(--muted)", fontSize: 13 }}>{c.rating} ({c.reviews})</span>
                  </div>
                </div>
                <p>{c.description}</p>
                <div className="meta">
                  <span className="pill">{c.city}</span>
                  <span className="pill">{c.services.length} services</span>
                </div>
                <Link href={`/centers/${c.id}`} className="btn sm">View &amp; Book</Link>
              </div>
            ))}
          </div>

          <h2 style={{ marginTop: 54 }}>Popular services</h2>
          <div className="grid grid-3">
            {services.map((s) => (
              <div className="card" key={s.id}>
                <span className="pill">{s.category}</span>
                <h3>{s.name}</h3>
                <p>{s.description}</p>
                <div className="row-between">
                  <span className="price">{inr(s.price)}</span>
                  <span style={{ color: "var(--muted)", fontSize: 13 }}>{s.durationMins} min</span>
                </div>
                <p style={{ marginTop: 4 }}>at <Link href={`/centers/${s.centerId}`}>{s.center.name}</Link></p>
              </div>
            ))}
          </div>
        </div>
      </section>

      <section className="section" style={{ paddingTop: 0 }}>
        <div className="container">
          <div style={{ background: "linear-gradient(135deg,var(--navy),var(--navy2))", color: "#fff", borderRadius: 18, padding: "44px 36px" }} className="row-between">
            <div>
              <h2 style={{ margin: "0 0 8px" }}>Own a service center?</h2>
              <p style={{ margin: 0, color: "#c7d9ec" }}>Register free and start receiving online bookings today.</p>
            </div>
            <Link href="/register-center" className="btn">Register Your Center</Link>
          </div>
        </div>
      </section>
    </>
  );
}
