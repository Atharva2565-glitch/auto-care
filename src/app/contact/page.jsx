import { contactAction, submitFeedbackAction } from "@/lib/actions";

export default async function ContactPage({ searchParams }) {
  const sp = await searchParams;
  return (
    <div className="container" style={{ paddingTop: 40, paddingBottom: 20, maxWidth: 980 }}>
      <h1 style={{ marginBottom: 6 }}>Contact Us</h1>
      <p style={{ color: "var(--muted)" }}>Vishrambag, Sangli, Maharashtra · Mon–Sat 9 AM – 8 PM · support@autocare.example</p>
      {sp.ok && <div className="ok-box">{sp.ok}</div>}

      <div className="grid grid-2" style={{ marginTop: 26, alignItems: "start" }}>
        <form action={contactAction} className="card">
          <h3 style={{ marginTop: 0 }}>Send an enquiry</h3>
          <label>Your name *</label>
          <input name="name" required />
          <label>Email *</label>
          <input name="email" type="email" required />
          <label>Phone</label>
          <input name="phone" />
          <label>Message *</label>
          <textarea name="message" rows={4} required />
          <button className="btn" type="submit" style={{ marginTop: 18 }}>Send Message</button>
        </form>

        <form action={submitFeedbackAction} className="card">
          <h3 style={{ marginTop: 0 }}>Leave feedback</h3>
          <label>Your name</label>
          <input name="name" placeholder="Only needed if you are not logged in" />
          <label>Rating (1–5) *</label>
          <select name="rating" defaultValue="5">
            {[5, 4, 3, 2, 1].map((n) => <option key={n} value={n}>{n} ★</option>)}
          </select>
          <label>Your experience *</label>
          <textarea name="message" rows={4} required placeholder="How was your service experience?" />
          <button className="btn secondary" type="submit" style={{ marginTop: 18 }}>Submit Feedback</button>
        </form>
      </div>
    </div>
  );
}
