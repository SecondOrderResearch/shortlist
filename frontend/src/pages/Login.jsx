import { useState } from 'react';
import { useNavigate, Link } from 'react-router-dom';

export default function Login() {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);
  const navigate = useNavigate();

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError('');
    setLoading(true);
    try {
      const base = import.meta.env.VITE_API_BASE_URL || '';
      const res = await fetch(`${base}/api/auth/login`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ email, password })
      });
      const data = await res.json();
      if (!res.ok) throw new Error(`HTTP ${res.status} ${res.statusText}`);
      localStorage.setItem('token', data.token);
      localStorage.setItem('user', JSON.stringify(data.user));
      localStorage.setItem('user_id', String(data.user?.id));
      localStorage.setItem('role', data.user?.role);
      localStorage.setItem('userName', data.user?.name || '');
      const role = data.user?.role;
      navigate(role === 'restaurant_admin' ? '/admin' : '/upload');
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="max-w-md mx-auto mt-16 p-6 bg-white rounded-lg shadow">
      <h2 className="text-2xl font-bold mb-6 text-center">Login</h2>
      <form onSubmit={handleSubmit} className="space-y-4">
        {error && <p className="text-red-600 text-sm text-center">{error}</p>}
        <div>
          <label className="block text-sm font-medium mb-1">Email</label>
          <input
            type="email"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            required
            className="w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-accent"
          />
        </div>
        <div>
          <label className="block text-sm font-medium mb-1">Password</label>
          <input
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            required
            className="w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-accent"
          />
        </div>
        <button
          type="submit"
          disabled={loading}
          className="w-full py-2 bg-accent text-white rounded hover:bg-teal-700 disabled:opacity-50"
        >
          {loading ? 'Logging in...' : 'Login'}
        </button>
      </form>
      <div className="mt-6 p-4 border rounded bg-gray-100 text-sm text-ink">
        <p className="mb-2 font-semibold">Demo credentials</p>
        <p className="mb-1">Customer demo: customer@shortlist.test / admin123</p>
        <p className="mb-2">Restaurant admin demo: admin@shortlist.test / admin123</p>
        <p className="font-semibold">
          Restaurant owner? <Link to="/admin" className="text-accent underline">Sign in to reach your dashboard → /admin</Link>
        </p>
      </div>
      <p className="mt-4 text-center text-sm">
        Don't have an account? <Link to="/register" className="text-accent hover:underline">Register</Link>
      </p>
    </div>
  );
}