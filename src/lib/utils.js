export const inr = (n) => "₹" + Number(n || 0).toLocaleString("en-IN");

export const STATUSES = ["PENDING", "CONFIRMED", "IN_PROGRESS", "COMPLETED", "CANCELLED"];
export const STATUS_LABEL = {
  PENDING: "Pending",
  CONFIRMED: "Confirmed",
  IN_PROGRESS: "In Progress",
  COMPLETED: "Completed",
  CANCELLED: "Cancelled",
};

export const TIME_SLOTS = ["09:00 AM", "10:00 AM", "11:00 AM", "12:00 PM", "02:00 PM", "04:00 PM", "06:00 PM"];
export const CITIES = ["Sangli", "Miraj", "Kupwad", "Islampur", "Tasgaon"];
export const CATEGORIES = [
  "General Service",
  "Car Wash & Detailing",
  "Engine & Diagnostics",
  "Denting & Painting",
  "Brake & Safety",
  "AC Service",
  "Alignment & Balancing",
];

export function moneyCalc(subtotal) {
  const discount = subtotal >= 5000 ? Math.round(subtotal * 0.05) : 0;
  const taxable = subtotal - discount;
  const gst = Math.round(taxable * 0.18);
  return { subtotal, discount, gst, total: taxable + gst };
}

export function initials(name) {
  return (name || "?")
    .split(/\s+/)
    .slice(0, 2)
    .map((w) => w[0]?.toUpperCase())
    .join("");
}
