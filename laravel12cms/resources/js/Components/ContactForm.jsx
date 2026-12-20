import { useForm } from '@inertiajs/react';
import Field from './Field';

export default function ContactForm() {
  const { data, setData, post, processing, errors, reset } = useForm({ name: '', email: '', subject: '', message: '' });
  const fields = [
    { name: 'name', label: 'Your name', required: true },
    { name: 'email', label: 'Email', type: 'email', required: true },
    { name: 'subject', label: 'Subject', full: true },
    { name: 'message', label: 'Message', type: 'textarea', required: true },
  ];
  const submit = (e) => { e.preventDefault(); post('/contact', { preserveScroll: true, onSuccess: () => reset() }); };
  return (
    <form onSubmit={submit} className="form-card">
      <div className="form-grid">
        {fields.map((f) => <Field key={f.name} field={f} value={data[f.name]} onChange={setData} error={errors[f.name]} />)}
      </div>
      <button className="btn" style={{ marginTop: '1.2rem' }} disabled={processing}>{processing ? 'Sending…' : 'Send Message'}</button>
    </form>
  );
}
