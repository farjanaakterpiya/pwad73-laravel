export default function SectionTitle({ kicker, title, text }) {
  return (
    <div className="section-head">
      {kicker && <div className="kicker">{kicker}</div>}
      <h2>{title}</h2>
      {text && <p className="muted">{text}</p>}
    </div>
  );
}
