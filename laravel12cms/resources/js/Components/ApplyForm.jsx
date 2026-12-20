import { useForm } from '@inertiajs/react';
import Field from './Field';

export default function ApplyForm({ departments = [] }) {
  const { data, setData, post, processing, errors, reset } = useForm({
    name: '', email: '', phone: '', department_id: '', previous_school: '', gpa: '', message: '',
  });
  const fields = [
    { name: 'name', label: 'Full name', required: true },
    { name: 'email', label: 'Email address', type: 'email', required: true },
    { name: 'phone', label: 'Phone number', required: true },
    { name: 'department_id', label: 'Preferred department', type: 'select', required: true, options: departments.map((d) => ({ value: d.id, label: d.name })) },
    { name: 'previous_school', label: 'Previous school / college' },
    { name: 'gpa', label: 'Last GPA / result', type: 'number' },
    { name: 'message', label: 'Anything else we should know?' },
  ];
  const submit = (e) => { e.preventDefault(); post('/admissions', { preserveScroll: true, onSuccess: () => reset() }); };
  return (
    <form onSubmit={submit} className="form-card">
      <div className="form-grid">
        {fields.map((f) => <Field key={f.name} field={f} value={data[f.name]} onChange={setData} error={errors[f.name]} />)}
      </div>
      <button className="btn" style={{ marginTop: '1.2rem' }} disabled={processing}>{processing ? 'Submitting…' : 'Submit Application'}</button>
    </form>
  );
}
