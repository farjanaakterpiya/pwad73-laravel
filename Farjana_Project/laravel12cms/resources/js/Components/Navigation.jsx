import { Link, usePage } from '@inertiajs/react';

export const publicLinks = [
  { href: '/', label: 'Home' },
  { href: '/about', label: 'About' },
  { href: '/departments', label: 'Departments' },
  { href: '/courses', label: 'Courses' },
  { href: '/faculty', label: 'Faculty' },
  { href: '/notices', label: 'Notices' },
  { href: '/events', label: 'Events' },
  { href: '/contact', label: 'Contact' },
];

export default function Navigation({ open = false }) {
  const { url, auth } = usePage();
  const isActive = (href) => (href === '/' ? url === '/' : url.startsWith(href));
  const links = auth?.user
    ? publicLinks
    : [...publicLinks, { href: '/register', label: 'Register' }];

  return (
    <nav className={`nav ${open ? 'open' : ''}`}>
      {links.map((l) => (
        <Link key={l.href} href={l.href} className={isActive(l.href) ? 'active' : ''}>{l.label}</Link>
      ))}
    </nav>
  );
}
