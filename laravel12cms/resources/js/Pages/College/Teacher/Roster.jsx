import { router, useForm } from '@inertiajs/react';
import DashboardLayout from '../../../Layouts/DashboardLayout';

/*
 * One page for both attendance (mode="attendance") and marks entry (mode="marks").
 * Props: mode, courses, course (selected or null), date, students: [{id, roll, name, value}]
 */
export default function Roster({ mode, courses = [], course = null, date, students = [] }) {
  const isAttendance = mode === 'attendance';
  const base = `/teacher/${isAttendance ? 'attendance' : 'marks'}`;
  const init = {};
  students.forEach((s) => { init[s.id] = s.value ?? (isAttendance ? 'present' : ''); });
  const { data, setData, post, processing } = useForm({ course_id: course?.id, date, entries: init });

  const select = (params) => router.get(base, params, { preserveState: false });
  const setEntry = (id, v) => setData('entries', { ...data.entries, [id]: v });
  const markAll = (v) => { const e = {}; students.forEach((s) => { e[s.id] = v; }); setData('entries', e); };
  const save = (e) => { e.preventDefault(); post(base, { preserveScroll: true }); };

  return (
    <DashboardLayout title={isAttendance ? 'Take Attendance' : 'Marks Entry'}>
      <div className="panel" style={{ marginBottom: '1.2rem' }}>
        <div className="form-grid">
          <div className="field">
            <label>Course</label>
            <select className="input" value={course?.id || ''} onChange={(e) => select({ course_id: e.target.value || undefined, date })}>
              <option value="">— Select course —</option>
              {courses.map((c) => <option key={c.id} value={c.id}>{c.code} · {c.title}</option>)}
            </select>
          </div>
          {isAttendance && (
            <div className="field">
              <label>Date</label>
              <input type="date" className="input" value={date} onChange={(e) => select({ course_id: course?.id, date: e.target.value })} />
            </div>
          )}
        </div>
      </div>

      {course && (
        <form onSubmit={save} className="panel">
          <div className="toolbar">
            <h3 className="mb-0">{course.code} — {course.title} ({students.length} students)</h3>
            {isAttendance && (
              <div className="actions">
                <button type="button" className="btn btn-outline btn-sm" onClick={() => markAll('present')}>All present</button>
                <button type="button" className="btn btn-outline btn-sm" onClick={() => markAll('absent')}>All absent</button>
              </div>
            )}
          </div>
          <div className="table-wrap">
            <table className="table">
              <thead><tr><th>Roll</th><th>Name</th><th>{isAttendance ? 'Status' : 'Marks (0–100)'}</th></tr></thead>
              <tbody>
                {students.length === 0 && <tr><td colSpan="3" className="muted text-center">No active students found for this course.</td></tr>}
                {students.map((s) => (
                  <tr key={s.id}>
                    <td>{s.roll}</td><td>{s.name}</td>
                    <td>
                      {isAttendance ? (
                        <select className="input" style={{ maxWidth: 160 }} value={data.entries[s.id]} onChange={(e) => setEntry(s.id, e.target.value)}>
                          <option value="present">Present</option><option value="late">Late</option><option value="absent">Absent</option>
                        </select>
                      ) : (
                        <input type="number" min="0" max="100" step="0.01" className="input" style={{ maxWidth: 160 }} value={data.entries[s.id]} onChange={(e) => setEntry(s.id, e.target.value)} />
                      )}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          <button className="btn" style={{ marginTop: '1rem' }} disabled={processing || students.length === 0}>{processing ? 'Saving…' : 'Save'}</button>
        </form>
      )}
    </DashboardLayout>
  );
}
