// Generic form field used by the public forms and the admin CRUD modal.
export default function Field({ field, value, onChange, error }) {
  const { name, label, type = 'text', options = [], required, placeholder, full } = field;
  const common = { id: name, name, className: 'input', value: value ?? '', required, placeholder, onChange: (e) => onChange(name, e.target.value) };
  return (
    <div className={`field ${full || type === 'textarea' ? 'full' : ''}`}>
      <label htmlFor={name}>{label}{required && ' *'}</label>
      {type === 'textarea' ? <textarea rows={4} {...common} />
        : type === 'select' ? (
          <select {...common}>
            <option value="">— Select —</option>
            {options.map((o) => <option key={o.value} value={o.value}>{o.label}</option>)}
          </select>
        ) : <input type={type} step={type === 'number' ? 'any' : undefined} {...common} />}
      {error && <div className="error">{error}</div>}
    </div>
  );
}
