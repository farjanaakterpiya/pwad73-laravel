import { Link } from '@inertiajs/react';
import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';

export default function Departments({ departments = [] }) {
  return (
    <PublicLayout title="Departments · EduNova College">
      <PageBanner title="Departments" />
      <section className="section"><div className="container grid g3">
        {departments.map((d) => (
          <div className="card" key={d.id}>
            <div className="icon">{d.icon || '🏛️'}</div>
            <h3><Link href={`/departments/${d.slug}`}>{d.name}</Link></h3>
            <p className="muted">{d.description}</p>
            <span className="tag">{d.code}</span><span className="tag">{d.courses_count ?? 0} courses</span><span className="tag">{d.teachers_count ?? 0} teachers</span>
          </div>
        ))}
      </div></section>
    </PublicLayout>
  );
}
