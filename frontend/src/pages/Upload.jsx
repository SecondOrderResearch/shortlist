import { useState, useEffect } from 'react';
import { useNavigate, Link } from 'react-router-dom';

const ALLERGENS = [
  'Gluten','Dairy','Nuts','Peanuts','Shellfish','Fish','Eggs','Soy','Sesame','Mustard','Celery','Sulphites'
];
const DIETARY_OPTIONS = ['Vegetarian','Vegan','Halal','Gluten-free','Pescatarian'];

export default function Upload() {
  const navigate = useNavigate();
  const [step, setStep] = useState(1); // 1: restaurant picker, 2: upload method, 3: preview, 4: preferences, 5: shortlist
  const [restaurants, setRestaurants] = useState([]);
  const [restaurantId, setRestaurantId] = useState(null);
  const [newRestaurantName, setNewRestaurantName] = useState('');
  const [newRestaurantLoc, setNewRestaurantLoc] = useState('');
  const [menuId, setMenuId] = useState(null);
  const [items, setItems] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const [uploadMethod, setUploadMethod] = useState('text'); // text | image | url
  const [menuText, setMenuText] = useState('');
  const [uploadFile, setUploadFile] = useState(null);
  const [uploadUrl, setUploadUrl] = useState('');
  const [selectedAllergens, setSelectedAllergens] = useState([]);
  const [dislikeInput, setDislikeInput] = useState('');
  const [dislikes, setDislikes] = useState([]);
  const [dietary, setDietary] = useState([]);
  const [shortlisted, setShortlisted] = useState([]);
  const [finalChoice, setFinalChoice] = useState(null);
  const [saveSuccess, setSaveSuccess] = useState('');

  const base = import.meta.env.VITE_API_BASE_URL || '';

  // ---- Step 1: Restaurant picker ----
  useEffect(() => {
    const loadRestaurants = async () => {
      const token = localStorage.getItem('token');
      if (!token) return;
      try {
        const res = await fetch(`${base}/api/admin/restaurants`, {
          headers: { Authorization: `Bearer ${token}` },
        });
        if (res.ok) {
          const data = await res.json();
          setRestaurants(data || []);
        }
      } catch (e) {
        setRestaurants([]);
      }
    };
    loadRestaurants();
  }, [base]);

  const addRestaurant = async () => {
    if (!newRestaurantName.trim()) return;
    setLoading(true); setError('');
    try {
      const token = localStorage.getItem('token');
      const res = await fetch(`${base}/api/admin/restaurants`, {
        method: 'POST',
        headers: {
          Authorization: `Bearer ${token}`,
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          name: newRestaurantName.trim(),
          location: newRestaurantLoc.trim() || '',
        }),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed to create restaurant');
      setRestaurants(prev => [...prev, data]);
      setRestaurantId(data.id);
      setNewRestaurantName(''); setNewRestaurantLoc('');
      setStep(2);
    } catch (err) {
      setError(err.message);
    } finally { setLoading(false); }
  };

  // ---- Step 2: Upload method ----
  const fileToBase64 = (file) => new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onload = () => resolve(reader.result?.toString().split(',')[1] || '');
    reader.onerror = reject;
    reader.readAsDataURL(file);
  });

  const parseUpload = async () => {
    if (!restaurantId) return;
    setLoading(true); setError(''); setSaveSuccess('');
    try {
      let text = menuText;
      let rawUrl = uploadUrl;
      let uploadType = uploadMethod;

      if (uploadFile) {
        const base64 = await fileToBase64(uploadFile);
        text = `data:image/${uploadFile.type.split('/')[1]};base64,${base64}`;
        rawUrl = undefined;
        uploadType = 'image';
      } else if (uploadMethod === 'url') {
        if (!uploadUrl.trim()) throw new Error('Please enter a menu URL');
        rawUrl = uploadUrl;
        text = undefined;
        uploadType = 'url';
      } else {
        if (!menuText.trim()) throw new Error('Please paste menu text');
      }

      const token = localStorage.getItem('token');
      const res = await fetch(`${base}/api/upload`, {
        method: 'POST',
        headers: {
          Authorization: `Bearer ${token}`,
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          restaurantId,
          uploadType,
          rawText: text,
          rawUrl,
        }),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed to upload menu');
      setMenuId(data.menuId);
      setItems(data.items || []);
      setStep(3);
    } catch (err) {
      setError(err.message);
    } finally { setLoading(false); }
  };

  // ---- Steps 3-5: Preferences + shortlist + save ----
  const getFilteredItems = () => items.filter((item) => {
    if (selectedAllergens.length > 0 && item.allergens) {
      const itemAllergens = item.allergens.map(String).map((a) => a.toLowerCase());
      const userAllergens = selectedAllergens.map(String).map((a) => a.toLowerCase());
      if (userAllergens.some((u) => itemAllergens.includes(u))) return false;
    }
    if (dislikes.length > 0) {
      const dislikesLower = dislikes.map((d) => String(d).toLowerCase());
      const text = `${item.name} ${item.description || ''}`.toLowerCase();
      if (dislikesLower.some((d) => text.includes(d))) return false;
    }
    return true;
  });

  const toggleAllergen = (a) => setSelectedAllergens(prev =>
    prev.includes(a) ? prev.filter(x => x !== a) : [...prev, a]
  );

  const addDislike = () => {
    if (!dislikeInput.trim()) return;
    const newDislikes = dislikeInput.split(',').map(s => s.trim()).filter(Boolean);
    setDislikes(prev => [...new Set([...prev, ...newDislikes])]);
    setDislikeInput('');
  };

  const removeDislike = (d) => setDislikes(prev => prev.filter(x => x !== d));

  const toggleDietary = (d) => setDietary(prev =>
    prev.includes(d) ? prev.filter(x => x !== d) : [...prev, d]
  );

  const toggleShortlist = (itemId) => setShortlisted(prev =>
    prev.includes(itemId) ? prev.filter(x => x !== itemId) : [...prev, itemId]
  );

  const setFinal = (itemId) => {
    setFinalChoice(itemId);
    saveSession(itemId);
  };

  const saveSession = async (finalChoiceId) => {
    const token = localStorage.getItem('token');
    if (!token || !restaurantId) return;
    const userId = localStorage.getItem('user_id') || '2';
    try {
      const res = await fetch(`${base}/api/sessions`, {
        method: 'POST',
        headers: {
          Authorization: `Bearer ${token}`,
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          userId,
          restaurantId,
          finalChoice: finalChoiceId || null,
          shortlistedItems: shortlisted,
        }),
      });
      if (res.ok) {
        const session = await res.json();
        localStorage.setItem(`session_${restaurantId}`, session.id);
        setSaveSuccess('Session saved');
        setStep(5);
      } else {
        const data = await res.json();
        throw new Error(data.error || 'Failed to save session');
      }
    } catch (err) {
      setError(err.message);
    }
  };

  const savePreferences = async () => {
    const token = localStorage.getItem('token');
    if (!token) return;
    try {
      const res = await fetch(`${base}/api/profile/preferences`, {
        method: 'PUT',
        headers: {
          Authorization: `Bearer ${token}`,
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          allergens: selectedAllergens,
          dislikes,
          dietary,
        }),
      });
      const data = await res.json();
      if (!res.ok) throw new Error(data.error || 'Failed to save preferences');
      setSaveSuccess('Preferences saved');
    } catch (err) {
      setError(err.message);
    }
  };

  const filteredItems = getFilteredItems();
  const shortlistedItems = filteredItems.filter(i => shortlisted.includes(i.id));

  // ---- UI ----

  if (step === 1) {
    return (
      <div className="max-w-md mx-auto p-6">
        <h2 className="text-2xl font-bold mb-6 text-center">Upload Menu</h2>
        {error && <p className="text-red-600 text-sm mb-4 text-center">{error}</p>}
        {saveSuccess && <p className="text-green-600 text-sm mb-4 text-center">{saveSuccess}</p>}

        <h3 className="text-lg font-semibold mb-3">Choose Restaurant</h3>
        <div className="space-y-3 mb-6">
          {restaurants.map((r) => (
            <button
              key={r.id}
              onClick={() => setRestaurantId(r.id)}
              className={`w-full text-left border rounded-lg p-3 hover:bg-gray-50 transition-colors ${
                restaurantId === r.id ? 'ring-2 ring-accent' : ''
              }`}
            >
              <div className="flex justify-between items-center">
                <span className="font-medium">{r.name}</span>
                {restaurantId === r.id && <span className="text-xs bg-accent text-white px-2 py-0.5 rounded">selected</span>}
              </div>
              {r.location && <p className="text-xs text-gray-500 mt-1">{r.location}</p>}
            </button>
          ))}
        </div>

        <div className="border rounded-lg p-4 mb-6">
          <h3 className="text-lg font-semibold mb-3">Or Add New Restaurant</h3>
          <div className="space-y-3">
            <input
              value={newRestaurantName}
              onChange={(e) => setNewRestaurantName(e.target.value)}
              placeholder="Restaurant name"
              className="w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-accent"
            />
            <input
              value={newRestaurantLoc}
              onChange={(e) => setNewRestaurantLoc(e.target.value)}
              placeholder="Location (e.g. Edinburgh)"
              className="w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-accent"
            />
            <button
              onClick={addRestaurant}
              disabled={loading || !newRestaurantName.trim()}
              className="w-full py-2 bg-accent text-white rounded hover:bg-teal-700 disabled:opacity-50"
            >
              {loading ? 'Creating...' : 'Create Restaurant & Continue'}
            </button>
          </div>
        </div>

        <Link to="/discover" className="text-sm text-accent block text-center">Browse restaurants instead</Link>
      </div>
    );
  }

  if (step === 2) {
    const restaurant = restaurants.find(r => r.id === restaurantId);
    return (
      <div className="max-w-2xl mx-auto p-6">
        <h2 className="text-2xl font-bold mb-4">Upload Menu for {restaurant?.name}</h2>
        {error && <p className="text-red-600 text-sm mb-4">{error}</p>}

        <p className="text-sm text-gray-600 mb-6">
          Choose how you want to add the menu.
        </p>

        <div className="space-y-4">
          {/* Paste text */}
          <button
            onClick={() => setUploadMethod('text')}
            className={`w-full text-left border rounded-lg p-4 hover:bg-gray-50 transition-colors ${
              uploadMethod === 'text' ? 'bg-accent text-white border-accent' : 'bg-white text-gray-800'
            }`}
          >
            <div className="flex items-start gap-3">
              <span className="text-xl">📋</span>
              <div>
                <div className="font-medium">{uploadMethod === 'text' ? 'Paste Menu Text' : 'Paste Menu Text'}</div>
                <div className="text-xs text-gray-600 mt-1">Copy/paste menu text directly</div>
              </div>
            </div>
          </button>

          {uploadMethod === 'text' && (
            <textarea
              value={menuText}
              onChange={(e) => setMenuText(e.target.value)}
              rows={8}
              className="w-full px-3 py-2 border rounded mt-3 focus:outline-none focus:ring-2 focus:ring-accent"
              placeholder="Paste menu text here..."
            />
          )}

          {/* Upload photo */}
          <button
            onClick={() => setUploadMethod('image')}
            className={`w-full text-left border rounded-lg p-4 hover:bg-gray-50 transition-colors ${
              uploadMethod === 'image' ? 'bg-accent text-white border-accent' : 'bg-white text-gray-800'
            }`}
          >
            <div className="flex items-start gap-3">
              <span className="text-xl">📷</span>
              <div>
                <div className="font-medium">Upload Photo / PDF</div>
                <div className="text-xs text-gray-600 mt-1">Take or upload a photo of the menu</div>
              </div>
            </div>
          </button>

          {uploadMethod === 'image' && (
            <div className="mt-3">
              <label className="block text-sm font-medium mb-2">Choose file</label>
              <input
                type="file"
                accept="image/*,.pdf"
                onChange={(e) => {
                  if (e.target.files && e.target.files[0]) {
                    setUploadFile(e.target.files[0]);
                  }
                }}
                className="block w-full text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded file:border-0 file:text-sm file:font-semibold file:bg-accent file:text-white hover:file:bg-teal-700 cursor-pointer"
              />
              {uploadFile && (
                <p className="text-xs text-green-600 mt-2">
                  {uploadFile.name} • {(uploadFile.size / 1024).toFixed(0)} KB
                </p>
              )}
            </div>
          )}

          {/* From URL */}
          <button
            onClick={() => setUploadMethod('url')}
            className={`w-full text-left border rounded-lg p-4 hover:bg-gray-50 transition-colors ${
              uploadMethod === 'url' ? 'bg-accent text-white border-accent' : 'bg-white text-gray-800'
            }`}
          >
            <div className="flex items-start gap-3">
              <span className="text-xl">🔗</span>
              <div>
                <div className="font-medium">From URL</div>
                <div className="text-xs text-gray-600 mt-1">Enter a menu page URL</div>
              </div>
            </div>
          </button>

          {uploadMethod === 'url' && (
            <input
              type="text"
              value={uploadUrl}
              onChange={(e) => setUploadUrl(e.target.value)}
              placeholder="https://example.com/menu"
              className="w-full px-3 py-2 border rounded mt-3 focus:outline-none focus:ring-2 focus:ring-accent"
            />
          )}
        </div>

        <div className="mt-8 flex gap-4">
          <button
            onClick={() => setStep(1)}
            className="px-4 py-2 bg-ink text-white rounded hover:bg-gray-800"
          >
            Back
          </button>
          <button
            onClick={parseUpload}
            disabled={loading || !canUpload()}
            className="px-6 py-2 bg-accent text-white rounded hover:bg-teal-700 disabled:opacity-50"
          >
            {loading ? 'Parsing...' : 'Parse Menu'}
          </button>
        </div>
      </div>
    );
  }

  if (step === 3) {
    const restaurant = restaurants.find(r => r.id === restaurantId);
    return (
      <div className="max-w-2xl mx-auto p-6">
        <h2 className="text-2xl font-bold mb-4">Review Menu Items</h2>
        {error && <p className="text-red-600 text-sm mb-4">{error}</p>}
        <p className="text-sm text-gray-600 mb-4">
          {items.length} item(s) parsed from {restaurant?.name}.
        </p>

        <div className="grid md:grid-cols-2 gap-4 mb-6">
          {items.map((item) => (
            <div key={item.id} className="border rounded p-3">
              <h4 className="font-bold text-lg">{item.name}</h4>
              {item.description && <p className="text-sm text-gray-500 mt-1">{item.description}</p>}
              <div className="mt-2 text-sm text-gray-600">
                £{Number(item.price || 0).toFixed(2)}
                {item.calories && <span className="ml-2">{item.calories} cal</span>}
              </div>
              {item.allergens?.length > 0 && (
                <div className="mt-2 flex flex-wrap gap-1">
                  {item.allergens.map((a) => (
                    <span key={a} className="px-2 py-1 bg-red-50 text-red-700 rounded-full text-xs border border-red-200">{a}</span>
                  ))}
                </div>
              )}
            </div>
          ))}
        </div>

        <div className="mt-8 flex gap-4">
          <button onClick={() => setStep(2)} className="px-4 py-2 bg-ink text-white rounded hover:bg-gray-800">
            Edit Upload
          </button>
          <button
            onClick={() => setStep(4)}
            className="px-6 py-2 bg-accent text-white rounded hover:bg-teal-700"
          >
            Set Preferences
          </button>
        </div>
      </div>
    );
  }

  if (step === 4) {
    const restaurant = restaurants.find(r => r.id === restaurantId);
    return (
      <div className="max-w-md mx-auto p-6">
        <h2 className="text-2xl font-bold mb-6 text-center">Preferences for {restaurant?.name}</h2>
        {error && <p className="text-red-600 text-sm mb-4 text-center">{error}</p>}
        {saveSuccess && <p className="text-green-600 text-sm mb-4 text-center">{saveSuccess}</p>}

        <section className="space-y-5 mb-6">
          <h3 className="text-lg font-semibold">Allergens</h3>
          <div className="grid grid-cols-2 md:grid-cols-4 gap-2">
            {ALLERGENS.map((a) => (
              <label key={a} className="flex items-center gap-2 p-2 border rounded cursor-pointer hover:bg-gray-50">
                <input
                  type="checkbox"
                  checked={selectedAllergens.includes(a)}
                  onChange={() => toggleAllergen(a)}
                  className="w-4 h-4 text-accent focus:ring-accent"
                />
                <span className="text-sm">{a}</span>
              </label>
            ))}
          </div>
        </section>

        <section className="space-y-3 mb-6">
          <h3 className="text-lg font-semibold">Dislikes</h3>
          <p className="text-sm text-gray-600">Add ingredients or dishes to avoid (comma-separated)</p>
          <div className="flex gap-2">
            <input
              value={dislikeInput}
              onChange={(e) => setDislikeInput(e.target.value)}
              onKeyDown={(e) => e.key === 'Enter' && addDislike()}
              placeholder="e.g. fish, mushrooms"
              className="flex-1 px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-accent"
            />
            <button onClick={addDislike} className="px-4 py-2 bg-ink text-white rounded hover:bg-gray-800">
              Add
            </button>
          </div>
          {dislikes.length > 0 && (
            <div className="flex flex-wrap gap-2 mt-2">
              {dislikes.map((d) => (
                <span key={d} className="flex items-center gap-1 px-3 py-1 bg-gray-100 rounded text-sm">
                  {d}
                  <button onClick={() => removeDislike(d)} className="text-gray-500 hover:text-red-600">×</button>
                </span>
              ))}
            </div>
          )}
        </section>

        <section className="space-y-2 mb-6">
          <h3 className="text-lg font-semibold">Dietary Preferences</h3>
          <div className="flex flex-wrap gap-2">
            {DIETARY_OPTIONS.map((d) => (
              <button
                key={d}
                type="button"
                onClick={() => toggleDietary(d)}
                className={`px-3 py-1.5 rounded-full text-sm transition-colors ${
                  dietary.includes(d) ? 'bg-accent text-white' : 'bg-gray-100 text-gray-800 hover:bg-gray-200'
                }`}
              >
                {d}
              </button>
            ))}
          </div>
        </section>

        <div className="flex gap-4 justify-between pt-4 border-t">
          <button onClick={() => setStep(3)} className="px-4 py-2 bg-ink text-white rounded hover:bg-gray-800">
            Back
          </button>
          <button
            onClick={() => savePreferences().then(() => setStep(5))}
            className="px-6 py-2 bg-teal-600 text-white rounded hover:bg-teal-700"
          >
            Save & Shortlist
          </button>
        </div>
      </div>
    );
  }

  if (step === 5) {
    const restaurant = restaurants.find(r => r.id === restaurantId);
    const filtered = filteredItems;
    return (
      <div className="max-w-2xl mx-auto p-6">
        <h2 className="text-2xl font-bold mb-4">Your Shortlist</h2>
        {error && <p className="text-red-600 text-sm mb-4">{error}</p>}
        {saveSuccess && <p className="text-green-600 text-sm mb-4">{saveSuccess}</p>}

        <p className="text-sm text-gray-600 mb-4">
          {filtered.length} item(s) remain after your filters.
          {shortlistedItems.length} shortlisted.
        </p>

        <div className="grid md:grid-cols-2 gap-4 mb-6">
          {filtered.map((item) => {
            const isShortlisted = shortlisted.includes(item.id);
            return (
              <div key={item.id} className={`border rounded p-4 ${isShortlisted ? 'ring-2 ring-accent' : ''}`}>
                <h4 className="font-bold text-lg">{item.name}</h4>
                {item.description && <p className="text-sm text-gray-500 mt-1">{item.description}</p>}
                <div className="mt-2 text-sm text-gray-600">
                  £{Number(item.price || 0).toFixed(2)}
                  {item.calories && <span className="ml-2">{item.calories} cal</span>}
                </div>
                {item.allergens?.length > 0 && (
                  <div className="mt-2 flex flex-wrap gap-1">
                    {item.allergens.map((a) => (
                      <span key={a} className="px-2 py-1 bg-red-50 text-red-700 rounded-full text-xs border border-red-200">{a}</span>
                    ))}
                  </div>
                )}
                <div className="mt-3 flex items-center gap-2">
                  <button
                    onClick={() => toggleShortlist(item.id)}
                    className={`px-3 py-1 rounded text-sm ${
                      isShortlisted ? 'bg-accent text-white' : 'bg-gray-200 text-gray-800'
                    }`}
                  >
                    {isShortlisted ? 'Shortlisted' : 'Shortlist'}
                  </button>
                  {isShortlisted && (
                    <button
                      onClick={() => setFinal(item.id)}
                      className="px-3 py-1 rounded text-sm bg-ink text-white"
                    >
                      Most Likely
                    </button>
                  )}
                </div>
              </div>
            );
          })}
        </div>

        <div className="mb-6 p-4 bg-gray-50 rounded">
          <p className="font-medium mb-2">Shortlisted items:</p>
          <div className="flex flex-wrap gap-2">
            {shortlistedItems.map((id) => (
              <span
                key={id}
                className="inline-block px-2 py-1 bg-accent text-white rounded text-xs"
              >
                {items.find((i) => i.id === id)?.name || id}
              </span>
            )) || <span className="text-gray-500">None yet</span>}
          </div>
        </div>

        {finalChoice && (
          <div className="mb-6 p-4 bg-green-50 border rounded">
            <p className="text-green-800 font-medium">Final choice:</p>
            <p className="text-lg">{items.find((i) => i.id === finalChoice)?.name}</p>
          </div>
        )}

        <div className="flex gap-3 justify-center">
          <button
            onClick={() => setStep(1)}
            className="px-6 py-2 bg-accent text-white rounded hover:bg-teal-700"
          >
            Upload Another Menu
          </button>
          <Link to="/discover" className="px-6 py-2 bg-ink text-white rounded hover:bg-gray-800">
            Browse Menus
          </Link>
        </div>
      </div>
    );
  }

  return null;
}

function canUpload() {
  return true;
}