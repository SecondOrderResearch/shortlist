import { useState, useEffect } from 'react';

export default function Discover() {
  const [query, setQuery] = useState('');
  const [results, setResults] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const [selectedRestaurant, setSelectedRestaurant] = useState(null);
  const [menus, setMenus] = useState([]);
  const [loadingMenus, setLoadingMenus] = useState(false);

  // User preferences
  const [allergens, setAllergens] = useState([]);
  const [dislikes, setDislikes] = useState([]);
  const [dietary, setDietary] = useState([]);

  const base = import.meta.env.VITE_API_BASE_URL || '';
  const userId = localStorage.getItem('user_id') || '2';

  // Load user preferences on mount
  useEffect(() => {
    const loadPreferences = async () => {
      const token = localStorage.getItem('token');
      if (!token) return;
      try {
        const res = await fetch(`${base}/api/profile/preferences`, {
                  method: 'GET',
                  headers: { Authorization: `Bearer ${token}` },
                });
        const data = await res.json();
        setAllergens(data.allergens || []);
        setDislikes(data.dislikes || []);
        setDietary(data.dietary || []);
      } catch (err) {
        console.error('Failed to load preferences:', err);
      }
    };
    loadPreferences();
  }, [base]);

  const searchRestaurants = async (q, lat, lng) => {
    setLoading(true);
    setError('');
    try {
      const params = new URLSearchParams();
      if (q) params.set('q', q);
      if (lat !== undefined && lat !== null) {
        params.set('lat', String(lat));
        params.set('lng', String(lng));
      }
      const qs = params.toString();
      const res = await fetch(`${base}/api/discover${qs ? `?${qs}` : ''}`);
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Search failed');
      setResults(Array.isArray(data) ? data : []);
      setSelectedRestaurant(null);
      setMenus([]);
    } catch (err) {
      setError(err.message || 'Something went wrong');
      setResults([]);
    } finally {
      setLoading(false);
    }
  };

  const handleSearch = (e) => {
    e.preventDefault();
    searchRestaurants(query.trim());
  };

  const handleLocation = () => {
    if (!navigator.geolocation) {
      setError('Geolocation is not supported by this browser.');
      return;
    }
    setLoading(true);
    navigator.geolocation.getCurrentPosition(
      (pos) => {
        const { latitude, longitude } = pos.coords;
        searchRestaurants('', latitude, longitude);
      },
      () => {
        setError('Unable to retrieve your location — please allow location access.');
        setLoading(false);
      },
      { timeout: 10000, maximumAge: 60000 }
    );
  };

  const getOrCreateSession = async (restaurantId, userId) => {
    const token = localStorage.getItem('token');
    if (!token) return null;

    const cacheKey = `session_${restaurantId}`;
    let sessionId = localStorage.getItem(cacheKey);
    if (sessionId) return sessionId;

    try {
      const res = await fetch(`${base}/api/sessions`, {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${token}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ user_id: userId, restaurant_id: restaurantId })
      });
      const d = await res.json();
      sessionId = d.id;
      localStorage.setItem(cacheKey, sessionId);
      return sessionId;
    } catch (err) {
      console.error('Session create failed:', err);
      return null;
    }
  };

  // Toggle shortlisted status for a menu item within the session.
  const toggleShortlist = async (itemId, currentlyShortlisted) => {
    const token = localStorage.getItem('token');
    if (!token) return;
    if (!selectedRestaurant) return;
    const userId = localStorage.getItem('user_id') || '2';

    const sessionId = await getOrCreateSession(selectedRestaurant.id, userId);
    if (!sessionId) return;

    let newShortlisted;
    if (currentlyShortlisted.includes(itemId)) {
      newShortlisted = currentlyShortlisted.filter((id) => id !== itemId);
    } else {
      newShortlisted = [...currentlyShortlisted, itemId];
    }

    try {
      await fetch(`${base}/api/sessions/${sessionId}/update`, {
      method: 'PATCH',
      headers: {
        Authorization: `Bearer ${token}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        sessionId,
        shortlisted_items: newShortlisted
      })
      });
    } catch (err) {
      console.error('Shortlist update failed:', err);
    }
  };

  const selectRestaurant = async (restaurant) => {
    setSelectedRestaurant(restaurant);
    setLoadingMenus(true);
    setError('');
    try {
      const res = await fetch(`${base}/api/discover/${restaurant.id}/menus`);
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed to load menu');
      setMenus(Array.isArray(data?.menus) ? data.menus : []);

      // Auto-create a session for this user+restaurant
      await getOrCreateSession(restaurant.id, userId);
    } catch (err) {
      setError(err.message || 'Failed to load menu');
      setMenus([]);
    } finally {
      setLoadingMenus(false);
    }
  };

  const goBack = () => {
    setSelectedRestaurant(null);
    setMenus([]);
    setResults([]);
    setQuery('');
    localStorage.removeItem('session_' + (selectedRestaurant ? selectedRestaurant.id : ''));
  };

  // Filter a menu item out if it conflicts with saved preferences.
  const itemMatchesPreferences = (item) => {
    // Allergens: remove item if it contains any saved allergen
    if (allergens.length > 0 && item.allergens) {
      const itemAllergens = item.allergens.map(String).map((a) => a.toLowerCase());
      const userAllergens = allergens.map(String).map((a) => a.toLowerCase());
      if (userAllergens.some((u) => itemAllergens.includes(u))) {
        return false;
      }
    }

    // Dislikes: remove item if name or description contains any disliked term
    if (dislikes.length > 0) {
      const dislikesLower = dislikes.map((d) => String(d).toLowerCase());
      const nameLower = String(item.name).toLowerCase();
      const descLower = String(item.description || '').toLowerCase();
      const text = nameLower + ' ' + descLower;
      if (dislikesLower.some((d) => text.includes(d))) {
        return false;
      }
    }

    return true;
  };

  return (
    <div className="max-w-3xl mx-auto p-6">
      <h2 className="text-2xl font-bold mb-4">Discover</h2>
      {error && <p className="text-red-600 text-sm mb-4">{error}</p>}

      {!selectedRestaurant ? (
        <section>
          <form onSubmit={handleSearch} className="flex gap-2 mb-6">
            <input
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Search restaurant name..."
              className="flex-1 px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-accent"
            />
            <button
              type="submit"
              disabled={loading}
              className="px-4 py-2 bg-accent text-white rounded hover:bg-teal-700 disabled:opacity-50"
            >
              {loading ? 'Searching...' : 'Search'}
            </button>
            <button
              type="button"
              onClick={handleLocation}
              disabled={loading}
              className="px-4 py-2 bg-ink text-white rounded hover:bg-gray-800 disabled:opacity-50"
            >
              {loading ? '' : 'Use my location'}
            </button>
          </form>

          {loading && <p className="text-gray-600">Loading restaurants...</p>}

          {!loading && results.length === 0 && !error && (
            <p className="text-gray-600">No restaurants found. Try a different name, or use your location.</p>
          )}

          <div className="space-y-3">
            {results.map((r) => (
              <div
                key={r.id}
                onClick={() => selectRestaurant(r)}
                className="border rounded p-4 cursor-pointer hover:border-accent transition-colors"
              >
                <h3 className="font-bold text-lg">{r.name}</h3>
                {r.location && <p className="text-sm text-gray-600 mt-1">{r.location}</p>}
                <div className="mt-2 text-sm text-gray-500 flex gap-2">
                  {r.distance_km !== undefined && <span>{r.distance_km.toFixed(1)} km</span>}
                  <span>{r.menus_count} menu{(r.menus_count !== 1 ? 's' : '')}</span>
                </div>
              </div>
            ))}
          </div>
        </section>
      ) : (
        <section>
          <button onClick={goBack} className="px-4 py-2 bg-ink text-white rounded hover:bg-gray-800 mb-4">
            Back
          </button>
          <h3 className="text-xl font-bold mb-2">{selectedRestaurant.name}</h3>
          {selectedRestaurant.location && <p className="text-sm text-gray-600 mb-4">{selectedRestaurant.location}</p>}

          {loadingMenus && <p className="text-gray-600">Loading menu...</p>}

          {!loadingMenus && menus.length === 0 && (
            <p className="text-gray-600">No menu found for this restaurant.</p>
          )}

          <div className="grid md:grid-cols-2 gap-4">
            {menus.map((menu) => (
              <div key={menu.id} className="border rounded p-4">
                <h4 className="font-bold text-lg mb-2">Menu ({menu.upload_type})</h4>
                {menu.items.length === 0 && <p className="text-gray-500 text-sm">No items in this menu.</p>}
                <div className="space-y-3">
                  {menu.items
                    .filter(itemMatchesPreferences)
                    .map((item) => {
                      const shortlisted = false; // placeholder: true state handled by session
                      return (
                        <div key={item.id} className="border rounded p-3">
                          <h4 className="font-bold text-lg">{item.name}</h4>
                          {item.description && (
                            <p className="text-sm text-gray-500 mt-1">{item.description}</p>
                          )}
                          <div className="mt-2 text-sm text-gray-500">
                            <span>£{Number(item.price || 0).toFixed(2)}</span>
                            {item.calories && <span className="ml-2">{item.calories} cal</span>}
                          </div>
                          {item.allergens?.length > 0 && (
                            <div className="mt-2 flex flex-wrap gap-1">
                              {item.allergens.map((a) => (
                                <span
                                  key={a}
                                  className="px-2 py-1 bg-red-50 text-red-700 rounded-full text-xs border border-red-200"
                                >
                                  {a}
                                </span>
                              ))}
                            </div>
                          )}
                          {item.category && (
                            <p className="mt-2 text-xs text-gray-500">
                              Category: {item.category}
                            </p>
                          )}
                          {/* Shortlist / Remove button */}
                          <div className="mt-3 pt-3 border-t flex items-center gap-2">
                            <button
                              onClick={() => toggleShortlist(item.id, shortlisted ? [item.id] : [])}
                              className="px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700 disabled:opacity-50"
                            >
                              {shortlisted ? 'Remove' : 'Shortlist'}
                            </button>
                            <span className="ml-auto text-sm text-gray-500">
                              {shortlisted ? 'Shortlisted' : 'Not shortlisted'}
                            </span>
                          </div>
                        </div>
                      );
                    })}
                </div>
              </div>
            ))}
          </div>
        </section>
      )}
    </div>
  );
}
