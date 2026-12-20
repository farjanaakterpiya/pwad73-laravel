import { Link } from '@inertiajs/react';
import PublicLayout from '../../../Layouts/PublicLayout';
import SectionTitle from '../../../Components/SectionTitle';
import { dateParts, fmtDate } from '../../../lib/format';

const features = [
  { icon: '🎓', title: 'Expert Faculty', text: 'Experienced educators and industry mentors guiding every student.' },
  { icon: '💻', title: 'Modern Labs', text: 'Computer, science and language labs with up-to-date equipment.' },
  { icon: '📚', title: 'Digital Library', text: 'Thousands of books, journals and online learning resources.' },
  { icon: '🏆', title: 'Scholarships', text: 'Merit and need-based support to help talented students succeed.' },
];

export default function Home({ stats = {}, departments = [], notices = [], events = [] }) {
  return (
    <PublicLayout title="Home · EduNova College">
      <section className="hero">
        <div className="container">
          <div>
            <span className="eyebrow">Admissions Open · 2027 Session</span>
            <h1>Shape your future with a college that cares.</h1>
            <p>Industry-ready programmes, passionate teachers and a vibrant campus life. Start your journey with us today.</p>
            <div className="hero-actions">
              <Link href="/admissions" className="btn btn-accent">Apply for Admission</Link>
              <Link href="/courses" className="btn btn-light">Explore Courses</Link>
            </div>
          </div>
          <img className="hero-art" src="/college/images/hero.svg" alt="College dashboard illustration" />
        </div>
      </section>

      <section className="stats">
        <div className="container grid g4">
          <div><strong>{stats.students ?? 0}+</strong><span>Students</span></div>
          <div><strong>{stats.teachers ?? 0}+</strong><span>Teachers</span></div>
          <div><strong>{stats.departments ?? 0}</strong><span>Departments</span></div>
          <div><strong>{stats.courses ?? 0}+</strong><span>Courses</span></div>
        </div>
      </section>

      <section className="section">
        <div className="container">
          <SectionTitle kicker="Why choose us" title="A learning environment built for success" text="Everything you need to learn, grow and lead — in one campus." />
          <div className="grid g4">
            {features.map((f) => (
              <div className="card" key={f.title}><div className="icon">{f.icon}</div><h3>{f.title}</h3><p className="muted mb-0">{f.text}</p></div>
            ))}
          </div>
        </div>
      </section>

      <section className="section alt">
        <div className="container">
          <SectionTitle kicker="Academics" title="Our Departments" text="Choose a department that matches your passion." />
          <div className="grid g3">
            {departments.map((d) => (
              <div className="card" key={d.id}>
                <div className="icon">{d.icon || '🏛️'}</div>
                <h3><Link href={`/departments/${d.slug}`}>{d.name}</Link></h3>
                <p className="muted">{(d.description || '').slice(0, 110)}…</p>
                <span className="tag">{d.code}</span><span className="tag">{d.courses_count ?? 0} courses</span>
              </div>
            ))}
          </div>
          <div className="text-center" style={{ marginTop: '2rem' }}><Link href="/departments" className="btn btn-outline">View all departments</Link></div>
        </div>
      </section>

      <section className="section">
        <div className="container grid g2" style={{ gap: '3rem' }}>
          <div>
            <h2>Latest Notices</h2>
            {notices.length === 0 && <p className="muted">No notices yet.</p>}
            {notices.map((n) => {
              const p = dateParts(n.published_at);
              return (
                <div className="notice-item" key={n.id}>
                  <div className="date-box"><b>{p.day}</b><small>{p.mon}</small></div>
                  <div><h3 style={{ marginBottom: '.2rem' }}><Link href={`/notices/${n.slug}`}>{n.title}</Link></h3><span className="tag">{n.category}</span></div>
                </div>
              );
            })}
            <Link href="/notices" className="btn btn-outline btn-sm" style={{ marginTop: '1rem' }}>All notices</Link>
          </div>
          <div>
            <h2>Upcoming Events</h2>
            {events.length === 0 && <p className="muted">No upcoming events.</p>}
            {events.map((e) => {
              const p = dateParts(e.starts_at);
              return (
                <div className="notice-item" key={e.id}>
                  <div className="date-box"><b>{p.day}</b><small>{p.mon}</small></div>
                  <div><h3 style={{ marginBottom: '.2rem' }}>{e.title}</h3><span className="muted">📍 {e.location} · {fmtDate(e.starts_at)}</span></div>
                </div>
              );
            })}
            <Link href="/events" className="btn btn-outline btn-sm" style={{ marginTop: '1rem' }}>All events</Link>
          </div>
        </div>
      </section>

      <section className="section" style={{ paddingTop: 0 }}>
        <div className="container">
          <div className="cta">
            <div><h2>Ready to start your journey?</h2><p className="mb-0">Applications for the new session are now open.</p></div>
            <Link href="/admissions" className="btn">Apply Online</Link>
          </div>
        </div>
      </section>
    </PublicLayout>
  );
}
