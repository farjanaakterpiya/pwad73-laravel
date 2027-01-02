import DashboardLayout from '../../../Layouts/DashboardLayout';
import DataTable from '../../../Components/DataTable';
import { fmtDate } from '../../../lib/format';

export default function Fees({ fees = [], totalDue = 0 }) {
  const cols = [{ key: 'title', label: 'Fee' }, { key: 'amount', label: 'Amount (৳)' }, { key: 'paid', label: 'Paid (৳)' }, { key: 'due_date', label: 'Due date', render: (r) => fmtDate(r.due_date) }, { key: 'status', label: 'Status', badge: true }];
  return (
    <DashboardLayout title="My Fees">
      <div className={`alert ${totalDue > 0 ? 'alert-danger' : 'alert-success'}`}>Total outstanding: <b>৳ {totalDue}</b></div>
      <DataTable columns={cols} rows={fees} />
    </DashboardLayout>
  );
}
