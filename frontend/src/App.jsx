import { useEffect, useState } from 'react';
import { BrowserRouter as Router, Routes, Route, Navigate, Link } from 'react-router-dom';
import Login from './pages/Login';
import Register from './pages/Register';
import Upload from './pages/Upload';
import AdminDashboard from './pages/AdminDashboard';
import AdminRoute from './components/AdminRoute';
import Discover from './pages/Discover';
import Profile from './pages/Profile';
import History from './pages/History';

function ProtectedRoute({ children }) {
  const token = localStorage.getItem('token');
  return token ? children : <Navigate to="/login" replace />;
}

export default function App() {
  const [status, setStatus] = useState('loading');
  const [message, setMessage] = useState('');
  const token = localStorage.getItem('token');
  const userId = localStorage.getItem('user_id') || '2';
  const isAdmin = localStorage.getItem('role') === 'restaurant_admin';
  const userName = localStorage.getItem('userName') || '';

  useEffect(() => {
    const base = import.meta.env.VITE_API_BASE_URL || '';
    fetch(`${base}/api/ping`)
      .then((r) => r.json())
      .then((data) => {
        setStatus('ok');
        setMessage(data.message || data.status || 'ok');
      })
      .catch(() => setStatus('error'));
  }, []);

  return (
    <Router>
      <main className="mx-auto max-w-3xl p-4">
        <h1 className="text-4xl font-bold text-ink">ShortList</h1>
        <nav className="mt-8 mb-6 flex gap-2 flex-wrap">
          <Link to="/discover" className="px-4 py-2 rounded text-ink hover:text-accent">Discover</Link>
          {token ? (
            <>
              <Link to="/profile" className="px-4 py-2 rounded text-ink hover:text-accent">My Preferences</Link>
              <Link to="/history" className="px-4 py-2 rounded text-ink hover:text-accent">History</Link>
              {localStorage.getItem('role') === 'restaurant_admin' && <Link to="/admin" className="px-4 py-2 rounded text-ink hover:text-accent">Admin Dashboard</Link>}
            </>
          ) : null}
          <Link to="/login" className="px-4 py-2 rounded text-ink hover:text-accent">Login</Link>
          <Link to="/register" className="px-4 py-2 rounded text-ink hover:text-accent">Register</Link>
        </nav>
        <div className="flex-1 w-full max-w-2xl">
  {status === 'loading' && <p>Loading...</p>}
  {status === 'error' && <p className="text-sm text-red-500">Service unavailable</p>}
</div>
        <Routes>
          <Route path="/discover" element={<Discover />} />
          <Route path="/login" element={<Login />} />
          <Route path="/register" element={<Register />} />
          <Route path="/profile" element={<ProtectedRoute><Profile /></ProtectedRoute>} />
          <Route path="/history" element={<ProtectedRoute><History /></ProtectedRoute>} />
          <Route
            path="/upload"
            element={
              <ProtectedRoute>
                <Upload />
              </ProtectedRoute>
            }
          />
          <Route
            path="/admin"
            element={
              <AdminRoute>
                <AdminDashboard />
              </AdminRoute>
            }
          />
          <Route path="/" element={<Navigate to={token ? '/discover' : '/login'} replace />} />
        </Routes>
      </main>
    </Router>
  );
}