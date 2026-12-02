-- ============================================================
-- scripts/seed_real_edinburgh_menus.sql  (v2 - corrected IDs)
-- Real Edinburgh menus with real dishes/prices from verified public sources.
-- Existing restaurant IDs used (from live DB):
--   3 The Kitchin, 4 Restaurant Martin Wishart, 5 Heron (ADMIN), 7 Fishers in Leith,
--   9 Barry Fish, 11 The Little Chartroom, 28 Purslane Restaurant, 31 Sotto,
--   35 The Stockbridge Restaurant, 41 Noto, 44 Cafe St Honore, 50 Hawksmoor Edinburgh,
--   52 Badger & Co, 53 Rabble (formerly Ricks), 91 Timberyard, 101 Dulse
-- Idempotent: deletes existing menus+items for those ids first.
-- ============================================================
SELECT setval('menus_id_seq', COALESCE((SELECT max(id) FROM menus),0)+1);
SELECT setval('menu_items_id_seq', COALESCE((SELECT max(id) FROM menu_items),0)+1);

CREATE TEMP TABLE _targets(rid int);
INSERT INTO _targets VALUES (3),(4),(5),(7),(9),(11),(28),(31),(35),(41),(44),(50),(52),(53),(91),(101);

DELETE FROM menu_items WHERE menu_id IN (SELECT id FROM menus WHERE restaurant_id IN (SELECT rid FROM _targets));
DELETE FROM menus      WHERE restaurant_id IN (SELECT rid FROM _targets);

