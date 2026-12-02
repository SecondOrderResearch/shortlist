const express = require('express');
const jwt = require('jsonwebtoken');
const { pool } = require('../db');

const router = express.Router();

// JWT verification middleware
function authMiddleware(req, res, next) {
  const authHeader = req.headers.authorization;
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(401).json({ error: 'Unauthorized' });
  }
  const token = authHeader.slice(7);
  try {
    const payload = jwt.verify(token, process.env.JWT_SECRET || 'change-me');
    req.user = payload;
    next();
  } catch (err) {
    return res.status(401).json({ error: 'Invalid token' });
  }
}

// GET /preferences — return saved preferences for current user
router.get('/preferences', authMiddleware, async (req, res) => {
  try {
    const result = await pool.query(
      'SELECT saved_allergens, saved_dislikes, dietary_preferences FROM users WHERE id = $1',
      [req.user.sub]
    );
    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'User not found' });
    }
    const row = result.rows[0];
    res.json({
      allergens: row.saved_allergens || [],
      dislikes: row.saved_dislikes || [],
      dietary: row.dietary_preferences || []
    });
  } catch (err) {
    console.error('GET /preferences error:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// PUT /preferences — save preferences for current user
router.put('/preferences', authMiddleware, async (req, res) => {
  try {
    const { allergens = [], dislikes = [], dietary = [] } = req.body || {};
    const result = await pool.query(
      'UPDATE users SET saved_allergens = $1, saved_dislikes = $2, dietary_preferences = $3 WHERE id = $4 RETURNING saved_allergens, saved_dislikes, dietary_preferences',
      [allergens, dislikes, dietary, req.user.sub]
    );
    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'User not found' });
    }
    const row = result.rows[0];
    res.json({
      allergens: row.saved_allergens || [],
      dislikes: row.saved_dislikes || [],
      dietary: row.dietary_preferences || []
    });
  } catch (err) {
    console.error('PUT /preferences error:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// GET /history — return user's past sessions with enriched item names
router.get('/history', authMiddleware, async (req, res) => {
  try {
    const sessionsResult = await pool.query(
      `SELECT s.id, s.restaurant_id, r.name AS restaurant_name,
              s.viewed_items, s.allergen_filtered_items, s.manually_removed_items,
              s.shortlisted_items, s.final_choice, s.session_timestamp
       FROM sessions s
       LEFT JOIN restaurants r ON r.id = s.restaurant_id
       WHERE s.user_id = $1
       ORDER BY s.session_timestamp DESC
       LIMIT 50`,
      [req.user.sub]
    );

    if (sessionsResult.rows.length === 0) {
      return res.json([]);
    }

    // Collect all item IDs across all sessions for batch resolution
    const allIds = new Set();
    for (const row of sessionsResult.rows) {
      for (const arr of [
        row.viewed_items,
        row.allergen_filtered_items,
        row.manually_removed_items,
        row.shortlisted_items
      ]) {
        if (Array.isArray(arr)) {
          for (const id of arr) {
            allIds.add(String(id));
          }
        }
      }
      if (row.final_choice) {
        allIds.add(String(row.final_choice));
      }
    }

    // Resolve item IDs to names via menu_items
    const nameMap = new Map();
    if (allIds.size > 0) {
      const ids = Array.from(allIds);
      const placeholders = ids.map((_, i) => '$' + (i + 1)).join(',');
      try {
        const itemsResult = await pool.query(
          `SELECT id, name FROM menu_items WHERE id::text IN (${placeholders})`,
          ids
        );
        for (const item of itemsResult.rows) {
          nameMap.set(String(item.id), item.name);
        }
      } catch (err) {
        // Fallback: try without ::text cast (handles UUID[] vs TEXT[] type mismatch)
        console.warn('menu_items lookup with ::text failed, retrying without cast:', err.message);
        try {
          const itemsResult = await pool.query(
            `SELECT id, name FROM menu_items WHERE id IN (${placeholders})`,
            ids
          );
          for (const item of itemsResult.rows) {
            nameMap.set(String(item.id), item.name);
          }
        } catch (err2) {
          console.warn('menu_items lookup without cast also failed:', err2.message);
        }
      }
    }

    // Build enriched response — resolve IDs to {id, name} objects
    const resolveIds = (arr) => {
      if (!Array.isArray(arr)) return [];
      return arr.map((id) => {
        const key = String(id);
        const name = nameMap.get(key);
        return { id: key, name: name || key };
      });
    };

    const history = sessionsResult.rows.map((row) => ({
      session_id: row.id,
      restaurant_name: row.restaurant_name || 'Unknown Restaurant',
      restaurant_id: row.restaurant_id,
      timestamp: row.session_timestamp,
      viewed: resolveIds(row.viewed_items),
      shortlisted: resolveIds(row.shortlisted_items),
      removed: resolveIds(row.manually_removed_items),
      filtered: resolveIds(row.allergen_filtered_items),
      final_choice_name: row.final_choice
        ? (nameMap.get(String(row.final_choice)) || String(row.final_choice))
        : null
    }));

    res.json(history);
  } catch (err) {
    console.error('GET /history error:', err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

module.exports = router;