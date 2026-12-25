import { STATUS_LABEL, initials } from "@/lib/utils";

export function StatusPill({ status }) {
  return <span className={`status st-${status}`}>{STATUS_LABEL[status] || status}</span>;
}

export function CenterAvatar({ name, color, size }) {
  return (
    <div className="center-avatar" style={{ background: color || "#123a5f", ...(size ? { width: size, height: size } : {}) }}>
      {initials(name)}
    </div>
  );
}

export function Stars({ rating }) {
  const full = Math.round(Number(rating) || 0);
  return <span className="stars" aria-label={`${rating} stars`}>{"★".repeat(full)}{"☆".repeat(Math.max(0, 5 - full))}</span>;
}

export function Empty({ title, children }) {
  return (
    <div className="empty">
      <h3 style={{ marginTop: 0, color: "var(--navy)" }}>{title}</h3>
      <p>{children}</p>
    </div>
  );
}