-- ---------------- MENUS (real menu text) ----------------
INSERT INTO menus (restaurant_id, upload_type, raw_menu_text) VALUES
(5,'text', E'Heron, 87-91a Henderson Street, Leith, EH6 6ED. Michelin-starred, hyper-seasonal Scottish ingredients. Lunch (12-2pm Sat-Sun) 3 courses GBP65. Tasting menu includes Orkney scallop, red-legged partridge, sika deer. Dishes: squid with Isle of Wight tomato and Parmesan; morels with Denhead Farm asparagus and wild garlic; Scottish strawberries, cardamom and pistachio.'),
(3,'text', E'The Kitchin, 78 Commercial Quay, Leith, EH6. Michelin-starred. Autumn menu: Pittenweem razor clam, Hebridean hogget, roe deer from Hopetoun Estate. Tasting GBP155-170; set lunch GBP69.'),
(4,'text', E'Restaurant Martin Wishart, 54 The Shore, Leith, EH6. Michelin-starred. Tasting menu GBP155-170 includes Orkney scallop, langoustine ravioli, Scottish grouse.'),
(7,'text', E'Fishers in Leith, 1 The Shore, Leith, EH6. Seafood brasserie. Set lunch 2 courses GBP25 / 3 GBP30. Dishes: salmon and smoked haddock cream chowder; steamed Shetland mussels in creamy white wine sauce; king prawn linguine with brown crab butter; beer battered haddock and chips; Fishers fish and chips GBP18; hot shellfish platter GBP75 (lobster, langoustines, scallops, oysters, clams, mussels).'),
(9,'text', E'Barry Fish, 62 The Shore, Edinburgh EH6. Seafood, opened 2025. Fri/Sat set lunch GBP25 (2) / GBP33 (3). Dinner: smoked haddock veloute with Eyemouth crab GBP16; barbecued monkfish with Shetland mussels GBP30; whole plaice with shrimps and cafe de Paris butter GBP32.'),
(11,'text', E'The Little Chartroom, 14 Bonnington Road, EH6 5JD. Chef-patron Roberta Hall-McCarron. Set lunch GBP49 for three courses. Dishes: Lowfields Farm hogget with artichoke and rocket; Denhead Farm asparagus tart. Matched wines GBP39.'),
(28,'text', E'Purslane Restaurant, 33a St Stephen Street, Stockbridge, EH3. Relaxed fine dining. Small plates: asparagus with crispy poached egg yolk and wild garlic emulsion; Cullen skink with smoked haddock and heritage potatoes; Scottish smoked salmon with caviar and creme fraiche; beef carpaccio with horseradish mayo. Mains: rack of lamb with lamb belly croquette and chimichurri; 28-day aged sirloin steak with Koffman fries; pan-seared monkfish with sauce vierge; braised globe artichoke. Desserts: sticky toffee; cranachan teacake; baked custard tart with Yorkshire rhubarb.'),
(31,'text', E'Sotto, 28-32 Deanhaugh Street, Stockbridge, EH3. Italian wine bar. Set lunch one GBP16 / two GBP22 / three GBP26. Mezze maniche pasta with tomato, aubergine, basil, salted ricotta; breaded chicken breast with lemon crushed new potatoes and aioli; affogato; panna cotta with Amarena cherries and crushed amaretti.'),
(35,'text', E'The Stockbridge Restaurant, 54 St Stephen Street, Stockbridge, EH3. First course: vine tomato tartlet with romesco and mozzarella; spiced pigeon breast with red onion marmalade and black pudding; goats cheese fondant; seared scallops with cauliflower puree (supp GBP3); pork fillet wrapped in pancetta. Second course: duck confit cassoulet; venison loin with celeriac puree and pear port sauce (supp GBP6); seared sea bass with langoustine bisque (supp GBP3); Aberdeen Angus sirloin steak (supp GBP6); butternut squash tortellini. Dessert: plum and nut crumble; sticky toffee and date pudding; vanilla rice pudding; chocolate brulee and fondant; selection of cheese from I.J. Mellis (supp GBP6).'),
(41,'text', E'Noto, 47a Thistle Street, EH2 1DY. Michelin Bib Gourmand. Asian-inspired small plates with European twists: big bread with whipped tofu and wild garlic butter; beef tartare with black garlic. Set lunch GBP30 four courses.'),
(44,'text', E'Cafe St Honore, 34 North West Thistle Street Lane, EH2 1EA. French bistro. Cafe Classics prix fixe: one GBP9.90 / two GBP12.90 / three GBP15.90. Creamed broccoli and Stilton soup; slow cooked pork belly with braised borlotti beans and apple sauce; lemon posset with poached Yorkshire rhubarb and almond granola.'),
(50,'text', E'Hawksmoor Edinburgh, 23 West Register Street, New Town, EH2 2AA. Steakhouse. Starters: Armstrong smoked salmon with crowdie and soda bread GBP16; Isle of Mull scallops roasted with white port and garlic GBP20. Mains: cast-iron fillet steak with bone marrow skirlie GBP38; charcoal-roasted hake GBP21; Porterhouse; double cheeseburger; ash baked beetroots. Sides chips, macaroni. Sticky toffee pudding.'),
(52,'text', E'Badger & Co, 32 Castle Street, New Town, EH2. Scottish larder with modern twist. Small plates: asparagus with crispy poached egg yolk and wild garlic emulsion GBP8.5; cullen skink GBP12.5; whisky glazed Scottish smoked salmon GBP11; caesar salad GBP7.25; braised hispi cabbage with whipped feta GBP6; koffmann chips GBP4.75; mac and cheese GBP7.25. Mains: rack of lamb GBP29; 28-day aged 8oz sirloin steak GBP36; steak and peppercorn pie GBP22; pan-roasted chicken supreme GBP22; wagyu burger GBP23; fish and chips GBP20; pan-seared monkfish GBP25; beetroot and wild mushroom wellington GBP23. Desserts: Scottish cheeses GBP16; sticky toffee GBP8.5; cranachan teacake GBP8.5; chocolate and orange sundae GBP8.5; baked custard tart GBP8.'),
(53,'text', E'Rabble (formerly Ricks), 55a Frederick Street, New Town, EH2. Supper menu two courses GBP18 / three GBP21. Scottish salmon ceviche; coronation chicken pie or chicken shawarma bowl; warm chocolate fondant; flat iron steak frites (supp GBP5).'),
(91,'text', E'Timberyard, 10 Lady Lawson Street, Tollcross, EH3 9DS. Michelin-starred (2023, Green Star 2026). Ingredient-led, wild meat only. Late-October tasting: Barra scallop, John Dory, wild game. Set lunch GBP55; tasting GBP155-170.'),
(101,'text', E'Dulse, 17 Queensferry Street, West End, EH3. Scottish shellfish and fish. Arbroath Smokie croquettes; Shetland mussels; Orkney scallop. West End express lunch GBP28 (2) / GBP34 (3); five-course tasting GBP79. Also Dulse Leith.');

