import { useState } from 'react';
import { router, useForm } from '@inertiajs/react';
import DashboardLayout from '../../../Layouts/DashboardLayout';
import DataTable, { get } from '../../../Components/DataTable';
import { fmtDate } from '../../../lib/format';
import Pagination from '../../../Components/Pagination';
import Modal from '../../../Components/Modal';
import Field from '../../../Components/Field';

/*
 * Generic CRUD page used by every admin module (departments, courses, teachers, students, ...).
 * The Laravel CrudController sends: title, baseUrl, columns, fields, rows (paginator), filters, canCreate.
 */
function RecordForm({ fields, record, baseUrl, onDone }) {
  const initial = {};
  fields.forEach((f) => { initial[f.name] = record?.[f.name] ?? f.default ?? ''; });
  const { data, setData, post, put, processing, errors } = useForm(initial);
  const submit = (e) => {
    e.preventDefault();
    const opts = { preserveScroll: true, onSuccess: onDone };
    record ? put(`${baseUrl}/${record.id}`, opts) : post(baseUrl, opts);
  };
  return (
    <form onSubmit={submit}>
      <div className="form-grid">
        {fields.map((f) => <Field key={f.name} field={f} value={data[f.name]} onChange={setData} error={errors[f.name]} />)}
      </div>
      <div style={{ display: 'flex', gap: '.6rem', marginTop: '1.2rem' }}>
        <button className="btn" disabled={processing}>{processing ? 'Saving…' : record ? 'Update' : 'Create'}</button>
        <button type="button" className="btn btn-outline" onClick={onDone}>Cancel</button>
      </div>
    </form>
  );
}

export default function Resource({ title, baseUrl, columns, fields, rows, filters = {}, canCreate = true, canDelete = true }) {
  const [editing, setEditing] = useState(null); // null | {} (new) | record
  const [search, setSearch] = useState(filters.search || '');
  const doSearch = (e) => { e.preventDefault(); router.get(baseUrl, { search: search || undefined }, { preserveState: true }); };
  // Column types sent by the controller: bool -> Yes/No, date -> formatted date
  const cols = columns.map((c) => (c.type === 'bool' ? { ...c, render: (r) => (get(r, c.key) ? 'Yes' : 'No') } : c.type === 'date' ? { ...c, render: (r) => fmtDate(get(r, c.key)) } : c));
  const remove = (row) => { if (confirm('Delete this record? This cannot be undone.')) router.delete(`${baseUrl}/${row.id}`, { preserveScroll: true }); };

  return (
    <DashboardLayout title={title}>
      <div className="toolbar">
        <form onSubmit={doSearch}>
          <input className="input" placeholder="Search…" value={search} onChange={(e) => setSearch(e.target.value)} style={{ minWidth: 240 }} />
          <button className="btn btn-outline">Search</button>
        </form>
        {canCreate && <button className="btn" onClick={() => setEditing({})}>＋ Add New</button>}
      </div>
      <DataTable
        columns={cols}
        rows={rows.data}
        actions={(row) => (
          <>
            <button className="btn btn-outline btn-sm" onClick={() => setEditing(row)}>Edit</button>
            {canDelete && <button className="btn btn-danger btn-sm" onClick={() => remove(row)}>Delete</button>}
          </>
        )}
      />
      <Pagination links={rows.links} />
      {editing && (
        <Modal title={editing.id ? `Edit ${title.replace(/s$/, '')}` : `Add ${title.replace(/s$/, '')}`} onClose={() => setEditing(null)}>
          <RecordForm fields={fields} record={editing.id ? editing : null} baseUrl={baseUrl} onDone={() => setEditing(null)} />
        </Modal>
      )}
    </DashboardLayout>
  );
}
