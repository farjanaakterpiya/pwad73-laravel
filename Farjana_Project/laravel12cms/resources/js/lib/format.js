export const dateParts = (iso) => {
  const d = new Date(iso);
  if (Number.isNaN(d.getTime())) return { day: '--', mon: '---' };
  return { day: String(d.getDate()).padStart(2, '0'), mon: d.toLocaleString('en-US', { month: 'short' }) };
};
export const fmtDate = (iso) => (iso ? new Date(iso).toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: 'numeric' }) : '—');
export const initials = (name = '') => name.split(' ').filter(Boolean).map((s) => s[0]).slice(0, 2).join('').toUpperCase();
