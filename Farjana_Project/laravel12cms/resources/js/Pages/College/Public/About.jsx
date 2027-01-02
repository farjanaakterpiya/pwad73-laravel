import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';
import SectionTitle from '../../../Components/SectionTitle';

export default function About() {
  const values = [['🎯', 'Our Mission', 'To provide accessible, high-quality education that builds knowledge, character and practical skills.'],
    ['👁️', 'Our Vision', 'To be a leading college recognised for academic excellence, innovation and community impact.'],
    ['🤝', 'Our Values', 'Integrity, inclusiveness, curiosity and respect guide everything we do.']];
  return (
    <PublicLayout title="About · EduNova College">
      <PageBanner title="About Us" />
      <section className="section">
        <div className="container grid g2" style={{ gap: '3rem', alignItems: 'center' }}>
          <div>
            <span className="kicker" style={{ color: 'var(--accent-dark)', fontWeight: 700 }}>WHO WE ARE</span>
            <h2>A college committed to excellence since day one</h2>
            <p className="muted">EduNova College offers undergraduate and diploma programmes across science, technology, business and the humanities. Our graduates go on to top universities and rewarding careers.</p>
            <p className="muted">Replace this copy with your institution's real history, accreditation and achievements.</p>
          </div>
          <img src="/college/images/hero.svg" alt="" style={{ background: 'var(--primary)', borderRadius: 24, padding: 24 }} />
        </div>
      </section>
      <section className="section alt">
        <div className="container">
          <SectionTitle title="What drives us" />
          <div className="grid g3">{values.map(([i, t, x]) => <div className="card" key={t}><div className="icon">{i}</div><h3>{t}</h3><p className="muted mb-0">{x}</p></div>)}</div>
        </div>
      </section>
    </PublicLayout>
  );
}
