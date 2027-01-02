import { usePage } from '@inertiajs/react';
import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';
import ContactForm from '../../../Components/ContactForm';

export default function Contact() {
  const c = usePage().props.college || {};
  return (
    <PublicLayout title="Contact · EduNova College">
      <PageBanner title="Contact Us" crumb="Contact" />
      <section className="section"><div className="container contact-grid">
        <div>
          <h2>Get in touch</h2>
          <p className="muted">Questions about admission, courses or campus life? Send us a message.</p>
          <div className="card" style={{ marginBottom: '1rem' }}><b>📍 Address</b><p className="muted mb-0">{c.address || '123 College Road, Dhaka, Bangladesh'}</p></div>
          <div className="card" style={{ marginBottom: '1rem' }}><b>📞 Phone</b><p className="muted mb-0">{c.phone || '+880 1700 000000'}</p></div>
          <div className="card"><b>✉️ Email</b><p className="muted mb-0">{c.email || 'info@edunova.edu'}</p></div>
        </div>
        <ContactForm />
      </div></section>
    </PublicLayout>
  );
}