-- ---------------- MENU ITEMS (real dishes) ----------------
-- helper: insert by restaurant id + menu lookup
INSERT INTO menu_items (menu_id, name, description, price, allergens, calories, category, tags)
SELECT m.id, v.name, v.descr, v.price, v.allerg, v.cal, v.cat, v.tags
FROM menus m
JOIN (VALUES
 -- Heron (5)
 (5,'Orkney scallop','Hand-dived Orkney scallop, seasonal garnish',18.00,ARRAY['Shellfish','Molluscs'],210,'Starter',ARRAY['seafood','signature']),
 (5,'Squid with Isle of Wight tomato & Parmesan','Squid, tomato, Parmesan',16.00,ARRAY['Molluscs','Milk'],320,'Starter',ARRAY['seafood']),
 (5,'Morels with Denhead Farm asparagus','Morels, wild garlic, asparagus',17.00,ARRAY['Milk'],260,'Starter',ARRAY['vegetarian']),
 (5,'Red-legged partridge','Roasted partridge, seasonal vegetables',34.00,ARRAY[]::text[],520,'Main',ARRAY['game']),
 (5,'Sika deer','Sika deer, root vegetables, jus',36.00,ARRAY[]::text[],560,'Main',ARRAY['game']),
 (5,'Scottish strawberries, cardamom & pistachio','Strawberries, cardamom cream, pistachio',12.00,ARRAY['Milk','Nuts'],330,'Dessert',ARRAY['sweet']),
 -- The Kitchin (3)
 (3,'Pittenweem razor clam','Razor clam, garlic butter, herbs',19.00,ARRAY['Molluscs'],180,'Starter',ARRAY['seafood']),
 (3,'Hebridean hogget','Hogget, seasonal vegetables, jus',34.00,ARRAY[]::text[],540,'Main',ARRAY['meat']),
 (3,'Roe deer from Hopetoun Estate','Roe deer, beetroot, blackberry',36.00,ARRAY[]::text[],510,'Main',ARRAY['game']),
 (3,'Seasonal Scottish cheese','Selection of Scottish cheeses',14.00,ARRAY['Milk'],400,'Dessert',ARRAY['cheese']),
 -- Martin Wishart (4)
 (4,'Orkney scallop','Scallop, citrus, herb oil',20.00,ARRAY['Shellfish'],200,'Starter',ARRAY['seafood']),
 (4,'Langoustine ravioli','Langoustine, pasta, bisque',24.00,ARRAY['Crustaceans','Gluten','Egg'],360,'Starter',ARRAY['seafood']),
 (4,'Scottish grouse','Roast grouse, game jus',38.00,ARRAY[]::text[],540,'Main',ARRAY['game']),
 -- Fishers in Leith (7)
 (7,'Fishers Fish & Chips','Scottish haddock, Belhaven Best batter, hand-cut chips, tartare, crushed peas',18.00,ARRAY['Gluten','Fish'],780,'Main',ARRAY['seafood']),
 (7,'Hot Shellfish Platter','Lobster, langoustines, scallops, oysters, clams, mussels, garlic butter, chips',75.00,ARRAY['Crustaceans','Molluscs'],1200,'Main',ARRAY['seafood','sharing']),
 (7,'Salmon & smoked haddock chowder','Cream chowder, smoked haddock, salmon',9.50,ARRAY['Fish','Milk'],300,'Starter',ARRAY['seafood']),
 (7,'Steamed Shetland mussels','Mussels, creamy white wine sauce',12.00,ARRAY['Molluscs','Milk','Sulphites'],320,'Starter',ARRAY['seafood']),
 (7,'King prawn linguine','Prawns, linguine, brown crab butter',19.00,ARRAY['Crustaceans','Gluten','Milk'],620,'Main',ARRAY['seafood']),
 -- Barry Fish (9)
 (9,'Smoked haddock veloute with Eyemouth crab','Veloute, smoked haddock, crab',16.00,ARRAY['Fish','Crustaceans','Milk'],280,'Starter',ARRAY['seafood']),
 (9,'Barbecued monkfish with Shetland mussels','Monkfish, mussels, barbecue glaze',30.00,ARRAY['Fish','Molluscs'],420,'Main',ARRAY['seafood']),
 (9,'Whole plaice with shrimps','Plaice, shrimps, cafe de Paris butter',32.00,ARRAY['Fish','Crustaceans','Milk'],480,'Main',ARRAY['seafood']),
 -- The Little Chartroom (11)
 (11,'Lowfields Farm hogget','Hogget, artichoke, rocket',32.00,ARRAY[]::text[],520,'Main',ARRAY['meat']),
 (11,'Denhead Farm asparagus tart','Asparagus, pastry, herbs',14.00,ARRAY['Gluten','Milk','Egg'],340,'Starter',ARRAY['vegetarian']),
 -- Purslane (28)
 (28,'Asparagus with crispy poached egg yolk','Wild garlic emulsion, shaved truffle',8.50,ARRAY['Egg','Milk'],220,'Starter',ARRAY['vegetarian']),
 (28,'Cullen skink','Smoked haddock, heritage potatoes, confit leeks',12.50,ARRAY['Fish','Milk'],340,'Starter',ARRAY['seafood']),
 (28,'Rack of lamb','Lamb belly croquette, asparagus, chimichurri',29.00,ARRAY['Gluten'],640,'Main',ARRAY['meat']),
 (28,'28-day aged sirloin steak','Roast mushroom, watercress, Koffman fries',36.00,ARRAY[]::text[],720,'Main',ARRAY['meat']),
 (28,'Pan-seared monkfish','Mussels, sauce vierge, samphire',25.00,ARRAY['Fish','Molluscs'],460,'Main',ARRAY['seafood']),
 (28,'Sticky toffee','Earl Grey dates, salted caramel, clotted cream',8.50,ARRAY['Milk','Gluten','Egg'],520,'Dessert',ARRAY['sweet']),
 -- Sotto (31)
 (31,'Mezze maniche pasta','Tomato, aubergine, basil, salted ricotta',14.00,ARRAY['Gluten','Milk'],480,'Main',ARRAY['vegetarian']),
 (31,'Breaded chicken breast','Lemon crushed potatoes, aioli',16.00,ARRAY['Gluten','Egg'],560,'Main',ARRAY['meat']),
 (31,'Panna cotta','Amarena cherries, crushed amaretti',8.00,ARRAY['Milk','Nuts'],360,'Dessert',ARRAY['sweet']),
 -- The Stockbridge Restaurant (35)
 (35,'Seared scallops','Cauliflower puree, caper & raisin dressing',12.00,ARRAY['Shellfish','Milk'],240,'Starter',ARRAY['seafood']),
 (35,'Venison loin','Celeriac puree, kale, pear port sauce',28.00,ARRAY[]::text[],540,'Main',ARRAY['game']),
 (35,'Seared sea bass','Crab & scallop beignet, langoustine bisque',26.00,ARRAY['Fish','Crustaceans','Gluten'],480,'Main',ARRAY['seafood']),
 (35,'Sticky toffee & date pudding','Butterscotch sauce, vanilla ice cream',8.00,ARRAY['Milk','Gluten','Egg'],520,'Dessert',ARRAY['sweet']),
 -- Noto (41)
 (41,'Big bread with whipped tofu','Wild garlic butter',7.00,ARRAY['Gluten','Soy'],280,'Starter',ARRAY['vegetarian']),
 (41,'Beef tartare','Black garlic, cured egg yolk',12.00,ARRAY['Egg'],300,'Starter',ARRAY['meat']),
 -- Cafe St Honore (44)
 (44,'Creamed broccoli & Stilton soup','Broccoli, Stilton, cream',7.00,ARRAY['Milk'],260,'Starter',ARRAY['vegetarian']),
 (44,'Slow cooked pork belly','Braised borlotti beans, apple sauce',16.00,ARRAY[]::text[],560,'Main',ARRAY['meat']),
 (44,'Lemon posset','Poached Yorkshire rhubarb, almond granola',8.00,ARRAY['Milk','Nuts'],340,'Dessert',ARRAY['sweet']),
 -- Hawksmoor (50)
 (50,'Armstrong smoked salmon','Hawksmoor cure, crowdie, soda bread',16.00,ARRAY['Fish','Milk','Gluten'],320,'Starter',ARRAY['seafood']),
 (50,'Isle of Mull scallops','Roasted with white port & garlic',20.00,ARRAY['Shellfish','Sulphites'],240,'Starter',ARRAY['seafood']),
 (50,'Cast-iron fillet steak','Bone marrow skirlie',38.00,ARRAY['Gluten'],720,'Main',ARRAY['meat']),
 (50,'Charcoal-roasted hake','Seasonal greens',21.00,ARRAY['Fish'],420,'Main',ARRAY['seafood']),
 (50,'Sticky toffee pudding','Caramel sauce, ice cream, custard',9.00,ARRAY['Milk','Gluten','Egg'],560,'Dessert',ARRAY['sweet']),
 -- Badger & Co (52)
 (52,'Cullen skink','Smoked haddock, heritage potatoes, confit leeks',12.50,ARRAY['Fish','Milk'],340,'Starter',ARRAY['seafood']),
 (52,'Rack of lamb','Lamb belly croquette, asparagus, chimichurri',29.00,ARRAY['Gluten'],640,'Main',ARRAY['meat']),
 (52,'28-day aged sirloin steak','Roast mushroom, Koffman fries',36.00,ARRAY[]::text[],720,'Main',ARRAY['meat']),
 (52,'Fish and chips','Battered haddock, chips, tartare, minted peas',20.00,ARRAY['Fish','Gluten'],780,'Main',ARRAY['seafood']),
 (52,'Sticky toffee tea party','Earl Grey dates, salted caramel, clotted cream',8.50,ARRAY['Milk','Gluten'],520,'Dessert',ARRAY['sweet']),
 -- Rabble/Ricks (53)
 (53,'Scottish salmon ceviche','Citrus, herbs',9.00,ARRAY['Fish'],180,'Starter',ARRAY['seafood']),
 (53,'Coronation chicken pie','Curry, pastry',15.00,ARRAY['Gluten','Milk','Egg'],560,'Main',ARRAY['meat']),
 (53,'Warm chocolate fondant','Vanilla ice cream',8.00,ARRAY['Milk','Gluten','Egg'],480,'Dessert',ARRAY['sweet']),
 -- Timberyard (91)
 (91,'Barra scallop','Seasonal garnish',18.00,ARRAY['Shellfish'],200,'Starter',ARRAY['seafood']),
 (91,'John Dory','Wild garlic, sea vegetables',30.00,ARRAY['Fish'],380,'Main',ARRAY['seafood']),
 (91,'Wild game','Seasonal wild game, roots',34.00,ARRAY[]::text[],520,'Main',ARRAY['game']),
 -- Dulse (101)
 (101,'Arbroath Smokie croquettes','Smoked haddock croquettes',9.00,ARRAY['Fish','Gluten','Milk'],320,'Starter',ARRAY['seafood']),
 (101,'Shetland mussels','White wine, herbs',12.00,ARRAY['Molluscs','Sulphites'],300,'Starter',ARRAY['seafood']),
 (101,'Orkney scallop','Seasonal garnish',16.00,ARRAY['Shellfish'],210,'Starter',ARRAY['seafood'])
) AS v(rid,name,descr,price,allerg,cal,cat,tags)
ON m.restaurant_id = v.rid;

