import { Link } from '@inertiajs/react';

export default function PageBanner({ title, subtitle, crumb }) {
  return (
    <section className="page-banner">
      <div className="container">
        <h1>{title}</h1>
        <div className="crumbs"><Link href="/">Home</Link> / {crumb || title}{subtitle ? ` — ${subtitle}` : ''}</div>
      </div>
    </section>
  );
}
