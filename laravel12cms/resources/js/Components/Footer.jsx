import { Link, usePage } from '@inertiajs/react';

export default function Footer() {
  const c = usePage().props.college || {};
  return (
    <footer className="site-footer">
      <div className="container footer-grid">
        <div>
          <div className="brand" style={{ color: '#fff' }}><img src="/college/images/logo.svg" alt="" />{c.name || 'EduNova College'}</div>
          <p style={{ marginTop: '1rem' }}>Quality education, modern facilities and a supportive community that prepares students for the future.</p>
        </div>
        <div>
          <h4>Quick Links</h4>
          <ul>
            <li><Link href="/about">About Us</Link></li>
            <li><Link href="/departments">Departments</Link></li>
            <li><Link href="/courses">Courses</Link></li>
            <li><Link href="/admissions">Admissions</Link></li>
          </ul>
        </div>
        <div>
          <h4>Campus</h4>
          <ul>
            <li><Link href="/notices">Notice Board</Link></li>
            <li><Link href="/events">Events</Link></li>
            <li><Link href="/gallery">Gallery</Link></li>
            <li><a href="/login">Student / Staff Login</a></li>
          </ul>
        </div>
        <div>
          <h4>Contact</h4>
          <ul>
            <li>📍 {c.address || '123 College Road, Dhaka, Bangladesh'}</li>
            <li>📞 {c.phone || '+880 1700 000000'}</li>
            <li>✉️ {c.email || 'info@edunova.edu'}</li>
          </ul>
        </div>
      </div>
      <div className="subfooter">© {new Date().getFullYear()} {c.name || 'EduNova College'}. All rights reserved.</div>
    </footer>
  );
}