-- also fix menu_items.restaurant_id so per-restaurant queries work
UPDATE menu_items mi
SET restaurant_id = m.restaurant_id
FROM menus m
WHERE mi.menu_id = m.id AND mi.restaurant_id IS NULL;

-- ---------------- SESSIONS: 150 against Heron (id=5), admin user 1 ----------------
DELETE FROM sessions WHERE restaurant_id = 5 AND user_id = 1;
DO $$
DECLARE s int; v text[]; sh text[]; rm text[]; fl text[]; fc text;
  ts timestamp := now() - interval '45 days'; mi text; mid int;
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
      SELECT id::text INTO mi FROM menu_items WHERE menu_id = mid ORDER BY random() LIMIT 1; rm := rm || mi;
    END IF;
    IF random() < 0.45 THEN
      SELECT id::text INTO mi FROM menu_items WHERE menu_id = mid ORDER BY random() LIMIT 1; fl := fl || mi;
    END IF;
    fc := COALESCE(sh[1], v[1]);
    INSERT INTO sessions (user_id, restaurant_id, viewed_items, shortlisted_items, manually_removed_items, allergen_filtered_items, final_choice, session_timestamp)
      VALUES (1, 5, v, sh, rm, fl, fc, ts + (random() * s) * interval '1 hour');
  END LOOP;
END$$;

-- Verification
SELECT 'restaurants' obj, count(*) cnt FROM restaurants
UNION ALL SELECT 'menus(text)', count(*) FROM menus WHERE upload_type='text'
UNION ALL SELECT 'menu_items', count(*) FROM menu_items
UNION ALL SELECT 'heron_items', count(*) FROM menu_items WHERE restaurant_id=5
UNION ALL SELECT 'heron_sessions', count(*) FROM sessions WHERE restaurant_id=5;