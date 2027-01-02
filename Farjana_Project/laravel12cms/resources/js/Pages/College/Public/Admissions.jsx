import PublicLayout from '../../../Layouts/PublicLayout';
import PageBanner from '../../../Components/PageBanner';
import ApplyForm from '../../../Components/ApplyForm';

export default function Admissions({ departments = [] }) {
  return (
    <PublicLayout title="Admissions · EduNova College">
      <PageBanner title="Online Admission" crumb="Admissions" />
      <section className="section"><div className="container contact-grid">
        <div>
          <h2>How to apply</h2>
          <ol className="muted" style={{ paddingLeft: '1.2rem' }}>
            <li>Fill in the online application form.</li>
            <li>Our admission office reviews your application.</li>
            <li>Shortlisted applicants are contacted for the admission test / interview.</li>
            <li>Complete enrolment and pay the admission fee.</li>
          </ol>
          <p className="muted">Replace this text with your own admission rules, deadlines and required documents.</p>
        </div>
        <ApplyForm departments={departments} />
      </div></section>
    </PublicLayout>
  );
}
