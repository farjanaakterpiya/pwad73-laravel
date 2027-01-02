import DashboardLayout from '../../../Layouts/DashboardLayout';
import DataTable from '../../../Components/DataTable';

export default function Results({ cgpa, semesters = [] }) {
  const cols = [{ key: 'course.code', label: 'Code' }, { key: 'course.title', label: 'Course' }, { key: 'course.credit', label: 'Credits' }, { key: 'marks', label: 'Marks' }, { key: 'grade', label: 'Grade' }, { key: 'gpa', label: 'GPA' }];
  return (
    <DashboardLayout title="My Results">
      <div className="alert alert-success">Cumulative GPA: <b>{cgpa ?? '—'}</b></div>
      {semesters.length === 0 && <div className="panel muted">No published results yet.</div>}
      {semesters.map((s) => (
        <div key={s.semester} style={{ marginBottom: '1.5rem' }}>
          <h3>Semester {s.semester} <span className="tag">GPA {s.gpa}</span></h3>
          <DataTable columns={cols} rows={s.rows} />
        </div>
      ))}
    </DashboardLayout>
  );
}
