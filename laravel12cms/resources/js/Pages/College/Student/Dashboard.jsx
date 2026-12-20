import { Link } from '@inertiajs/react';
import DashboardLayout from '../../../Layouts/DashboardLayout';
import StatCard from '../../../Components/StatCard';
import { fmtDate } from '../../../lib/format';

export default function Dashboard({ student, cgpa, attendanceRate, dues, notices = [] }) {
  return (
    <DashboardLayout title="Student Dashboard">
      {!student ? <div className="alert alert-danger">No student profile is linked to your account yet. Please contact the administration.</div> : (
        <>
          <div className="grid g4" style={{ marginBottom: '1.5rem' }}>
            <StatCard icon="🎓" label={`Roll ${student.roll}`} value={student.name} />
            <StatCard icon="🏆" label="CGPA" value={cgpa ?? '—'} color="#fff3dc" />
            <StatCard icon="✅" label="Attendance" value={attendanceRate != null ? `${attendanceRate}%` : '—'} color="#e4f6ea" />
            <StatCard icon="💳" label="Outstanding dues" value={`৳ ${dues ?? 0}`} color="#fde8e8" />
          </div>
          <div className="grid g2">
            <div className="panel">
              <h3>Profile</h3>
              <p className="mb-0"><b>Department:</b> {student.department?.name}<br /><b>Semester:</b> {student.semester}<br /><b>Session:</b> {student.session}<br /><b>Email:</b> {student.email}<br /><b>Status:</b> <span className={`badge ${student.status}`}>{student.status}</span></p>
            </div>
            <div className="panel">
              <h3>Latest notices</h3>
              {notices.map((n) => <p key={n.id}><Link href={`/notices/${n.slug}`}>{n.title}</Link><br /><small className="muted">{fmtDate(n.published_at)}</small></p>)}
            </div>
          </div>
        </>
      )}
    </DashboardLayout>
  );
}
