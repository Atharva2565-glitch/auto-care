import Link from "next/link";
import { registerCustomerAction } from "@/lib/actions";
import { CITIES } from "@/lib/utils";

export default async function RegisterPage({ searchParams }) {
  const sp = await searchParams;
  return (
    <div className="container">
      <div className="auth-wrap card">
        <h1 style={{ marginTop: 0 }}>Create customer account</h1>
        {sp.error && <div className="error-box">{sp.error}</div>}
        <form action={registerCustomerAction}>
          <label>Full name *</label>
          <input name="name" required />
          <label>Email *</label>
          <input name="email" type="email" required autoComplete="email" />
          <label>Password *</label>
          <input name="password" type="password" required minLength={6} autoComplete="new-password" />
          <div className="form-grid">
            <div>
              <label>Mobile</label>
              <input name="phone" />
            </div>
            <div>
              <label>City</label>
              <select name="city" defaultValue="Sangli">
                {CITIES.map((c) => <option key={c}>{c}</option>)}
              </select>
            </div>
          </div>
          <label>Address</label>
          <input name="address" placeholder="e.g. Vishrambag, Sangli" />
          <button className="btn" type="submit" style={{ width: "100%", justifyContent: "center", marginTop: 20 }}>Register</button>
        </form>
        <p style={{ fontSize: 14.5, marginTop: 16 }}>
          Already registered? <Link href="/login">Login</Link>
        </p>
      </div>
    </div>
  );
}
