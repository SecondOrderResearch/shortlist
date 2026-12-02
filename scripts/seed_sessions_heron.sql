DELETE FROM sessions WHERE restaurant_id = 5 AND user_id = 1;
DO $$
DECLARE
  s int; v text[]; sh text[]; rm text[]; fl text[]; fc text;
  ts timestamp := now() - interval '45 days'; mi text; mid int; i int;
BEGIN
  SELECT id INTO mid FROM menus WHERE restaurant_id = 5 LIMIT 1;
  FOR s IN 1..150 LOOP
    v := ARRAY[]::text[]; sh := ARRAY[]::text[]; rm := ARRAY[]::text[]; fl := ARRAY[]::text[];
    FOR i IN 1..(3 + floor(random()*4)::int) LOOP
      SELECT id::text INTO mi FROM menu_items WHERE menu_id = mid ORDER BY random() LIMIT 1;
      v := v || mi;
    END LOOP;
    FOR i IN 1..(1 + floor(random()*2)::int) LOOP
      SELECT id::text INTO mi FROM menu_items WHERE menu_id = mid ORDER BY random() LIMIT 1;
      sh := sh || mi;
    END LOOP;
    IF random() < 0.55 THEN
      SELECT id::text INTO mi FROM menu_items WHERE menu_id = mid ORDER BY random() LIMIT 1;
      rm := rm || mi;
    END IF;
    IF random() < 0.45 THEN
      SELECT id::text INTO mi FROM menu_items WHERE menu_id = mid ORDER BY random() LIMIT 1;
      fl := fl || mi;
    END IF;
    fc := COALESCE(sh[1], v[1]);
    INSERT INTO sessions (user_id, restaurant_id, viewed_items, shortlisted_items, manually_removed_items, allergen_filtered_items, final_choice, session_timestamp)
      VALUES (1, 5, v, sh, rm, fl, fc, ts + make_interval(secs => (floor(random()*45))::int) * s);
  END LOOP;
END$$;
SELECT count(*) AS heron_sessions FROM sessions WHERE restaurant_id = 5 AND user_id = 1;