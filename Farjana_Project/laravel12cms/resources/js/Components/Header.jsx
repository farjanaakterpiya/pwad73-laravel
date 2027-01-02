import { useState } from 'react';
import { Link, usePage } from '@inertiajs/react';
import Navigation from './Navigation';

export default function Header() {
  const [open, setOpen] = useState(false);
  const { auth, college } = usePage().props;
  const c = college || {};
  return (
    <>
      <div className="topbar">
        <div className="container">
          <span>📞 {c.phone || '+880 1700 000000'} &nbsp;|&nbsp; ✉️ {c.email || 'info@edunova.edu'}</span>
          <span>Admissions open for 2027 Session</span>
        </div>
      </div>
      <header className="site-header">
        <div className="container">
          <Link href="/" className="brand">
            <img src="/college/images/logo.svg" alt="" />
            <span>{c.name || 'EduNova College'}<small>{c.tagline || 'Learn · Lead · Inspire'}</small></span>
          </Link>
          <Navigation open={open} />
          <div className="header-actions">
            {auth?.user ? (
              <Link href="/dashboard" className="btn btn-outline btn-sm">Dashboard</Link>
            ) : (
              <Link href="/login" className="btn btn-outline btn-sm">Login</Link>
            )}
            <Link href="/admissions" className="btn btn-accent btn-sm">Apply Now</Link>
            <button className="menu-toggle" aria-label="Menu" onClick={() => setOpen(!open)}>☰</button>
          </div>
        </div>
      </header>
    </>
  );
}
