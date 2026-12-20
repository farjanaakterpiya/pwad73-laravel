import { usePage } from '@inertiajs/react';

export default function Flash() {
  const flash = usePage().props.flash || {};
  return (
    <>
      {flash.success && <div className="alert alert-success">{flash.success}</div>}
      {flash.error && <div className="alert alert-danger">{flash.error}</div>}
    </>
  );
}
