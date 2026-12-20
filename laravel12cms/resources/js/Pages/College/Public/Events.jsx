import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';
import { dateParts, fmtDate } from '../../../lib/format';

export default function Events({ events = [] }) {
  return (
    <PublicLayout title="Events · EduNova College">
      <PageBanner title="Events" />
      <section className="section"><div className="container grid g3">
        {events.map((e) => {
          const p = dateParts(e.starts_at);
          return (
            <div className="card" key={e.id}>
              <div className="date-box" style={{ width: 70, marginBottom: '1rem' }}><b>{p.day}</b><small>{p.mon}</small></div>
              <h3>{e.title}</h3>
              <p className="muted">{e.description}</p>
              <span className="tag">📍 {e.location}</span><span className="tag">{fmtDate(e.starts_at)}</span>
            </div>
          );
        })}
      </div></section>
    </PublicLayout>
  );
}
