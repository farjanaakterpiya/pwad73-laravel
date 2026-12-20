import { Head } from '@inertiajs/react';
import Header from '../Components/Header';
import Footer from '../Components/Footer';
import Flash from '../Components/Flash';

export default function PublicLayout({ title = 'EduNova College', children }) {
  return (
    <>
      <Head title={title} />
      <Header />
      <main>
        <div className="container" style={{ paddingTop: '1rem' }}><Flash /></div>
        {children}
      </main>
      <Footer />
    </>
  );
}
