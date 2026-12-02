const express = require('express');
const { pool } = require('../db');

const router = express.Router();

// Haversine distance between two lat/lng points, in kilometres
function haversineKm(lat1, lng1, lat2, lng2) {
  const R = 6371;
  const rad = Math.PI / 180;
  const dLat = (lat2 - lat1) * rad;
  const dLng = (lng2 - lng1) * rad;
  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(lat1 * rad) * Math.cos(lat2 * rad) * Math.sin(dLng / 2) * Math.sin(dLng / 2);
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return R * c;
}

// GET /api/discover?q=...&lat=...&lng=...
// Searches restaurants by name (ILIKE) and/or returns those within 50km of lat/lng,
// sorted by haversine distance when location is provided.
router.get('/', async (req, res) => {
  try {
    const { q, lat, lng } = req.query;
    const params = [];
    const conditions = ['1=1'];

    if (q) {
      params.push(`%${q}%`);
      conditions.push(`r.name ILIKE $${params.length}`);
    }

    const wantsLocation = lat !== undefined && lng !== undefined;
    if (wantsLocation) {
      conditions.push('r.lat IS NOT NULL AND r.lng IS NOT NULL');
    }

    let query = `
      SELECT
        r.id, r.name, r.location, r.lat, r.lng,
        (SELECT COUNT(*) FROM menus m WHERE m.restaurant_id = r.id) AS menus_count
      FROM restaurants r
      WHERE ${conditions.join(' AND ')}
    `;

    const result = await pool.query(query, params);
    let rows = result.rows;

    if (wantsLocation) {
      const userLat = parseFloat(lat);
      const userLng = parseFloat(lng);
      const withDistance = rows
        .filter((r) => r.lat !== null && r.lng !== null)
        .map((r) => ({
          id: r.id,
          name: r.name,
          location: r.location,
          lat: r.lat,
          lng: r.lng,
          menus_count: parseInt(r.menus_count, 10) || 0,
          distance_km:
            Math.round(haversineKm(userLat, userLng, parseFloat(r.lat), parseFloat(r.lng)) * 100) / 100,
        }))
        .filter((r) => r.distance_km <= 50)
        .sort((a, b) => a.distance_km - b.distance_km)
        .slice(0, 50);
      return res.json(withDistance);
    }

    const results = rows.map((r) => ({
      id: r.id,
      name: r.name,
      location: r.location,
      lat: r.lat,
      lng: r.lng,
      menus_count: parseInt(r.menus_count, 10) || 0,
    }));

    res.json(results);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// GET /api/discover/:restaurantId/menus — menus + their items for a restaurant.
// Joins menus LEFT JOIN menu_items and returns menus with nested items arrays.
router.get('/:restaurantId/menus', async (req, res) => {
  try {
    const { restaurantId } = req.params;

    const result = await pool.query(
      `SELECT
        m.id AS menu_id,
        m.restaurant_id,
        m.upload_type,
        m.raw_menu_text,
        m.raw_url,
        mi.id AS item_id,
        mi.name AS item_name,
        mi.description,
        mi.price,
        mi.allergens,
        mi.calories,
        mi.category,
        mi.tags
      FROM menus m
      LEFT JOIN menu_items mi ON mi.menu_id = m.id
      WHERE m.restaurant_id = $1
      ORDER BY m.id, mi.name`,
      [restaurantId]
    );

    if (!result.rowCount) {
      return res.json({ menus: [] });
    }

    const menusMap = new Map();
    for (const row of result.rows) {
      if (!menusMap.has(row.menu_id)) {
        menusMap.set(row.menu_id, {
          id: row.menu_id,
          restaurant_id: row.restaurant_id,
          upload_type: row.upload_type,
          raw_menu_text: row.raw_menu_text,
          raw_url: row.raw_url,
          items: [],
        });
      }
      if (row.item_id) {
        menusMap.get(row.menu_id).items.push({
          id: row.item_id,
          menu_id: row.menu_id,
          name: row.item_name,
          description: row.description,
          price: row.price,
          allergens: row.allergens,
          calories: row.calories,
          category: row.category,
          tags: row.tags,
        });
      }
    }

    res.json({ menus: Array.from(menusMap.values()) });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

module.exports = router;