import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';

// Placeholder tiles - replace with <img src="/storage/gallery/..."> once you add real photos.
const tiles = ['Campus', 'Library', 'Science Lab', 'Sports Day', 'Graduation', 'Cultural Fest', 'Computer Lab', 'Seminar', 'Cafeteria'];
const palette = [['#1d3a8a', '#4f78e6'], ['#f5a524', '#ffc766'], ['#0f766e', '#34d399'], ['#7c3aed', '#a78bfa'], ['#be123c', '#fb7185'], ['#0369a1', '#38bdf8']];

export default function Gallery() {
  return (
    <PublicLayout title="Gallery · EduNova College">
      <PageBanner title="Photo Gallery" crumb="Gallery" />
      <section className="section"><div className="container grid g3">
        {tiles.map((t, i) => (
          <div key={t} style={{ height: 220, borderRadius: 16, display: 'grid', placeItems: 'center', color: '#fff', fontFamily: 'var(--font-head)', fontSize: '1.3rem', background: `linear-gradient(135deg, ${palette[i % 6][0]}, ${palette[i % 6][1]})` }}>{t}</div>
        ))}
      </div></section>
    </PublicLayout>
  );
}
