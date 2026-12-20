import { router } from '@inertiajs/react';
import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';
import DataTable from '../../../Components/DataTable';
import Pagination from '../../../Components/Pagination';

export default function Courses({ courses, departments = [], filters = {} }) {
  const cols = [{ key: 'code', label: 'Code' }, { key: 'title', label: 'Course Title' }, { key: 'department.name', label: 'Department' }, { key: 'credit', label: 'Credits' }, { key: 'semester', label: 'Semester' }];
  const change = (e) => router.get('/courses', { department: e.target.value || undefined }, { preserveState: true });
  return (
    <PublicLayout title="Courses · EduNova College">
      <PageBanner title="Courses" />
      <section className="section"><div className="container">
        <div className="toolbar">
          <select className="input" style={{ maxWidth: 320 }} value={filters.department || ''} onChange={change}>
            <option value="">All departments</option>
            {departments.map((d) => <option key={d.id} value={d.id}>{d.name}</option>)}
          </select>
        </div>
        <DataTable columns={cols} rows={courses.data} />
        <Pagination links={courses.links} />
      </div></section>
    </PublicLayout>
  );
}
