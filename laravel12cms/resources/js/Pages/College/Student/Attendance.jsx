import DashboardLayout from '../../../Layouts/DashboardLayout';
import DataTable from '../../../Components/DataTable';

export default function Attendance({ summary = [], recent = [] }) {
  const sCols = [{ key: 'code', label: 'Code' }, { key: 'title', label: 'Course' }, { key: 'present', label: 'Present' }, { key: 'total', label: 'Classes' },
    { key: 'rate', label: 'Attendance', render: (r) => (<div style={{ minWidth: 140 }}><b>{r.rate}%</b><div className="bar"><i style={{ width: `${r.rate}%` }} /></div></div>) }];
  const rCols = [{ key: 'date', label: 'Date' }, { key: 'course.code', label: 'Course' }, { key: 'status', label: 'Status', badge: true }];
  return (
    <DashboardLayout title="My Attendance">
      <h3>Course-wise summary</h3>
      <DataTable columns={sCols} rows={summary} />
      <h3 style={{ marginTop: '1.8rem' }}>Recent records</h3>
      <DataTable columns={rCols} rows={recent} />
    </DashboardLayout>
  );
}
