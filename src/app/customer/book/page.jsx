import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";
import { inr, TIME_SLOTS } from "@/lib/utils";
import { createBookingAction } from "@/lib/actions";

export const dynamic = "force-dynamic";

export default async function BookPage({ searchParams }) {
  const sp = await searchParams;
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  const centerId = Number(sp.centerId || 0);
  if (!centerId) redirect("/centers?error=Please+choose+a+service+center+first");
  const center = await prisma.serviceCenter.findUnique({
    where: { id: centerId },
    include: { services: { orderBy: { price: "asc" } } },
  });
  if (!center) notFound();

  // Pre-select: ?serviceId= if given, else all of this center's items already in cart.
  const cart = await prisma.cartItem.findMany({
    where: { userId: session.id, service: { centerId } },
    select: { serviceId: true },
  });
  const preselected = new Set(cart.map((c) => c.serviceId));
  if (sp.serviceId) preselected.add(Number(sp.serviceId));

  const today = new Date().toISOString().slice(0, 10);

  return (
    <div style={{ maxWidth: 860, margin: "0 auto", paddingBottom: 30 }}>
      <div className="dash-head">
        <div>
          <h1>Book at {center.name}</h1>
          <p style={{ color: "var(--muted)", margin: "6px 0 0" }}>{center.address}, {center.city} · {center.timings}</p>
        </div>
      </div>
      {sp.error && <div className="error-box">{sp.error}</div>}

      <form action={createBookingAction} className="card">
        <input type="hidden" name="centerId" value={center.id} />
        <h3 style={{ marginTop: 0 }}>1. Select services</h3>
        {center.services.length === 0 ? (
          <p style={{ color: "var(--muted)" }}>This center has no services listed yet.</p>
        ) : (
          center.services.map((s) => (
            <label className="checkrow" key={s.id}>
              <input type="checkbox" name="serviceIds" value={s.id} defaultChecked={preselected.has(s.id)} />
              <span style={{ flex: 1 }}>
                <b>{s.name}</b>
                <p>{s.description} · {s.durationMins} mins</p>
              </span>
              <b>{inr(s.price)}</b>
            </label>
          ))
        )}
        <p className="field-hint">GST 18% applies. 5% discount on subtotals ₹5,000+ (auto-calculated on your bill).</p>

        <h3>2. Pickup &amp; vehicle</h3>
        <div className="form-grid">
          <div>
            <label>Pickup date *</label>
            <input type="date" name="date" required min={today} defaultValue={today} />
          </div>
          <div>
            <label>Time slot *</label>
            <select name="timeSlot" defaultValue="10:00 AM">
              {TIME_SLOTS.map((t) => <option key={t}>{t}</option>)}
            </select>
          </div>
          <div>
            <label>Vehicle name *</label>
            <input name="vehicleName" required placeholder="e.g. Maruti Swift VDi" />
          </div>
          <div>
            <label>Vehicle number *</label>
            <input name="vehicleNumber" required placeholder="MH-10 AB 1234" />
          </div>
        </div>
        <label>Pickup address *</label>
        <input name="pickupAddress" required placeholder="Where should we pick up the vehicle?" />
        <label>Notes for center (optional)</label>
        <textarea name="notes" rows={2} placeholder="Any specific issue, noise, scratch…" />

        <h3>3. Payment (demo)</h3>
        <label className="checkrow">
          <input type="radio" name="paymentMode" value="COD" defaultChecked />
          <span><b>Cash on Delivery / at center</b><p>Pay after service is completed.</p></span>
        </label>
        <label className="checkrow">
          <input type="radio" name="paymentMode" value="UPI" />
          <span><b>UPI (GPay / PhonePe / Paytm)</b><p>Demo mode — no real money moves. Marked paid instantly.</p></span>
        </label>
        <label className="checkrow">
          <input type="radio" name="paymentMode" value="CARD" />
          <span><b>Card (Demo Checkout)</b><p>Simulated Stripe checkout for this demo build.</p></span>
        </label>

        <button className="btn" type="submit" style={{ marginTop: 20 }}>Confirm Booking</button>
        <Link href={`/centers/${center.id}`} className="btn secondary" style={{ marginLeft: 10 }}>Back to center</Link>
      </form>
    </div>
  );
}
