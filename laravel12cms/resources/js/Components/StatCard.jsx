export default function StatCard({ icon, label, value, color = '#e8eefc' }) {
  return (
    <div className="stat-card">
      <div className="icon" style={{ background: color }}>{icon}</div>
      <div><strong>{value}</strong><span>{label}</span></div>
    </div>
  );
}
