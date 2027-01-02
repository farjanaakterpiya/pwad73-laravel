import { Link } from '@inertiajs/react';
import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';
import DataTable from '../../../Components/DataTable';
import { initials } from '../../../lib/format';

export default function DepartmentShow({ department }) {
  const cols = [{ key: 'code', label: 'Code' }, { key: 'title', label: 'Course' }, { key: 'credit', label: 'Credits' }, { key: 'semester', label: 'Semester' }];
  return (
    <PublicLayout title={`${department.name} · EduNova College`}>
      <PageBanner title={department.name} crumb="Departments" />
      <section className="section"><div className="container">
        <p className="muted" style={{ maxWidth: 760 }}>{department.description}</p>
        {department.head_name && <p><b>Head of Department:</b> {department.head_name}</p>}
        <h2 style={{ marginTop: '2rem' }}>Courses</h2>
        <DataTable columns={cols} rows={department.courses || []} />
        <h2 style={{ marginTop: '2.5rem' }}>Faculty</h2>
        <div className="grid g4">
          {(department.teachers || []).map((t) => (
            <div className="card person" key={t.id}><div className="avatar">{initials(t.name)}</div><h3 className="mb-0">{t.name}</h3><p className="muted mb-0">{t.designation}</p></div>
          ))}
        </div>
        <Link href="/departments" className="btn btn-outline btn-sm" style={{ marginTop: '2rem' }}>← All departments</Link>
      </div></section>
    </PublicLayout>
  );
}
