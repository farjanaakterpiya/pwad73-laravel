import { Link } from '@inertiajs/react';

// Renders Laravel's paginator `links` array (works with Inertia). Pass paginator.links
export default function Pagination({ links = [] }) {
  if (links.length <= 3) return null;
  return (
    <div className="pagination">
      {links.map((l, i) => {
        const label = <span dangerouslySetInnerHTML={{ __html: l.label }} />;
        if (!l.url) return <span key={i} className="disabled">{label}</span>;
        return <Link key={i} href={l.url} preserveScroll className={l.active ? 'current' : ''}>{label}</Link>;
      })}
    </div>
  );
}
