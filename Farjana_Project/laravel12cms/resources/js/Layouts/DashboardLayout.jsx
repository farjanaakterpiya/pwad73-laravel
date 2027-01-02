import { useState } from 'react';
import { Head, Link, router, usePage } from '@inertiajs/react';
import Flash from '../Components/Flash';

const menus = {
  admin: [
    { group: 'Overview' }, { href: '/admin', label: 'Dashboard', icon: '📊' },
    { group: 'Academics' }, { href: '/admin/departments', label: 'Departments', icon: '🏛️' }, { href: '/admin/courses', label: 'Courses', icon: '📚' },
    { href: '/admin/teachers', label: 'Teachers', icon: '👩‍🏫' }, { href: '/admin/students', label: 'Students', icon: '🎓' },
    { group: 'Operations' }, { href: '/admin/applications', label: 'Applications', icon: '📝' }, { href: '/admin/fees', label: 'Fees', icon: '💳' },
    { href: '/admin/notices', label: 'Notices', icon: '📢' }, { href: '/admin/events', label: 'Events', icon: '📅' },
    { group: 'Teaching' }, { href: '/teacher/attendance', label: 'Attendance', icon: '✅' }, { href: '/teacher/marks', label: 'Marks Entry', icon: '🧮' },
  ],
  teacher: [
    { group: 'Teaching' }, { href: '/teacher', label: 'Dashboard', icon: '📊' },
    { href: '/teacher/attendance', label: 'Attendance', icon: '✅' }, { href: '/teacher/marks', label: 'Marks Entry', icon: '🧮' },
  ],
  student: [
    { group: 'My Portal' }, { href: '/student', label: 'Dashboard', icon: '📊' }, { href: '/student/results', label: 'Results', icon: '🏆' },
    { href: '/student/attendance', label: 'Attendance', icon: '✅' }, { href: '/student/fees', label: 'Fees', icon: '💳' },
  ],
};

export default function DashboardLayout({ title, children }) {
  const page = usePage();
  const { auth, college } = page.props;
  const url = page.url;
  const [open, setOpen] = useState(false);
  const accountRole = auth?.user?.role;
  const validRoles = ['admin', 'teacher', 'student'];
  const role = validRoles.includes(accountRole)
    ? accountRole
    : (url.startsWith('/admin') ? 'admin' : url.startsWith('/teacher') ? 'teacher' : 'student');
  const items = menus[role] || menus.student;
  const initials = (auth?.user?.name || 'U').split(' ').map((s) => s[0]).slice(0, 2).join('').toUpperCase();
  const isActive = (href) => (['/admin', '/teacher', '/student'].includes(href) ? url === href : url.startsWith(href));
  return (
    <>
      <Head title={`${title} · ${college?.name || 'EduNova College'}`} />
      <div className="dash">
        <aside className={`sidebar ${open ? 'open' : ''}`}>
          <Link href="/" className="brand"><img src="/college/images/logo.svg" alt="" /><span>{college?.name || 'EduNova'}<small>{role} panel</small></span></Link>
          <nav>
            {items.map((it, i) => it.group
              ? <div key={i} className="group">{it.group}</div>
              : <Link key={it.href} href={it.href} className={isActive(it.href) ? 'active' : ''} onClick={() => setOpen(false)}><span>{it.icon}</span>{it.label}</Link>)}
          </nav>
        </aside>
        <div className="dash-main">
          <div className="dash-top">
            <div style={{ display: 'flex', alignItems: 'center', gap: '.8rem' }}>
              <button className="sidebar-toggle" onClick={() => setOpen(!open)}>☰</button>
              <h1>{title}</h1>
            </div>
            <div className="user-chip">
              <div className="avatar">{initials}</div>
              <div><b>{auth?.user?.name}</b><br /><small className="muted" style={{ textTransform: 'capitalize' }}>{role}</small></div>
              <button className="btn btn-outline btn-sm" onClick={() => router.post('/logout')}>Logout</button>
            </div>
          </div>
          <div className="dash-content"><Flash />{children}</div>
        </div>
      </div>
    </>
  );
}
