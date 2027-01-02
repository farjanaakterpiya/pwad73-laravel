import { Link } from '@inertiajs/react';
import DashboardLayout from '../../../Layouts/DashboardLayout';
import StatCard from '../../../Components/StatCard';
import DataTable from '../../../Components/DataTable';
import { fmtDate } from '../../../lib/format';

export default function Dashboard({ counts = {}, recentApplications = [], byDepartment = [] }) {
  const max = Math.max(1, ...byDepartment.map((d) => d.students_count));
  const cols = [{ key: 'name', label: 'Applicant' }, { key: 'department.name', label: 'Department' }, { key: 'created_at', label: 'Date', render: (r) => fmtDate(r.created_at) }, { key: 'status', label: 'Status', badge: true }];
  return (
    <DashboardLayout title="Admin Dashboard">
      <div className="grid g4" style={{ marginBottom: '1.5rem' }}>
        <StatCard icon="🎓" label="Students" value={counts.students ?? 0} />
        <StatCard icon="👩‍🏫" label="Teachers" value={counts.teachers ?? 0} color="#fff3dc" />
        <StatCard icon="📚" label="Courses" value={counts.courses ?? 0} color="#e4f6ea" />
        <StatCard icon="📝" label="Pending applications" value={counts.pending_applications ?? 0} color="#fde8e8" />
      </div>
      <div className="grid g2" style={{ gridTemplateColumns: '1.4fr 1fr' }}>
        <div className="panel">
          <h3>Recent applications</h3>
          <DataTable columns={cols} rows={recentApplications} />
          <Link href="/admin/applications" className="btn btn-outline btn-sm" style={{ marginTop: '1rem' }}>Manage applications</Link>
        </div>
        <div className="panel">
          <h3>Students by department</h3>
          {byDepartment.map((d) => (
            <div key={d.id} style={{ marginBottom: '.9rem' }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: '.9rem' }}><span>{d.name}</span><b>{d.students_count}</b></div>
              <div className="bar"><i style={{ width: `${(d.students_count / max) * 100}%` }} /></div>
            </div>
          ))}
        </div>
      </div>
    </DashboardLayout>
  );
}
