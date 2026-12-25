// Auto Care - GitHub Pages demo (static frontend only)
// Data + cart/login stored in browser localStorage. Real ASP.NET project is in repo root.

var CENTERS = [
  { id: 1, name: "Babar Service", city: "Miraj", address: "Station Road, Miraj", rating: 4.8, reviews: 132, phone: "9822011223", color: "#123a5f", desc: "Multi-brand car repair and periodic servicing with pickup & drop facility." },
  { id: 2, name: "Shree Service", city: "Sangli", address: "100 Feet Road, Vishrambag", rating: 4.7, reviews: 98, phone: "9822022334", color: "#7c2d12", desc: "Trusted family workshop for engine work, denting-painting and general service." },
  { id: 3, name: "Balaji Service Center", city: "Sangli", address: "College Road, Sangli", rating: 4.6, reviews: 87, phone: "9822033445", color: "#14532d", desc: "Denting, painting and complete car care under one roof." },
  { id: 4, name: "Mahavir Service", city: "Sangli", address: "Haripur Road, Sangli", rating: 4.9, reviews: 210, phone: "9822066778", color: "#0f766e", desc: "Premium diagnostics and mechanical repair with genuine parts warranty." },
  { id: 5, name: "Datta Service", city: "Islampur", address: "Islampur Road", rating: 4.4, reviews: 52, phone: "9822055667", color: "#831843", desc: "Car spa, wash, polishing and AC service specialists." },
  { id: 6, name: "New Lucky Service", city: "Tasgaon", address: "Main Road, Tasgaon", rating: 4.2, reviews: 35, phone: "9822088990", color: "#1e3a8a", desc: "Affordable car wash, servicing and mechanical repairs." }
];

var SERVICES = [
  { id: 1, centerId: 1, name: "General Periodic Service", category: "General Service", price: 2499, mins: 120, desc: "Oil, filters, brakes check, washing and complete inspection." },
  { id: 2, centerId: 1, name: "Car Wash & Interior Cleaning", category: "Car Wash & Detailing", price: 499, mins: 45, desc: "Exterior wash, vacuum, dashboard polish and tyre shine." },
  { id: 3, centerId: 2, name: "Engine Diagnostics (OBD Scan)", category: "Engine & Diagnostics", price: 999, mins: 60, desc: "Full vehicle scan with fault codes and report." },
  { id: 4, centerId: 2, name: "Denting & Painting (per panel)", category: "Denting & Painting", price: 2999, mins: 240, desc: "Dent removal and matching paint for one panel." },
  { id: 5, centerId: 3, name: "Brake Pads Replacement", category: "Brake & Safety", price: 1799, mins: 60, desc: "Front brake pads replacement with cleaning & adjustment." },
  { id: 6, centerId: 3, name: "Complete AC Service & Gas Filling", category: "AC Service", price: 1199, mins: 90, desc: "AC cooling check, gas top-up and filter cleaning." },
  { id: 7, centerId: 4, name: "Engine Oil Change", category: "Engine & Diagnostics", price: 1499, mins: 45, desc: "Genuine engine oil + oil filter replacement." },
  { id: 8, centerId: 4, name: "Wheel Alignment & Balancing", category: "Alignment & Balancing", price: 699, mins: 40, desc: "3D alignment and balancing for all four wheels." },
  { id: 9, centerId: 5, name: "Premium Detailing & Polishing", category: "Car Wash & Detailing", price: 1999, mins: 150, desc: "Machine polish, scratch removal and paint protection." },
  { id: 10, centerId: 6, name: "General Periodic Service", category: "General Service", price: 2299, mins: 120, desc: "Complete periodic maintenance at best price." }
];

function money(n) { return "₹" + Number(n).toLocaleString("en-IN"); }
function centerName(id) { var c = CENTERS.filter(function (x) { return x.id == id; })[0]; return c ? c.name : ""; }
function initials(name) { return name.split(" ").slice(0, 2).map(function (w) { return w[0]; }).join("").toUpperCase(); }

function getCart() { return JSON.parse(localStorage.getItem("ac_cart") || "[]"); }
function addToCart(serviceId) {
  var cart = getCart();
  if (cart.indexOf(serviceId) === -1) cart.push(serviceId);
  localStorage.setItem("ac_cart", JSON.stringify(cart));
  alert("Added to cart successfully!");
  window.location.href = "cart.html";
}
function removeFromCart(serviceId) {
  var cart = getCart().filter(function (id) { return id !== serviceId; });
  localStorage.setItem("ac_cart", JSON.stringify(cart));
  renderCart();
}

function billCalc(subtotal) {
  var discount = subtotal >= 5000 ? Math.round(subtotal * 0.05) : 0;
  var taxable = subtotal - discount;
  var gst = Math.round(taxable * 0.18);
  var ship = Math.round(taxable * 0.02);
  return { subtotal: subtotal, discount: discount, gst: gst, ship: ship, total: taxable + gst + ship };
}

function updateNav() {
  var u = JSON.parse(localStorage.getItem("ac_user") || "null");
  var el = document.getElementById("loginLink");
  if (el && u) el.textContent = "Welcome, " + u.name;
  var cart = document.getElementById("cartCount");
  if (cart) cart.textContent = getCart().length;
}
document.addEventListener("DOMContentLoaded", updateNav);
