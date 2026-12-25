"use client";
export default function PrintButton() {
  return (
    <button type="button" className="btn dark no-print" onClick={() => window.print()}>
      Print Bill
    </button>
  );
}
