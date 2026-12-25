import Link from "next/link";

export default function AboutPage() {
  return (
    <div className="container" style={{ paddingTop: 44, paddingBottom: 20, maxWidth: 860 }}>
      <span className="kicker" style={{ background: "#fff7ed", color: "#9a3412" }}>About Auto Care</span>
      <h1 style={{ fontSize: 38, margin: "14px 0 16px" }}>Reliable vehicle care, made simple.</h1>
      <p style={{ lineHeight: 1.9, color: "var(--muted)", fontSize: 17 }}>
        Auto Care connects vehicle owners in Sangli, Miraj, Kupwad, Islampur and Tasgaon with trusted
        local service centers. Browse verified workshops, compare transparent prices, book a slot with
        pickup &amp; drop, and pay online by UPI, card, or cash on delivery.
      </p>
      <div className="grid grid-2" style={{ marginTop: 26 }}>
        <div className="card">
          <h3>For Vehicle Owners</h3>
          <p>Verified centers, clear pricing with GST bill, booking tracking and customer support — all in one place.</p>
        </div>
        <div className="card">
          <h3>For Service Centers</h3>
          <p>Free registration, online bookings, a simple dashboard to manage services and update job status.</p>
        </div>
        <div className="card">
          <h3>Why choose us</h3>
          <p>Verified workshops · Transparent pricing · Easy online booking · Pickup &amp; drop support.</p>
        </div>
        <div className="card">
          <h3>Visit us</h3>
          <p>Vishrambag, Sangli, Maharashtra<br />Mon–Sat: 9:00 AM – 8:00 PM</p>
        </div>
      </div>
      <div style={{ marginTop: 30, display: "flex", gap: 12, flexWrap: "wrap" }}>
        <Link href="/centers" className="btn">Find a Center</Link>
        <Link href="/register-center" className="btn secondary">Register Your Center</Link>
      </div>
    </div>
  );
}
