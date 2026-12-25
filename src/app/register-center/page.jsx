import Link from "next/link";
import { registerCenterAction } from "@/lib/actions";
import { CITIES } from "@/lib/utils";

export default async function RegisterCenterPage({ searchParams }) {
  const sp = await searchParams;
  return (
    <div className="container">
      <div className="auth-wrap wide card">
        <h1 style={{ marginTop: 0 }}>Register your service center</h1>
        <p style={{ color: "var(--muted)" }}>Add your workshop to Auto Care and start receiving online bookings.</p>
        {sp.error && <div className="error-box">{sp.error}</div>}
        <form action={registerCenterAction}>
          <div className="form-grid">
            <div>
              <label>Center name *</label>
              <input name="name" required placeholder="e.g. Babar Service" />
            </div>
            <div>
              <label>Owner name *</label>
              <input name="ownerName" required />
            </div>
            <div>
              <label>Email (login) *</label>
              <input name="email" type="email" required autoComplete="email" />
            </div>
            <div>
              <label>Password *</label>
              <input name="password" type="password" required minLength={6} autoComplete="new-password" />
            </div>
            <div>
              <label>Phone *</label>
              <input name="phone" required />
            </div>
            <div>
              <label>City *</label>
              <select name="city" defaultValue="Sangli">
                {CITIES.map((c) => <option key={c}>{c}</option>)}
              </select>
            </div>
          </div>
          <label>Address *</label>
          <input name="address" required placeholder="Street, area" />
          <label>About your center</label>
          <textarea name="description" rows={3} placeholder="What services do you specialise in?" />
          <button className="btn" type="submit" style={{ marginTop: 20 }}>Register Center</button>
        </form>
        <p style={{ fontSize: 14.5, marginTop: 16 }}>
          Already registered? <Link href="/login">Login</Link>
        </p>
      </div>
    </div>
  );
}
