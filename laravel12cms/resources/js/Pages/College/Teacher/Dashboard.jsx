import { Link } from '@inertiajs/react';
import DashboardLayout from '../../../Layouts/DashboardLayout';
import StatCard from '../../../Components/StatCard';
import DataTable from '../../../Components/DataTable';

export default function Dashboard({ teacher, courses = [] }) {
  const cols = [{ key: 'code', label: 'Code' }, { key: 'title', label: 'Course' }, { key: 'semester', label: 'Semester' }, { key: 'students', label: 'Students' }];
  return (
    <DashboardLayout title="Teacher Dashboard">
      <div className="grid g3" style={{ marginBottom: '1.5rem' }}>
        <StatCard icon="👩‍🏫" label={teacher?.designation || 'Teacher'} value={teacher?.name || '—'} />
        <StatCard icon="📚" label="My courses" value={courses.length} color="#e4f6ea" />
        <StatCard icon="🎓" label="Total students" value={courses.reduce((s, c) => s + (c.students || 0), 0)} color="#fff3dc" />
      </div>
      <div className="panel">
        <h3>Assigned courses</h3>
        <DataTable columns={cols} rows={courses} />
        <div style={{ display: 'flex', gap: '.6rem', marginTop: '1rem' }}>
          <Link href="/teacher/attendance" className="btn btn-sm">Take attendance</Link>
          <Link href="/teacher/marks" className="btn btn-outline btn-sm">Enter marks</Link>
        </div>
      </div>
    </DashboardLayout>
  );
}
