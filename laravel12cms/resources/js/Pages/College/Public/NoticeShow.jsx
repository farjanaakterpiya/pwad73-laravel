import { Link } from '@inertiajs/react';
import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';
import { fmtDate } from '../../../lib/format';

export default function NoticeShow({ notice }) {
  return (
    <PublicLayout title={`${notice.title} · EduNova College`}>
      <PageBanner title={notice.title} crumb="Notices" />
      <section className="section"><div className="container" style={{ maxWidth: 820 }}>
        <p className="muted"><span className="tag">{notice.category}</span> Published {fmtDate(notice.published_at)}</p>
        <div style={{ whiteSpace: 'pre-line' }}>{notice.body}</div>
        <Link href="/notices" className="btn btn-outline btn-sm" style={{ marginTop: '2rem' }}>← Back to notices</Link>
      </div></section>
    </PublicLayout>
  );
}
