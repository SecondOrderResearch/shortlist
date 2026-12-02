DELETE FROM sessions WHERE restaurant_id = 5 AND user_id = 1;
INSERT INTO sessions (user_id, restaurant_id, viewed_items, shortlisted_items, manually_removed_items, allergen_filtered_items, final_choice, session_timestamp)
SELECT 1, 5, v, sh, rm, fl, fc, ts + (random() * 45 * 86400) * s
FROM (
  SELECT
    ARRAY(SELECT id::text FROM menu_items WHERE menu_id = (SELECT id FROM menus WHERE restaurant_id = 5 LIMIT 1) ORDER BY random() LIMIT 5) AS v,
    ARRAY(SELECT id::text FROM menu_items WHERE menu_id = (SELECT id FROM menus WHERE restaurant_id = 5 LIMIT 1) ORDER BY random() LIMIT 2) AS sh,
    ARRAY[]::text[] AS rm,
    ARRAY[]::text[] AS fl,
    COALESCE(
      (ARRAY(SELECT id::text FROM menu_items WHERE menu_id = (SELECT id FROM menus WHERE restaurant_id = 5 LIMIT 1) ORDER BY random() LIMIT 2))[1],
      (ARRAY(SELECT id::text FROM menu_items WHERE menu_id = (SELECT id FROM menus WHERE restaurant_id = 5 LIMIT 1) ORDER BY random() LIMIT 5))[1]
    ) AS fc
) sub
CROSS JOIN generate_series(1, 150) AS s
CROSS JOIN generate_series(1,1) AS dummy2
WHERE false;

-- Real insert using generate_series for 150 sessions with varied data
DELETE FROM sessions WHERE restaurant_id = 5 AND user_id = 1;
INSERT INTO sessions (user_id, restaurant_id, viewed_items, shortlisted_items, manually_removed_items, allergen_filtered_items, final_choice, session_timestamp)
SELECT
  1,
  5,
  ARRAY(SELECT id::text FROM menu_items WHERE menu_id = (SELECT id FROM menus WHERE restaurant_id = 5 LIMIT 1) ORDER BY random() LIMIT (1 + floor(random()*4)::int)),
  ARRAY(SELECT id::text FROM menu_items WHERE menu_id = (SELECT id FROM menus WHERE restaurant_id = 5 LIMIT 1) ORDER BY random() LIMIT (1 + floor(random()*2)::int)),
  ARRAY[]::text[],
  ARRAY[]::text[],
  COALESCE(
    (ARRAY(SELECT id::text FROM menu_items WHERE menu_id = (SELECT id FROM menus WHERE restaurant_id = 5 LIMIT 1) ORDER BY random() LIMIT (1 + floor(random()*2)::int)))[1],
    (ARRAY(SELECT id::text FROM menu_items WHERE menu_id = (SELECT id FROM menus WHERE restaurant_id = 5 LIMIT 1) ORDER BY random() LIMIT (1 + floor(random()*4)::int)))[1]
  ),
  NOW() - (random() * 45 * 86400) * s
FROM generate_series(1, 150) AS s;

SELECT count(*) AS heron_sessions FROM sessions WHERE restaurant_id = 5 AND user_id = 1;
