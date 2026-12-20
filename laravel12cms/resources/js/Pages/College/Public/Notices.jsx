import { Link } from '@inertiajs/react';
import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';
import Pagination from '../../../Components/Pagination';
import { dateParts } from '../../../lib/format';

export default function Notices({ notices }) {
  return (
    <PublicLayout title="Notice Board · EduNova College">
      <PageBanner title="Notice Board" crumb="Notices" />
      <section className="section"><div className="container" style={{ maxWidth: 860 }}>
        {notices.data.map((n) => {
          const p = dateParts(n.published_at);
          return (
            <div className="notice-item" key={n.id}>
              <div className="date-box"><b>{p.day}</b><small>{p.mon}</small></div>
              <div><h3 style={{ marginBottom: '.2rem' }}><Link href={`/notices/${n.slug}`}>{n.title}</Link></h3><span className="tag">{n.category}</span></div>
            </div>
          );
        })}
        <Pagination links={notices.links} />
      </div></section>
    </PublicLayout>
  );
}
