// Small table helper. columns: [{ key: 'department.name', label: 'Department', badge?: true, render?: (row) => node }]
export const get = (obj, path) => path.split('.').reduce((o, k) => (o == null ? o : o[k]), obj);

export default function DataTable({ columns, rows, actions, empty = 'No records found.' }) {
  return (
    <div className="table-wrap">
      <table className="table">
        <thead>
          <tr>{columns.map((c) => <th key={c.key || c.label}>{c.label}</th>)}{actions && <th>Actions</th>}</tr>
        </thead>
        <tbody>
          {rows.length === 0 && <tr><td colSpan={columns.length + (actions ? 1 : 0)} className="muted text-center">{empty}</td></tr>}
          {rows.map((row, i) => (
            <tr key={row.id ?? i}>
              {columns.map((c) => {
                const v = c.render ? c.render(row) : get(row, c.key);
                return <td key={c.key || c.label}>{c.badge ? <span className={`badge ${String(v).toLowerCase()}`}>{v}</span> : (v ?? '—')}</td>;
              })}
              {actions && <td><div className="actions">{actions(row)}</div></td>}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
