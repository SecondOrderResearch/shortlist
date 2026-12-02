import { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';

const ALLERGENS = [
  'Gluten','Dairy','Nuts','Peanuts','Shellfish','Fish','Eggs','Soy','Sesame','Mustard','Celery','Sulphites'
];

const DIETARY_OPTIONS = [
  'Vegetarian','Vegan','Halal','Gluten-free','Pescatarian'
];

export default function Profile() {
  const navigate = useNavigate();
  const [allergens, setAllergens] = useState([]);
  const [dislikes, setDislikes] = useState([]);
  const [dietary, setDietary] = useState([]);
  const [dislikeInput, setDislikeInput] = useState('');
  const [loading, setLoading] = useState(false);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState('');
  const [success, setSuccess] = useState('');

  const base = import.meta.env.VITE_API_BASE_URL || '';
  const token = localStorage.getItem('token');

  // Redirect if not logged in
  useEffect(() => {
    if (!token) {
      navigate('/login', { replace: true });
    }
  }, [token, navigate]);

  // Load preferences on mount
  useEffect(() => {
    if (!token) return;
    loadPreferences();
  }, [token]);

  const loadPreferences = async () => {
    setLoading(true);
    setError('');
    try {
      const res = await fetch(`${base}/api/profile/preferences`, {
        headers: { Authorization: `Bearer ${token}` }
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed to load preferences');
      setAllergens(data.allergens || []);
      setDislikes(data.dislikes || []);
      setDietary(data.dietary || []);
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  const toggleAllergen = (a) => {
    setAllergens((prev) =>
      prev.includes(a) ? prev.filter((x) => x !== a) : [...prev, a]
    );
  };

  const addDislike = () => {
    if (dislikeInput.trim()) {
      const newDislikes = dislikeInput
        .split(',')
        .map((s) => s.trim())
        .filter(Boolean);
      setDislikes((prev) => [...new Set([...prev, ...newDislikes])]);
      setDislikeInput('');
    }
  };

  const removeDislike = (d) => {
    setDislikes((prev) => prev.filter((x) => x !== d));
  };

  const toggleDietary = (d) => {
    setDietary((prev) =>
      prev.includes(d) ? prev.filter((x) => x !== d) : [...prev, d]
    );
  };

  const handleSave = async () => {
    setSaving(true);
    setError('');
    setSuccess('');
    try {
      const res = await fetch(`${base}/api/profile/preferences`, {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
          Authorization: `Bearer ${token}`
        },
        body: JSON.stringify({ allergens, dislikes, dietary })
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed to save preferences');
      setSuccess('Preferences saved');
    } catch (err) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  };

  if (!token) return null;

  return (
    <div className="max-w-3xl mx-auto p-6">
      <h2 className="text-2xl font-bold mb-6 text-ink">Preferences</h2>
      {error && <p className="text-red-600 text-sm mb-4">{error}</p>}
      {success && <p className="text-green-600 text-sm mb-4">{success}</p>}
      {loading && <p className="text-gray-600 mb-4">Loading preferences...</p>}

      <div className="space-y-8">
        {/* Allergens */}
        <section>
          <h3 className="text-lg font-semibold mb-3">Allergens</h3>
          <p className="text-sm text-gray-600 mb-3">Select allergens to filter from menus</p>
          <div className="grid grid-cols-2 md:grid-cols-3 gap-2">
            {ALLERGENS.map((a) => (
              <label key={a} className="flex items-center gap-2 p-2 border rounded cursor-pointer hover:bg-gray-50">
                <input
                  type="checkbox"
                  checked={allergens.includes(a)}
                  onChange={() => toggleAllergen(a)}
                  className="w-4 h-4 text-accent focus:ring-accent"
                />
                <span className="text-sm">{a}</span>
              </label>
            ))}
          </div>
        </section>

        {/* Dislikes */}
        <section>
          <h3 className="text-lg font-semibold mb-3">Dislikes</h3>
          <p className="text-sm text-gray-600 mb-3">Add ingredients or dishes you want to avoid (comma-separated)</p>
          <div className="flex gap-2 mb-3">
            <input
              value={dislikeInput}
              onChange={(e) => setDislikeInput(e.target.value)}
              onKeyDown={(e) => e.key === 'Enter' && addDislike()}
              placeholder="e.g. fish, mushrooms, spicy"
              className="flex-1 px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-accent"
            />
            <button
              onClick={addDislike}
              className="px-4 py-2 bg-ink text-white rounded hover:bg-gray-800"
            >
              Add
            </button>
          </div>
          {dislikes.length > 0 && (
            <div className="flex flex-wrap gap-2">
              {dislikes.map((d) => (
                <span
                  key={d}
                  className="flex items-center gap-1 px-3 py-1 bg-gray-100 rounded text-sm"
                >
                  {d}
                  <button
                    onClick={() => removeDislike(d)}
                    className="text-gray-500 hover:text-red-600 font-bold"
                    aria-label={`Remove ${d}`}
                  >
                    &times;
                  </button>
                </span>
              ))}
            </div>
          )}
        </section>

        {/* Dietary Preferences */}
        <section>
          <h3 className="text-lg font-semibold mb-3">Dietary Preferences</h3>
          <p className="text-sm text-gray-600 mb-3">Select your dietary requirements</p>
          <div className="flex flex-wrap gap-2">
            {DIETARY_OPTIONS.map((d) => (
              <button
                key={d}
                type="button"
                onClick={() => toggleDietary(d)}
                className={`px-3 py-1.5 rounded-full text-sm transition-colors ${
                  dietary.includes(d)
                    ? 'bg-accent text-white'
                    : 'bg-gray-100 text-gray-800 hover:bg-gray-200'
                }`}
              >
                {d}
              </button>
            ))}
          </div>
        </section>

        {/* Save Button */}
        <div className="pt-4 border-t">
          <button
            onClick={handleSave}
            disabled={saving}
            className="w-full px-6 py-3 bg-accent text-white rounded hover:bg-teal-700 disabled:opacity-50 font-medium"
          >
            {saving ? 'Saving...' : 'Save Preferences'}
          </button>
        </div>
      </div>
    </div>
  );
}