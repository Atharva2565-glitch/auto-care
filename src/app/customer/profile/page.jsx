import { redirect } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";
import { updateProfileAction } from "@/lib/actions";
import { CITIES } from "@/lib/utils";

export const dynamic = "force-dynamic";

export default async function ProfilePage({ searchParams }) {
  const sp = await searchParams;
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  const user = await prisma.user.findUnique({ where: { id: session.id } });

  return (
    <div style={{ maxWidth: 640 }}>
      <div className="dash-head"><h1 style={{ margin: 0 }}>Edit Profile</h1></div>
      {sp.ok && <div className="ok-box">{sp.ok}</div>}
      <form action={updateProfileAction} className="card">
        <label>Full name</label>
        <input name="name" defaultValue={user?.name || ""} required />
        <label>Email</label>
        <input value={user?.email || ""} disabled />
        <p className="field-hint">Email is your login ID and cannot be changed here.</p>
        <label>Mobile</label>
        <input name="phone" defaultValue={user?.phone || ""} />
        <label>City</label>
        <select name="city" defaultValue={user?.city || "Sangli"}>
          {CITIES.map((c) => <option key={c}>{c}</option>)}
        </select>
        <label>Address</label>
        <input name="address" defaultValue={user?.address || ""} />
        <button className="btn" type="submit" style={{ marginTop: 20 }}>Save Changes</button>
      </form>
    </div>
  );
}
