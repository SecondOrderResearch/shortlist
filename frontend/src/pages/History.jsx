import { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';

export default function History() {
  const navigate = useNavigate();
  const [history, setHistory] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');

  const base = import.meta.env.VITE_API_BASE_URL || '';
  const token = localStorage.getItem('token');

  // Redirect if not logged in
  useEffect(() => {
    if (!token) {
      navigate('/login', { replace: true });
    }
  }, [token, navigate]);

  // Load history on mount
  useEffect(() => {
    if (!token) return;
    loadHistory();
  }, [token]);

  const loadHistory = async () => {
    setLoading(true);
    setError('');
    try {
      const res = await fetch(`${base}/api/profile/history`, {
        headers: { Authorization: `Bearer ${token}` }
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed to load history');
      setHistory(data || []);
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  const formatDate = (ts) => {
    const d = new Date(ts);
    const now = new Date();
    const diffMs = now - d;
    const diffDays = Math.floor(diffMs / (1000 * 60 * 60 * 24));
    if (diffDays === 0) return 'Today';
    if (diffDays === 1) return 'Yesterday';
    if (diffDays < 7) return `${diffDays} days ago`;
    return d.toLocaleDateString(undefined, { month: 'short', day: 'numeric', year: 'numeric' });
  };

  const formatAbsolute = (ts) => {
    return new Date(ts).toLocaleString(undefined, {
      month: 'short',
      day: 'numeric',
      year: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    });
  };

  if (!token) return null;

  return (
    <div className="max-w-3xl mx-auto p-6">
      <h2 className="text-2xl font-bold mb-6 text-ink">History</h2>
      {error && <p className="text-red-600 text-sm mb-4">{error}</p>}
      {loading && <p className="text-gray-600 mb-4">Loading history...</p>}

      {history.length === 0 && !loading && (
        <div className="text-center py-12">
          <p className="text-gray-600 text-lg mb-4">No sessions yet</p>
          <p className="text-sm text-gray-500">Your past menu sessions will appear here.</p>
        </div>
      )}

      {history.length > 0 && (
        <div className="space-y-4">
          {history.map((session) => (
            <div
              key={session.session_id}
              className="bg-white border rounded-lg p-5 shadow-sm hover:shadow-md transition-shadow"
            >
              <div className="flex flex-col md:flex-row md:items-start md:justify-between gap-4 mb-3">
                <div>
                  <h3 className="text-lg font-semibold text-ink">{session.restaurant_name}</h3>
                  <p className="text-sm text-gray-500 mt-1">
                    {formatDate(session.timestamp)} · {formatAbsolute(session.timestamp)}
                  </p>
                </div>
              </div>

              <div className="grid grid-cols-2 md:grid-cols-4 gap-4 text-sm mb-4">
                <div className="bg-gray-50 rounded p-3">
                  <p className="font-medium text-gray-600">Viewed</p>
                  <p className="text-2xl font-bold text-ink">{session.viewed?.length || 0}</p>
                </div>
                <div className="bg-gray-50 rounded p-3">
                  <p className="font-medium text-gray-600">Shortlisted</p>
                  <p className="text-2xl font-bold text-accent">{session.shortlisted?.length || 0}</p>
                </div>
                <div className="bg-gray-50 rounded p-3">
                  <p className="font-medium text-gray-600">Removed</p>
                  <p className="text-2xl font-bold text-red-600">{session.removed?.length || 0}</p>
                </div>
                <div className="bg-gray-50 rounded p-3">
                  <p className="font-medium text-gray-600">Filtered</p>
                  <p className="text-2xl font-bold text-orange-600">{session.filtered?.length || 0}</p>
                </div>
              </div>

              {session.shortlisted?.length > 0 && (
                <div className="mb-3">
                  <p className="text-sm font-medium text-ink mb-2">Shortlisted Dishes</p>
                  <div className="flex flex-wrap gap-2">
                    {session.shortlisted.map((item) => (
                      <span
                        key={item.id}
                        className="px-2 py-1 bg-green-50 text-green-800 rounded text-sm border border-green-200"
                      >
                        {item.name}
                      </span>
                    ))}
                  </div>
                </div>
              )}

              {session.final_choice_name && (
                <div className="p-3 bg-green-50 border border-green-200 rounded">
                  <p className="text-sm font-medium text-green-800 mb-1">Final Choice</p>
                  <p className="text-green-700">{session.final_choice_name}</p>
                </div>
              )}

              {(!session.shortlisted?.length && !session.final_choice_name) && (
                <p className="text-sm text-gray-500">No shortlisted items or final choice recorded.</p>
              )}
            </div>
          ))}
        </div>
      )}
    </div>
  );
}