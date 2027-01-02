import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';
import { initials } from '../../../lib/format';

export default function Faculty({ teachers = [] }) {
  return (
    <PublicLayout title="Faculty · EduNova College">
      <PageBanner title="Our Faculty" />
      <section className="section"><div className="container grid g4">
        {teachers.map((t) => (
          <div className="card person" key={t.id}>
            <div className="avatar">{initials(t.name)}</div>
            <h3 className="mb-0">{t.name}</h3>
            <p className="muted mb-0">{t.designation}</p>
            <span className="tag" style={{ marginTop: '.6rem' }}>{t.department?.name}</span>
            <p className="muted" style={{ fontSize: '.85rem', marginTop: '.6rem', marginBottom: 0 }}>{t.qualification}</p>
          </div>
        ))}
      </div></section>
    </PublicLayout>
  );
}
