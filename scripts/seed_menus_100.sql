-- ShortList: seed 100 real Edinburgh venues + menus + behavioural demo data
-- Idempotent: deletes prior generated rows by venue name, then reinserts.
-- Apply: sudo -u postgres psql -d shortlist -f /tmp/seed_menus_100.sql

BEGIN;

-- 1) Add lat/lng columns if missing
ALTER TABLE restaurants ADD COLUMN IF NOT EXISTS lat NUMERIC(9,6);
ALTER TABLE restaurants ADD COLUMN IF NOT EXISTS lng NUMERIC(9,6);

-- 2) Remove previously generated venues (children first) to keep idempotent
DELETE FROM sessions WHERE restaurant_id IN (SELECT id FROM restaurants WHERE name IN ('The Kitchin','Restaurant Martin Wishart','Heron','The Ship on the Shore','Fishers in Leith','The King''s Wark','Barry Fish','Ardfern','The Little Chartroom','Roseleaf Bar Cafe','Toast','Teuchters Landing','The Granary','Nobles Bar & Restaurant','Bodega','Dukes','Razzo Pizza Napoletana','Origano Cafe & Pizzeria','Vittoria on the Walk','Cafe Domenico','Alby''s','Sabzi','Cutting Chaii','Nami','The Scran & Scallie','Purslane Restaurant','Skua','Avery','Sotto','Moss','Eorna','Nok''s Kitchen','The Stockbridge Restaurant','Bells Diner','The Raeburn','Hector''s','Smith & Gertrude','Soderberg Stockbridge','Noto','Tipo','Little Capo','Cafe St Honore','The Bon Vivant','Dishoom Edinburgh','Urban Angel','The Mussel Inn','Baba','Hawksmoor Edinburgh','The Dome','Badger & Co','Rabble','The Queens Arms','Vinette','Lyla','The Witchery by the Castle','Cannonball Restaurant & Bar','Wedgwood the Restaurant','The Devil''s Advocate','Angels with Bagpipes','Makars Mash Bar','Copper Still','Luckenbooths','The World''s End','Tolbooth Tavern','The Parliament Arms','White Horse Oyster & Seafood Bar','Piggs Wine Bar','Cask & Vine','Howies Victoria Street','Oink','Cold Town House','The Last Drop','Mary''s Milk Bar','Petit Paris','Beehive Restaurant','Montpeliers','McLarens on the Corner','Fin & Grape','Three Birds','Cafe Grande','Salt Cafe','Honeycomb & Co','Mia Italian Kitchen','Saffron','Gurkha Cafe','Decanter','Papillo','Pomelo','Timberyard','Harajuku Kitchen','The Blackbird','Bennets Bar','Muna''s Ethiopian Cuisine','The Esplanade Bar & Restaurant','Shrimpwreck','Bross Bagels Portobello','Civerinos Portobello','Twelve Triangles Portobello','Dulse','Condita'));
DELETE FROM menu_items WHERE restaurant_id IN (SELECT id FROM restaurants WHERE name IN ('The Kitchin','Restaurant Martin Wishart','Heron','The Ship on the Shore','Fishers in Leith','The King''s Wark','Barry Fish','Ardfern','The Little Chartroom','Roseleaf Bar Cafe','Toast','Teuchters Landing','The Granary','Nobles Bar & Restaurant','Bodega','Dukes','Razzo Pizza Napoletana','Origano Cafe & Pizzeria','Vittoria on the Walk','Cafe Domenico','Alby''s','Sabzi','Cutting Chaii','Nami','The Scran & Scallie','Purslane Restaurant','Skua','Avery','Sotto','Moss','Eorna','Nok''s Kitchen','The Stockbridge Restaurant','Bells Diner','The Raeburn','Hector''s','Smith & Gertrude','Soderberg Stockbridge','Noto','Tipo','Little Capo','Cafe St Honore','The Bon Vivant','Dishoom Edinburgh','Urban Angel','The Mussel Inn','Baba','Hawksmoor Edinburgh','The Dome','Badger & Co','Rabble','The Queens Arms','Vinette','Lyla','The Witchery by the Castle','Cannonball Restaurant & Bar','Wedgwood the Restaurant','The Devil''s Advocate','Angels with Bagpipes','Makars Mash Bar','Copper Still','Luckenbooths','The World''s End','Tolbooth Tavern','The Parliament Arms','White Horse Oyster & Seafood Bar','Piggs Wine Bar','Cask & Vine','Howies Victoria Street','Oink','Cold Town House','The Last Drop','Mary''s Milk Bar','Petit Paris','Beehive Restaurant','Montpeliers','McLarens on the Corner','Fin & Grape','Three Birds','Cafe Grande','Salt Cafe','Honeycomb & Co','Mia Italian Kitchen','Saffron','Gurkha Cafe','Decanter','Papillo','Pomelo','Timberyard','Harajuku Kitchen','The Blackbird','Bennets Bar','Muna''s Ethiopian Cuisine','The Esplanade Bar & Restaurant','Shrimpwreck','Bross Bagels Portobello','Civerinos Portobello','Twelve Triangles Portobello','Dulse','Condita'));
DELETE FROM menus WHERE restaurant_id IN (SELECT id FROM restaurants WHERE name IN ('The Kitchin','Restaurant Martin Wishart','Heron','The Ship on the Shore','Fishers in Leith','The King''s Wark','Barry Fish','Ardfern','The Little Chartroom','Roseleaf Bar Cafe','Toast','Teuchters Landing','The Granary','Nobles Bar & Restaurant','Bodega','Dukes','Razzo Pizza Napoletana','Origano Cafe & Pizzeria','Vittoria on the Walk','Cafe Domenico','Alby''s','Sabzi','Cutting Chaii','Nami','The Scran & Scallie','Purslane Restaurant','Skua','Avery','Sotto','Moss','Eorna','Nok''s Kitchen','The Stockbridge Restaurant','Bells Diner','The Raeburn','Hector''s','Smith & Gertrude','Soderberg Stockbridge','Noto','Tipo','Little Capo','Cafe St Honore','The Bon Vivant','Dishoom Edinburgh','Urban Angel','The Mussel Inn','Baba','Hawksmoor Edinburgh','The Dome','Badger & Co','Rabble','The Queens Arms','Vinette','Lyla','The Witchery by the Castle','Cannonball Restaurant & Bar','Wedgwood the Restaurant','The Devil''s Advocate','Angels with Bagpipes','Makars Mash Bar','Copper Still','Luckenbooths','The World''s End','Tolbooth Tavern','The Parliament Arms','White Horse Oyster & Seafood Bar','Piggs Wine Bar','Cask & Vine','Howies Victoria Street','Oink','Cold Town House','The Last Drop','Mary''s Milk Bar','Petit Paris','Beehive Restaurant','Montpeliers','McLarens on the Corner','Fin & Grape','Three Birds','Cafe Grande','Salt Cafe','Honeycomb & Co','Mia Italian Kitchen','Saffron','Gurkha Cafe','Decanter','Papillo','Pomelo','Timberyard','Harajuku Kitchen','The Blackbird','Bennets Bar','Muna''s Ethiopian Cuisine','The Esplanade Bar & Restaurant','Shrimpwreck','Bross Bagels Portobello','Civerinos Portobello','Twelve Triangles Portobello','Dulse','Condita'));
DELETE FROM restaurants WHERE name IN ('The Kitchin','Restaurant Martin Wishart','Heron','The Ship on the Shore','Fishers in Leith','The King''s Wark','Barry Fish','Ardfern','The Little Chartroom','Roseleaf Bar Cafe','Toast','Teuchters Landing','The Granary','Nobles Bar & Restaurant','Bodega','Dukes','Razzo Pizza Napoletana','Origano Cafe & Pizzeria','Vittoria on the Walk','Cafe Domenico','Alby''s','Sabzi','Cutting Chaii','Nami','The Scran & Scallie','Purslane Restaurant','Skua','Avery','Sotto','Moss','Eorna','Nok''s Kitchen','The Stockbridge Restaurant','Bells Diner','The Raeburn','Hector''s','Smith & Gertrude','Soderberg Stockbridge','Noto','Tipo','Little Capo','Cafe St Honore','The Bon Vivant','Dishoom Edinburgh','Urban Angel','The Mussel Inn','Baba','Hawksmoor Edinburgh','The Dome','Badger & Co','Rabble','The Queens Arms','Vinette','Lyla','The Witchery by the Castle','Cannonball Restaurant & Bar','Wedgwood the Restaurant','The Devil''s Advocate','Angels with Bagpipes','Makars Mash Bar','Copper Still','Luckenbooths','The World''s End','Tolbooth Tavern','The Parliament Arms','White Horse Oyster & Seafood Bar','Piggs Wine Bar','Cask & Vine','Howies Victoria Street','Oink','Cold Town House','The Last Drop','Mary''s Milk Bar','Petit Paris','Beehive Restaurant','Montpeliers','McLarens on the Corner','Fin & Grape','Three Birds','Cafe Grande','Salt Cafe','Honeycomb & Co','Mia Italian Kitchen','Saffron','Gurkha Cafe','Decanter','Papillo','Pomelo','Timberyard','Harajuku Kitchen','The Blackbird','Bennets Bar','Muna''s Ethiopian Cuisine','The Esplanade Bar & Restaurant','Shrimpwreck','Bross Bagels Portobello','Civerinos Portobello','Twelve Triangles Portobello','Dulse','Condita');
-- Clear old generated sessions + items for The Menu Lab (admin venue) to regen cleanly
DELETE FROM sessions WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab');
DELETE FROM menu_items WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab');
DELETE FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab');
DELETE FROM restaurants WHERE name = 'The Menu Lab';

-- 3) Insert The Menu Lab (admin-owned) fresh: location + coords + owner admin
INSERT INTO restaurants (name, location, owner_id, lat, lng) VALUES
('The Menu Lab', 'Leith, Edinburgh', (SELECT id FROM users WHERE email='admin@shortlist.test'), 55.969800, -3.170600);

-- 3b) Ensure synthetic restaurant owners exist
INSERT INTO users (name, email, password_hash, role) VALUES
('Elena MacLeod', 'elena@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'restaurant_owner'),
('Robbie Fraser', 'robbie@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'restaurant_owner')
ON CONFLICT (email) DO NOTHING;

-- 4) Insert 100 venues with approximate coordinates
INSERT INTO restaurants (name, location, owner_id, lat, lng) VALUES
('The Kitchin', '78 Commercial Quay, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='admin@shortlist.test'), 55.971115, -3.1757),
('Restaurant Martin Wishart', '54 The Shore, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='admin@shortlist.test'), 55.9682, -3.173321),
('Heron', '87-91a Henderson Street, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='admin@shortlist.test'), 55.971892, -3.16788),
('The Ship on the Shore', '24-26 The Shore, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='admin@shortlist.test'), 55.973137, -3.174957),
('Fishers in Leith', '1 The Shore, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.969375, -3.175642),
('The King''s Wark', '36 The Shore, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.967749, -3.169936),
('Barry Fish', '62 The Shore, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.966212, -3.173614),
('Ardfern', '10-12 Bonnington Road, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.971199, -3.169461),
('The Little Chartroom', '14 Bonnington Road, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.967764, -3.168929),
('Roseleaf Bar Cafe', '23-24 Sandport Place, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.972475, -3.175922),
('Toast', '65 The Shore, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.972447, -3.167622),
('Teuchters Landing', '1c Dock Place, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.968722, -3.174134),
('The Granary', '32 The Shore, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.973658, -3.171961),
('Nobles Bar & Restaurant', '44a Constitution Street, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.966742, -3.174839),
('Bodega', '14 Bernard Street, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.97278, -3.168755),
('Dukes', '15 Duke Street, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.972457, -3.167243),
('Razzo Pizza Napoletana', '59 Great Junction Street, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.97029, -3.164323),
('Origano Cafe & Pizzeria', '236 Leith Walk, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.969028, -3.169376),
('Vittoria on the Walk', '113 Brunswick Street, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.972635, -3.168578),
('Cafe Domenico', '30 Sandport Street, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.972894, -3.169072),
('Alby''s', '8 Portland Terrace, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.971637, -3.17545),
('Sabzi', '162 Ferry Road, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.967823, -3.172527),
('Cutting Chaii', '100 Leith Walk, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.966638, -3.173207),
('Nami', '63 The Shore, Leith, Edinburgh EH6', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.966808, -3.172664),
('The Scran & Scallie', '1 Comely Bank Road, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.959085, -3.210122),
('Purslane Restaurant', '33a St Stephen Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.956961, -3.211986),
('Skua', '49 St Stephen Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.956136, -3.20326),
('Avery', '54 St Stephen Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.959184, -3.20719),
('Sotto', '28-32 Deanhaugh Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.955369, -3.20575),
('Moss', '6-8 St Stephen Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.955307, -3.209947),
('Eorna', '68 Hamilton Place, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.961916, -3.20682),
('Nok''s Kitchen', '8 Gloucester Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.958456, -3.206285),
('The Stockbridge Restaurant', '54 St Stephen Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.960743, -3.205188),
('Bells Diner', '7 St Stephen Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.955832, -3.214115),
('The Raeburn', '112 Raeburn Place, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.956524, -3.211287),
('Hector''s', '47-49 Deanhaugh Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.955688, -3.203185),
('Smith & Gertrude', '22 St Stephen Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.961011, -3.210724),
('Soderberg Stockbridge', '3 Deanhaugh Street, Stockbridge, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.959244, -3.209752),
('Noto', '47a Thistle Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.958316, -3.199494),
('Tipo', '110 Hanover Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.953119, -3.20204),
('Little Capo', '18 Howe Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.955491, -3.201847),
('Cafe St Honore', '34 North West Thistle Street Lane, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.955677, -3.194226),
('The Bon Vivant', '55 Thistle Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.954195, -3.202368),
('Dishoom Edinburgh', '3a St Andrew Square, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.95898, -3.198886),
('Urban Angel', '121 Hanover Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.951727, -3.204435),
('The Mussel Inn', '61-65 Rose Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.951877, -3.197471),
('Baba', '130 George Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.957337, -3.199934),
('Hawksmoor Edinburgh', '23 West Register Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.951508, -3.200421),
('The Dome', '14 George Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.958969, -3.198651),
('Badger & Co', '32 Castle Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.958769, -3.194671),
('Rabble', '55a Frederick Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.951092, -3.196351),
('The Queens Arms', '49 Frederick Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.956454, -3.198556),
('Vinette', '36 Broughton Street, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.953135, -3.197308),
('Lyla', '3 Royal Terrace, New Town, Edinburgh EH2', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.951892, -3.199783),
('The Witchery by the Castle', '352 Castlehill, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.94913, -3.182554),
('Cannonball Restaurant & Bar', '356 Castlehill, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.952507, -3.190839),
('Wedgwood the Restaurant', '267 Canongate, Canongate, Edinburgh EH8', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.951005, -3.183856),
('The Devil''s Advocate', '9 Advocates Close, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.952801, -3.183554),
('Angels with Bagpipes', '343 High Street, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.947888, -3.186333),
('Makars Mash Bar', '9-12 Bank Street, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.950372, -3.192166),
('Copper Still', '128 High Street, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.9516, -3.187527),
('Luckenbooths', '329 High Street, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.951729, -3.187636),
('The World''s End', '2-8 High Street, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.945505, -3.19011),
('Tolbooth Tavern', '167 Canongate, Canongate, Edinburgh EH8', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.947156, -3.174851),
('The Parliament Arms', '67 Canongate, Canongate, Edinburgh EH8', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.95403, -3.17602),
('White Horse Oyster & Seafood Bar', '266 Canongate, Canongate, Edinburgh EH8', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.94946, -3.185305),
('Piggs Wine Bar', '276 Canongate, Canongate, Edinburgh EH8', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.954024, -3.174637),
('Cask & Vine', '244 Canongate, Canongate, Edinburgh EH8', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.947685, -3.180168),
('Howies Victoria Street', '10-14 Victoria Street, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.946054, -3.184873),
('Oink', '34 Victoria Street, Old Town, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.951627, -3.192459),
('Cold Town House', '4 Grassmarket, Grassmarket, Edinburgh EH1', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.947302, -3.195402),
('The Last Drop', '74-78 Grassmarket, Grassmarket, Edinburgh EH1', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.94562, -3.191531),
('Mary''s Milk Bar', '19 Grassmarket, Grassmarket, Edinburgh EH1', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.946885, -3.199458),
('Petit Paris', '38 Grassmarket, Grassmarket, Edinburgh EH1', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.947814, -3.193241),
('Beehive Restaurant', '18-20 Grassmarket, Grassmarket, Edinburgh EH1', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.945109, -3.198259),
('Montpeliers', '159-161 Bruntsfield Place, Bruntsfield, Edinburgh EH10', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.939461, -3.205201),
('McLarens on the Corner', '8 Morningside Road, Morningside, Edinburgh EH10', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.927505, -3.208789),
('Fin & Grape', '19 Colinton Road, Bruntsfield, Edinburgh EH10', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.932468, -3.210304),
('Three Birds', '3-5 Viewforth, Bruntsfield, Edinburgh EH10', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.934205, -3.20594),
('Cafe Grande', '182-184 Bruntsfield Place, Bruntsfield, Edinburgh EH10', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.933341, -3.210357),
('Salt Cafe', '54 Morningside Road, Morningside, Edinburgh EH10', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.924568, -3.207427),
('Honeycomb & Co', '1 Merchiston Place, Bruntsfield, Edinburgh EH10', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.933332, -3.202135),
('Mia Italian Kitchen', '394 Morningside Road, Morningside, Edinburgh EH10', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.930877, -3.21415),
('Saffron', '4-6 Barclay Terrace, Morningside, Edinburgh EH10', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.925904, -3.206972),
('Gurkha Cafe', '17 Bruntsfield Place, Bruntsfield, Edinburgh EH10', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.933214, -3.211412),
('Decanter', '183 Bruntsfield Place, Bruntsfield, Edinburgh EH10', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.938984, -3.206147),
('Papillo', '158 Bruntsfield Place, Bruntsfield, Edinburgh EH10', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.935281, -3.203585),
('Pomelo', '1a Spottiswoode Road, Marchmont, Edinburgh EH9', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.93846, -3.196715),
('Timberyard', '10 Lady Lawson Street, Tollcross, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.940775, -3.205827),
('Harajuku Kitchen', '10 Gillespie Place, Tollcross, Edinburgh EH3', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.943389, -3.205396),
('The Blackbird', '37-39 Leven Street, Tollcross, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.945833, -3.20292),
('Bennets Bar', '8 Leven Street, Tollcross, Edinburgh EH3', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.947873, -3.209819),
('Muna''s Ethiopian Cuisine', '4 Lochrin Buildings, Tollcross, Edinburgh EH3', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.943221, -3.206928),
('The Esplanade Bar & Restaurant', '1-2 Esplanade Terrace, Portobello, Edinburgh EH15', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.955893, -3.117016),
('Shrimpwreck', '287 Portobello High Street, Portobello, Edinburgh EH15', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.950522, -3.114617),
('Bross Bagels Portobello', '186 Portobello High Street, Portobello, Edinburgh EH15', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.952375, -3.116657),
('Civerinos Portobello', '185 Portobello High Street, Portobello, Edinburgh EH15', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.950998, -3.108921),
('Twelve Triangles Portobello', '121 Portobello High Street, Portobello, Edinburgh EH15', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.952545, -3.109664),
('Dulse', '17 Queensferry Street, West End, Edinburgh EH3', (SELECT id FROM users WHERE email='robbie@shortlist.test'), 55.949403, -3.217393),
('Condita', '15 Salisbury Place, Newington, Edinburgh EH9', (SELECT id FROM users WHERE email='elena@shortlist.test'), 55.941994, -3.175968);

-- 5) One menu per venue (upload_type 'text', human-readable raw_menu_text)
INSERT INTO menus (restaurant_id, upload_type, raw_menu_text) VALUES
((SELECT id FROM restaurants WHERE name='The Kitchin'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart'), 'text', 'STARTERS
French Onion Soup - Caramelised onion, gruyere crouton. £7.50
Chicken Liver Parfait - Smooth parfait, toasted brioche, chutney. £8.50

MAINS
Steak Frites - Bavette steak, peppercorn sauce, fries. £19.50
Coq au Vin - Braised chicken, red wine, bacon, mushrooms. £17.50
Cassoulet - Slow-cooked beans, duck, sausage. £18.00
Bouillabaisse - Provencal fish stew, rouille, croutons. £21.00

DESSERTS
Creme Brulee - Vanilla custard, caramelised sugar. £6.50
Tarte Tatin - Caramelised apple tart, creme fraiche. £7.00'),
((SELECT id FROM restaurants WHERE name='Heron'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='The Ship on the Shore'), 'text', 'STARTERS
Scottish Oysters - Half dozen Loch Creran oysters, shallot vinegar. £14.00
Crab Croquettes - Dressed crab, lemon aioli, pickled fennel. £9.50

MAINS
Beer-Battered Haddock - East coast haddock, triple-cooked chips, tartare. £16.50
Whole Grilled Lemon Sole - Lemon sole, brown butter, capers, samphire. £24.00
Seafood Linguine - Prawns, mussels, squid, chilli, white wine. £18.50
Roast Cod Fillet - Cod, crushed peas, tartare, crispy potatoes. £19.00

DESSERTS
Lemon Posset - Set cream, shortbread, raspberry compote. £6.95
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50'),
((SELECT id FROM restaurants WHERE name='Fishers in Leith'), 'text', 'STARTERS
Scottish Oysters - Half dozen Loch Creran oysters, shallot vinegar. £14.00
Crab Croquettes - Dressed crab, lemon aioli, pickled fennel. £9.50

MAINS
Beer-Battered Haddock - East coast haddock, triple-cooked chips, tartare. £16.50
Whole Grilled Lemon Sole - Lemon sole, brown butter, capers, samphire. £24.00
Seafood Linguine - Prawns, mussels, squid, chilli, white wine. £18.50
Roast Cod Fillet - Cod, crushed peas, tartare, crispy potatoes. £19.00

DESSERTS
Lemon Posset - Set cream, shortbread, raspberry compote. £6.95
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50'),
((SELECT id FROM restaurants WHERE name='The King''s Wark'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Barry Fish'), 'text', 'STARTERS
Scottish Oysters - Half dozen Loch Creran oysters, shallot vinegar. £14.00
Crab Croquettes - Dressed crab, lemon aioli, pickled fennel. £9.50

MAINS
Beer-Battered Haddock - East coast haddock, triple-cooked chips, tartare. £16.50
Whole Grilled Lemon Sole - Lemon sole, brown butter, capers, samphire. £24.00
Seafood Linguine - Prawns, mussels, squid, chilli, white wine. £18.50
Roast Cod Fillet - Cod, crushed peas, tartare, crispy potatoes. £19.00

DESSERTS
Lemon Posset - Set cream, shortbread, raspberry compote. £6.95
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50'),
((SELECT id FROM restaurants WHERE name='Ardfern'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='The Little Chartroom'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='Toast'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='Teuchters Landing'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='The Granary'), 'text', 'STARTERS
Chicken Wings - Six wings, hot sauce, blue cheese dip. £7.50
Mac & Cheese Bites - Crispy mac and cheese, ranch dip. £6.50

MAINS
Classic Cheeseburger - Beef patty, cheddar, pickles, house sauce. £12.50
Bacon Double - Two patties, bacon, cheese, onion rings. £15.50
Buttermilk Chicken Burger - Fried chicken, slaw, sriracha mayo. £12.95
Vegan Burger - Plant patty, vegan cheese, pickles. £11.95

DESSERTS
Salted Caramel Shake - Thick milkshake. £5.50
Brownie Sundae - Brownie, ice cream, sauce. £6.00'),
((SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Bodega'), 'text', 'STARTERS
Guacamole & Chips - Fresh guacamole, tortilla chips. £6.50
Chicken Quesadilla - Cheese, chicken, salsa, sour cream. £7.50

MAINS
Beef Tacos - Three tacos, slow-cooked beef, salsa, lime. £10.50
Chicken Burrito - Rice, beans, chicken, cheese, salsa. £11.00
Veggie Tacos - Roast veg, black beans, avocado. £9.50
Pork Carnitas - Slow-cooked pork, pickled onion, tacos. £10.95

DESSERTS
Churros - Cinnamon sugar, chocolate dip. £5.50
Tres Leches Cake - Three-milk sponge. £5.50'),
((SELECT id FROM restaurants WHERE name='Dukes'), 'text', 'STARTERS
Chicken Wings - Six wings, hot sauce, blue cheese dip. £7.50
Mac & Cheese Bites - Crispy mac and cheese, ranch dip. £6.50

MAINS
Classic Cheeseburger - Beef patty, cheddar, pickles, house sauce. £12.50
Bacon Double - Two patties, bacon, cheese, onion rings. £15.50
Buttermilk Chicken Burger - Fried chicken, slaw, sriracha mayo. £12.95
Vegan Burger - Plant patty, vegan cheese, pickles. £11.95

DESSERTS
Salted Caramel Shake - Thick milkshake. £5.50
Brownie Sundae - Brownie, ice cream, sauce. £6.00'),
((SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana'), 'text', 'STARTERS
Garlic Focaccia - Rosemary, sea salt, olive oil. £5.50
Tomato Bruschetta - Sourdough, cherry tomato, basil. £6.50

MAINS
Margherita - San Marzano, mozzarella, basil. £10.50
Diavola - Spicy salami, mozzarella, chilli honey. £13.00
Quattro Formaggi - Four cheeses, walnut, honey. £13.50
Vegetariana - Aubergine, courgette, peppers, olives. £12.50

DESSERTS
Nutella Pizza - Wood-fired base, Nutella, hazelnut. £7.50
Tiramisu - Mascarpone, coffee, cocoa. £6.50'),
((SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria'), 'text', 'STARTERS
Garlic Focaccia - Rosemary, sea salt, olive oil. £5.50
Tomato Bruschetta - Sourdough, cherry tomato, basil. £6.50

MAINS
Margherita - San Marzano, mozzarella, basil. £10.50
Diavola - Spicy salami, mozzarella, chilli honey. £13.00
Quattro Formaggi - Four cheeses, walnut, honey. £13.50
Vegetariana - Aubergine, courgette, peppers, olives. £12.50

DESSERTS
Nutella Pizza - Wood-fired base, Nutella, hazelnut. £7.50
Tiramisu - Mascarpone, coffee, cocoa. £6.50'),
((SELECT id FROM restaurants WHERE name='Vittoria on the Walk'), 'text', 'STARTERS
Bruschetta - Toasted sourdough, tomato, basil, garlic, olive oil. £6.50
Arancini - Saffron risotto balls, mozzarella, tomato dip. £7.50

MAINS
Margherita Pizza - San Marzano tomato, fior di latte, basil. £11.00
Ox Cheek Pappardelle - Slow-braised ox cheek, pappardelle, parmesan. £17.50
Wild Mushroom Risotto - Arborio, porcini, parmesan, truffle. £15.50
Sea Bass - Pan-fried bass, crushed potato, salsa verde. £19.50

DESSERTS
Tiramisu - Coffee-soaked sponge, mascarpone, cocoa. £7.00
Panna Cotta - Vanilla set cream, berry compote. £6.50'),
((SELECT id FROM restaurants WHERE name='Cafe Domenico'), 'text', 'STARTERS
Bruschetta - Toasted sourdough, tomato, basil, garlic, olive oil. £6.50
Arancini - Saffron risotto balls, mozzarella, tomato dip. £7.50

MAINS
Margherita Pizza - San Marzano tomato, fior di latte, basil. £11.00
Ox Cheek Pappardelle - Slow-braised ox cheek, pappardelle, parmesan. £17.50
Wild Mushroom Risotto - Arborio, porcini, parmesan, truffle. £15.50
Sea Bass - Pan-fried bass, crushed potato, salsa verde. £19.50

DESSERTS
Tiramisu - Coffee-soaked sponge, mascarpone, cocoa. £7.00
Panna Cotta - Vanilla set cream, berry compote. £6.50'),
((SELECT id FROM restaurants WHERE name='Alby''s'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='Sabzi'), 'text', 'STARTERS
Vegetable Samosa - Spiced potato and pea, tamarind chutney. £5.50
Chicken Pakora - Crispy spiced chicken, mint dip. £6.50

MAINS
Butter Chicken - Tandoori chicken, tomato and cream sauce. £13.50
Lamb Rogan Josh - Slow-cooked lamb, aromatic spices. £14.50
Chana Masala - Chickpeas, tomato, ginger, spices. £10.50
Chicken Tikka Masala - Grilled chicken, creamy spiced sauce. £13.00

DESSERTS
Gulab Jamun - Warm milk dumplings, rose syrup. £4.95
Kulfi - Cardamom ice cream, pistachio. £4.50'),
((SELECT id FROM restaurants WHERE name='Cutting Chaii'), 'text', 'STARTERS
Vegetable Samosa - Spiced potato and pea, tamarind chutney. £5.50
Chicken Pakora - Crispy spiced chicken, mint dip. £6.50

MAINS
Butter Chicken - Tandoori chicken, tomato and cream sauce. £13.50
Lamb Rogan Josh - Slow-cooked lamb, aromatic spices. £14.50
Chana Masala - Chickpeas, tomato, ginger, spices. £10.50
Chicken Tikka Masala - Grilled chicken, creamy spiced sauce. £13.00

DESSERTS
Gulab Jamun - Warm milk dumplings, rose syrup. £4.95
Kulfi - Cardamom ice cream, pistachio. £4.50'),
((SELECT id FROM restaurants WHERE name='Nami'), 'text', 'STARTERS
Gyoza - Pan-fried pork dumplings, soy dip. £6.50
Salt & Pepper Squid - Crispy squid, chilli, garlic. £7.50

MAINS
Pad Thai - Rice noodles, prawns, tamarind, peanuts. £12.50
Chicken Katsu Curry - Panko chicken, rice, katsu sauce. £13.50
Ramen - Rich broth, noodles, pork belly, egg. £14.00
Green Curry - Thai green curry, chicken, jasmine rice. £13.00

DESSERTS
Mochi Ice Cream - Assorted flavours. £5.50
Mango Sticky Rice - Coconut sticky rice, mango. £6.00'),
((SELECT id FROM restaurants WHERE name='The Scran & Scallie'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Purslane Restaurant'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Skua'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Avery'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Sotto'), 'text', 'STARTERS
Bruschetta - Toasted sourdough, tomato, basil, garlic, olive oil. £6.50
Arancini - Saffron risotto balls, mozzarella, tomato dip. £7.50

MAINS
Margherita Pizza - San Marzano tomato, fior di latte, basil. £11.00
Ox Cheek Pappardelle - Slow-braised ox cheek, pappardelle, parmesan. £17.50
Wild Mushroom Risotto - Arborio, porcini, parmesan, truffle. £15.50
Sea Bass - Pan-fried bass, crushed potato, salsa verde. £19.50

DESSERTS
Tiramisu - Coffee-soaked sponge, mascarpone, cocoa. £7.00
Panna Cotta - Vanilla set cream, berry compote. £6.50'),
((SELECT id FROM restaurants WHERE name='Moss'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Eorna'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Nok''s Kitchen'), 'text', 'STARTERS
Gyoza - Pan-fried pork dumplings, soy dip. £6.50
Salt & Pepper Squid - Crispy squid, chilli, garlic. £7.50

MAINS
Pad Thai - Rice noodles, prawns, tamarind, peanuts. £12.50
Chicken Katsu Curry - Panko chicken, rice, katsu sauce. £13.50
Ramen - Rich broth, noodles, pork belly, egg. £14.00
Green Curry - Thai green curry, chicken, jasmine rice. £13.00

DESSERTS
Mochi Ice Cream - Assorted flavours. £5.50
Mango Sticky Rice - Coconut sticky rice, mango. £6.00'),
((SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Bells Diner'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='The Raeburn'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Hector''s'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Smith & Gertrude'), 'text', 'STARTERS
Cheese & Charcuterie Board - Selection of cheeses, cured meats, pickles. £14.00
Padron Peppers - Blistered peppers, sea salt. £5.50

MAINS
Burrata & Tomato - Creamy burrata, heritage tomato, basil. £10.50
Patatas Bravas - Crispy potatoes, spicy sauce, aioli. £6.50
Croquetas - Ham croquettes, aioli. £7.50
Anchovy Toast - Sourdough, anchovies, butter, parsley. £7.50

DESSERTS
Basque Cheesecake - Burnt basque cheesecake. £6.50
Chocolate Pot - Dark chocolate mousse, sea salt. £6.00'),
((SELECT id FROM restaurants WHERE name='Soderberg Stockbridge'), 'text', 'STARTERS
Sourdough Toast - Toasted sourdough, butter, jam. £4.50
Cardamom Bun - Swedish-style cardamom bun. £3.50

MAINS
Avocado Toast - Sourdough, smashed avocado, chilli, egg. £8.50
Breakfast Roll - Scottish roll, bacon, egg, brown sauce. £6.50
Soup & Sourdough - Daily soup with buttered sourdough. £7.50
Smoked Salmon Bagel - Cream cheese, capers, dill. £8.00

DESSERTS
Cinnamon Roll - Iced cinnamon roll. £3.80
Lemon Tart - Shortcrust, lemon curd. £4.20'),
((SELECT id FROM restaurants WHERE name='Noto'), 'text', 'STARTERS
Gyoza - Pan-fried pork dumplings, soy dip. £6.50
Salt & Pepper Squid - Crispy squid, chilli, garlic. £7.50

MAINS
Pad Thai - Rice noodles, prawns, tamarind, peanuts. £12.50
Chicken Katsu Curry - Panko chicken, rice, katsu sauce. £13.50
Ramen - Rich broth, noodles, pork belly, egg. £14.00
Green Curry - Thai green curry, chicken, jasmine rice. £13.00

DESSERTS
Mochi Ice Cream - Assorted flavours. £5.50
Mango Sticky Rice - Coconut sticky rice, mango. £6.00'),
((SELECT id FROM restaurants WHERE name='Tipo'), 'text', 'STARTERS
Bruschetta - Toasted sourdough, tomato, basil, garlic, olive oil. £6.50
Arancini - Saffron risotto balls, mozzarella, tomato dip. £7.50

MAINS
Margherita Pizza - San Marzano tomato, fior di latte, basil. £11.00
Ox Cheek Pappardelle - Slow-braised ox cheek, pappardelle, parmesan. £17.50
Wild Mushroom Risotto - Arborio, porcini, parmesan, truffle. £15.50
Sea Bass - Pan-fried bass, crushed potato, salsa verde. £19.50

DESSERTS
Tiramisu - Coffee-soaked sponge, mascarpone, cocoa. £7.00
Panna Cotta - Vanilla set cream, berry compote. £6.50'),
((SELECT id FROM restaurants WHERE name='Little Capo'), 'text', 'STARTERS
Bruschetta - Toasted sourdough, tomato, basil, garlic, olive oil. £6.50
Arancini - Saffron risotto balls, mozzarella, tomato dip. £7.50

MAINS
Margherita Pizza - San Marzano tomato, fior di latte, basil. £11.00
Ox Cheek Pappardelle - Slow-braised ox cheek, pappardelle, parmesan. £17.50
Wild Mushroom Risotto - Arborio, porcini, parmesan, truffle. £15.50
Sea Bass - Pan-fried bass, crushed potato, salsa verde. £19.50

DESSERTS
Tiramisu - Coffee-soaked sponge, mascarpone, cocoa. £7.00
Panna Cotta - Vanilla set cream, berry compote. £6.50'),
((SELECT id FROM restaurants WHERE name='Cafe St Honore'), 'text', 'STARTERS
French Onion Soup - Caramelised onion, gruyere crouton. £7.50
Chicken Liver Parfait - Smooth parfait, toasted brioche, chutney. £8.50

MAINS
Steak Frites - Bavette steak, peppercorn sauce, fries. £19.50
Coq au Vin - Braised chicken, red wine, bacon, mushrooms. £17.50
Cassoulet - Slow-cooked beans, duck, sausage. £18.00
Bouillabaisse - Provencal fish stew, rouille, croutons. £21.00

DESSERTS
Creme Brulee - Vanilla custard, caramelised sugar. £6.50
Tarte Tatin - Caramelised apple tart, creme fraiche. £7.00'),
((SELECT id FROM restaurants WHERE name='The Bon Vivant'), 'text', 'STARTERS
Cheese & Charcuterie Board - Selection of cheeses, cured meats, pickles. £14.00
Padron Peppers - Blistered peppers, sea salt. £5.50

MAINS
Burrata & Tomato - Creamy burrata, heritage tomato, basil. £10.50
Patatas Bravas - Crispy potatoes, spicy sauce, aioli. £6.50
Croquetas - Ham croquettes, aioli. £7.50
Anchovy Toast - Sourdough, anchovies, butter, parsley. £7.50

DESSERTS
Basque Cheesecake - Burnt basque cheesecake. £6.50
Chocolate Pot - Dark chocolate mousse, sea salt. £6.00'),
((SELECT id FROM restaurants WHERE name='Dishoom Edinburgh'), 'text', 'STARTERS
Vegetable Samosa - Spiced potato and pea, tamarind chutney. £5.50
Chicken Pakora - Crispy spiced chicken, mint dip. £6.50

MAINS
Butter Chicken - Tandoori chicken, tomato and cream sauce. £13.50
Lamb Rogan Josh - Slow-cooked lamb, aromatic spices. £14.50
Chana Masala - Chickpeas, tomato, ginger, spices. £10.50
Chicken Tikka Masala - Grilled chicken, creamy spiced sauce. £13.00

DESSERTS
Gulab Jamun - Warm milk dumplings, rose syrup. £4.95
Kulfi - Cardamom ice cream, pistachio. £4.50'),
((SELECT id FROM restaurants WHERE name='Urban Angel'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='The Mussel Inn'), 'text', 'STARTERS
Scottish Oysters - Half dozen Loch Creran oysters, shallot vinegar. £14.00
Crab Croquettes - Dressed crab, lemon aioli, pickled fennel. £9.50

MAINS
Beer-Battered Haddock - East coast haddock, triple-cooked chips, tartare. £16.50
Whole Grilled Lemon Sole - Lemon sole, brown butter, capers, samphire. £24.00
Seafood Linguine - Prawns, mussels, squid, chilli, white wine. £18.50
Roast Cod Fillet - Cod, crushed peas, tartare, crispy potatoes. £19.00

DESSERTS
Lemon Posset - Set cream, shortbread, raspberry compote. £6.95
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50'),
((SELECT id FROM restaurants WHERE name='Baba'), 'text', 'STARTERS
Cheese & Charcuterie Board - Selection of cheeses, cured meats, pickles. £14.00
Padron Peppers - Blistered peppers, sea salt. £5.50

MAINS
Burrata & Tomato - Creamy burrata, heritage tomato, basil. £10.50
Patatas Bravas - Crispy potatoes, spicy sauce, aioli. £6.50
Croquetas - Ham croquettes, aioli. £7.50
Anchovy Toast - Sourdough, anchovies, butter, parsley. £7.50

DESSERTS
Basque Cheesecake - Burnt basque cheesecake. £6.50
Chocolate Pot - Dark chocolate mousse, sea salt. £6.00'),
((SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh'), 'text', 'STARTERS
Prawn Cocktail - Prawns, marie rose, avocado. £8.50
Bone Marrow & Parsley - Roasted marrow, sourdough toast. £7.50

MAINS
8oz Sirloin Steak - Dry-aged sirloin, chips, peppercorn sauce. £26.00
10oz Ribeye Steak - Marbled ribeye, grilled tomato, chips. £29.00
Beef Burger - Dry-aged patty, cheddar, brioche, chips. £15.50
Roast Chicken - Half roast chicken, gravy, chips. £17.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee, ice cream. £7.00
Cheesecake - Baked vanilla cheesecake, berries. £7.00'),
((SELECT id FROM restaurants WHERE name='The Dome'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Badger & Co'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Rabble'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='The Queens Arms'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Vinette'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Lyla'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='The Witchery by the Castle'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='The Devil''s Advocate'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Angels with Bagpipes'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Makars Mash Bar'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Copper Still'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Luckenbooths'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='The World''s End'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Tolbooth Tavern'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='The Parliament Arms'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar'), 'text', 'STARTERS
Scottish Oysters - Half dozen Loch Creran oysters, shallot vinegar. £14.00
Crab Croquettes - Dressed crab, lemon aioli, pickled fennel. £9.50

MAINS
Beer-Battered Haddock - East coast haddock, triple-cooked chips, tartare. £16.50
Whole Grilled Lemon Sole - Lemon sole, brown butter, capers, samphire. £24.00
Seafood Linguine - Prawns, mussels, squid, chilli, white wine. £18.50
Roast Cod Fillet - Cod, crushed peas, tartare, crispy potatoes. £19.00

DESSERTS
Lemon Posset - Set cream, shortbread, raspberry compote. £6.95
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50'),
((SELECT id FROM restaurants WHERE name='Piggs Wine Bar'), 'text', 'STARTERS
Cheese & Charcuterie Board - Selection of cheeses, cured meats, pickles. £14.00
Padron Peppers - Blistered peppers, sea salt. £5.50

MAINS
Burrata & Tomato - Creamy burrata, heritage tomato, basil. £10.50
Patatas Bravas - Crispy potatoes, spicy sauce, aioli. £6.50
Croquetas - Ham croquettes, aioli. £7.50
Anchovy Toast - Sourdough, anchovies, butter, parsley. £7.50

DESSERTS
Basque Cheesecake - Burnt basque cheesecake. £6.50
Chocolate Pot - Dark chocolate mousse, sea salt. £6.00'),
((SELECT id FROM restaurants WHERE name='Cask & Vine'), 'text', 'STARTERS
Cheese & Charcuterie Board - Selection of cheeses, cured meats, pickles. £14.00
Padron Peppers - Blistered peppers, sea salt. £5.50

MAINS
Burrata & Tomato - Creamy burrata, heritage tomato, basil. £10.50
Patatas Bravas - Crispy potatoes, spicy sauce, aioli. £6.50
Croquetas - Ham croquettes, aioli. £7.50
Anchovy Toast - Sourdough, anchovies, butter, parsley. £7.50

DESSERTS
Basque Cheesecake - Burnt basque cheesecake. £6.50
Chocolate Pot - Dark chocolate mousse, sea salt. £6.00'),
((SELECT id FROM restaurants WHERE name='Howies Victoria Street'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Oink'), 'text', 'STARTERS
Chicken Wings - Six wings, hot sauce, blue cheese dip. £7.50
Mac & Cheese Bites - Crispy mac and cheese, ranch dip. £6.50

MAINS
Classic Cheeseburger - Beef patty, cheddar, pickles, house sauce. £12.50
Bacon Double - Two patties, bacon, cheese, onion rings. £15.50
Buttermilk Chicken Burger - Fried chicken, slaw, sriracha mayo. £12.95
Vegan Burger - Plant patty, vegan cheese, pickles. £11.95

DESSERTS
Salted Caramel Shake - Thick milkshake. £5.50
Brownie Sundae - Brownie, ice cream, sauce. £6.00'),
((SELECT id FROM restaurants WHERE name='Cold Town House'), 'text', 'STARTERS
Garlic Focaccia - Rosemary, sea salt, olive oil. £5.50
Tomato Bruschetta - Sourdough, cherry tomato, basil. £6.50

MAINS
Margherita - San Marzano, mozzarella, basil. £10.50
Diavola - Spicy salami, mozzarella, chilli honey. £13.00
Quattro Formaggi - Four cheeses, walnut, honey. £13.50
Vegetariana - Aubergine, courgette, peppers, olives. £12.50

DESSERTS
Nutella Pizza - Wood-fired base, Nutella, hazelnut. £7.50
Tiramisu - Mascarpone, coffee, cocoa. £6.50'),
((SELECT id FROM restaurants WHERE name='The Last Drop'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Mary''s Milk Bar'), 'text', 'STARTERS
Sourdough Toast - Toasted sourdough, butter, jam. £4.50
Cardamom Bun - Swedish-style cardamom bun. £3.50

MAINS
Avocado Toast - Sourdough, smashed avocado, chilli, egg. £8.50
Breakfast Roll - Scottish roll, bacon, egg, brown sauce. £6.50
Soup & Sourdough - Daily soup with buttered sourdough. £7.50
Smoked Salmon Bagel - Cream cheese, capers, dill. £8.00

DESSERTS
Cinnamon Roll - Iced cinnamon roll. £3.80
Lemon Tart - Shortcrust, lemon curd. £4.20'),
((SELECT id FROM restaurants WHERE name='Petit Paris'), 'text', 'STARTERS
French Onion Soup - Caramelised onion, gruyere crouton. £7.50
Chicken Liver Parfait - Smooth parfait, toasted brioche, chutney. £8.50

MAINS
Steak Frites - Bavette steak, peppercorn sauce, fries. £19.50
Coq au Vin - Braised chicken, red wine, bacon, mushrooms. £17.50
Cassoulet - Slow-cooked beans, duck, sausage. £18.00
Bouillabaisse - Provencal fish stew, rouille, croutons. £21.00

DESSERTS
Creme Brulee - Vanilla custard, caramelised sugar. £6.50
Tarte Tatin - Caramelised apple tart, creme fraiche. £7.00'),
((SELECT id FROM restaurants WHERE name='Beehive Restaurant'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Montpeliers'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='McLarens on the Corner'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Fin & Grape'), 'text', 'STARTERS
Scottish Oysters - Half dozen Loch Creran oysters, shallot vinegar. £14.00
Crab Croquettes - Dressed crab, lemon aioli, pickled fennel. £9.50

MAINS
Beer-Battered Haddock - East coast haddock, triple-cooked chips, tartare. £16.50
Whole Grilled Lemon Sole - Lemon sole, brown butter, capers, samphire. £24.00
Seafood Linguine - Prawns, mussels, squid, chilli, white wine. £18.50
Roast Cod Fillet - Cod, crushed peas, tartare, crispy potatoes. £19.00

DESSERTS
Lemon Posset - Set cream, shortbread, raspberry compote. £6.95
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50'),
((SELECT id FROM restaurants WHERE name='Three Birds'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Cafe Grande'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='Salt Cafe'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='Honeycomb & Co'), 'text', 'STARTERS
Full Scottish Breakfast - Bacon, sausage, black pudding, egg, tattie scone, beans. £12.50
Avocado on Sourdough - Smashed avocado, poached eggs, chilli, seeds. £9.95

MAINS
Eggs Benedict - Poached eggs, ham, hollandaise, muffin. £9.50
Club Sandwich - Chicken, bacon, egg, mayo, fries. £10.50
Soup & Sandwich - Soup of the day with a filled granary sandwich. £8.95
Sweetcorn Fritters - Fritters, avocado salsa, poached egg. £10.95

DESSERTS
Carrot Cake - Spiced sponge, cream cheese icing. £4.50
Lemon Drizzle - Citrus sponge, syrup. £4.20'),
((SELECT id FROM restaurants WHERE name='Mia Italian Kitchen'), 'text', 'STARTERS
Bruschetta - Toasted sourdough, tomato, basil, garlic, olive oil. £6.50
Arancini - Saffron risotto balls, mozzarella, tomato dip. £7.50

MAINS
Margherita Pizza - San Marzano tomato, fior di latte, basil. £11.00
Ox Cheek Pappardelle - Slow-braised ox cheek, pappardelle, parmesan. £17.50
Wild Mushroom Risotto - Arborio, porcini, parmesan, truffle. £15.50
Sea Bass - Pan-fried bass, crushed potato, salsa verde. £19.50

DESSERTS
Tiramisu - Coffee-soaked sponge, mascarpone, cocoa. £7.00
Panna Cotta - Vanilla set cream, berry compote. £6.50'),
((SELECT id FROM restaurants WHERE name='Saffron'), 'text', 'STARTERS
Vegetable Samosa - Spiced potato and pea, tamarind chutney. £5.50
Chicken Pakora - Crispy spiced chicken, mint dip. £6.50

MAINS
Butter Chicken - Tandoori chicken, tomato and cream sauce. £13.50
Lamb Rogan Josh - Slow-cooked lamb, aromatic spices. £14.50
Chana Masala - Chickpeas, tomato, ginger, spices. £10.50
Chicken Tikka Masala - Grilled chicken, creamy spiced sauce. £13.00

DESSERTS
Gulab Jamun - Warm milk dumplings, rose syrup. £4.95
Kulfi - Cardamom ice cream, pistachio. £4.50'),
((SELECT id FROM restaurants WHERE name='Gurkha Cafe'), 'text', 'STARTERS
Vegetable Samosa - Spiced potato and pea, tamarind chutney. £5.50
Chicken Pakora - Crispy spiced chicken, mint dip. £6.50

MAINS
Butter Chicken - Tandoori chicken, tomato and cream sauce. £13.50
Lamb Rogan Josh - Slow-cooked lamb, aromatic spices. £14.50
Chana Masala - Chickpeas, tomato, ginger, spices. £10.50
Chicken Tikka Masala - Grilled chicken, creamy spiced sauce. £13.00

DESSERTS
Gulab Jamun - Warm milk dumplings, rose syrup. £4.95
Kulfi - Cardamom ice cream, pistachio. £4.50'),
((SELECT id FROM restaurants WHERE name='Decanter'), 'text', 'STARTERS
Cheese & Charcuterie Board - Selection of cheeses, cured meats, pickles. £14.00
Padron Peppers - Blistered peppers, sea salt. £5.50

MAINS
Burrata & Tomato - Creamy burrata, heritage tomato, basil. £10.50
Patatas Bravas - Crispy potatoes, spicy sauce, aioli. £6.50
Croquetas - Ham croquettes, aioli. £7.50
Anchovy Toast - Sourdough, anchovies, butter, parsley. £7.50

DESSERTS
Basque Cheesecake - Burnt basque cheesecake. £6.50
Chocolate Pot - Dark chocolate mousse, sea salt. £6.00'),
((SELECT id FROM restaurants WHERE name='Papillo'), 'text', 'STARTERS
Bruschetta - Toasted sourdough, tomato, basil, garlic, olive oil. £6.50
Arancini - Saffron risotto balls, mozzarella, tomato dip. £7.50

MAINS
Margherita Pizza - San Marzano tomato, fior di latte, basil. £11.00
Ox Cheek Pappardelle - Slow-braised ox cheek, pappardelle, parmesan. £17.50
Wild Mushroom Risotto - Arborio, porcini, parmesan, truffle. £15.50
Sea Bass - Pan-fried bass, crushed potato, salsa verde. £19.50

DESSERTS
Tiramisu - Coffee-soaked sponge, mascarpone, cocoa. £7.00
Panna Cotta - Vanilla set cream, berry compote. £6.50'),
((SELECT id FROM restaurants WHERE name='Pomelo'), 'text', 'STARTERS
Gyoza - Pan-fried pork dumplings, soy dip. £6.50
Salt & Pepper Squid - Crispy squid, chilli, garlic. £7.50

MAINS
Pad Thai - Rice noodles, prawns, tamarind, peanuts. £12.50
Chicken Katsu Curry - Panko chicken, rice, katsu sauce. £13.50
Ramen - Rich broth, noodles, pork belly, egg. £14.00
Green Curry - Thai green curry, chicken, jasmine rice. £13.00

DESSERTS
Mochi Ice Cream - Assorted flavours. £5.50
Mango Sticky Rice - Coconut sticky rice, mango. £6.00'),
((SELECT id FROM restaurants WHERE name='Timberyard'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95'),
((SELECT id FROM restaurants WHERE name='Harajuku Kitchen'), 'text', 'STARTERS
Gyoza - Pan-fried pork dumplings, soy dip. £6.50
Salt & Pepper Squid - Crispy squid, chilli, garlic. £7.50

MAINS
Pad Thai - Rice noodles, prawns, tamarind, peanuts. £12.50
Chicken Katsu Curry - Panko chicken, rice, katsu sauce. £13.50
Ramen - Rich broth, noodles, pork belly, egg. £14.00
Green Curry - Thai green curry, chicken, jasmine rice. £13.00

DESSERTS
Mochi Ice Cream - Assorted flavours. £5.50
Mango Sticky Rice - Coconut sticky rice, mango. £6.00'),
((SELECT id FROM restaurants WHERE name='The Blackbird'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Bennets Bar'), 'text', 'STARTERS
Cullen Skink - Smoked haddock chowder with crusty bread. £6.95
Salt & Pepper Squid - Crispy squid, garlic mayo, lemon. £7.50

MAINS
Fish and Chips - Beer-battered haddock, chips, mushy peas, tartare. £15.50
Steak & Ale Pie - Slow-cooked beef, puff pastry, mash, gravy. £14.95
8oz Beef Burger - Chuck patty, cheddar, brioche, chips. £14.50
Haggis, Neeps & Tatties - Traditional with whisky sauce. £13.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, ice cream. £6.95
Chocolate Brownie - Warm brownie, vanilla ice cream. £6.50'),
((SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine'), 'text', 'STARTERS
Cheese & Charcuterie Board - Selection of cheeses, cured meats, pickles. £14.00
Padron Peppers - Blistered peppers, sea salt. £5.50

MAINS
Burrata & Tomato - Creamy burrata, heritage tomato, basil. £10.50
Patatas Bravas - Crispy potatoes, spicy sauce, aioli. £6.50
Croquetas - Ham croquettes, aioli. £7.50
Anchovy Toast - Sourdough, anchovies, butter, parsley. £7.50

DESSERTS
Basque Cheesecake - Burnt basque cheesecake. £6.50
Chocolate Pot - Dark chocolate mousse, sea salt. £6.00'),
((SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant'), 'text', 'STARTERS
Scottish Oysters - Half dozen Loch Creran oysters, shallot vinegar. £14.00
Crab Croquettes - Dressed crab, lemon aioli, pickled fennel. £9.50

MAINS
Beer-Battered Haddock - East coast haddock, triple-cooked chips, tartare. £16.50
Whole Grilled Lemon Sole - Lemon sole, brown butter, capers, samphire. £24.00
Seafood Linguine - Prawns, mussels, squid, chilli, white wine. £18.50
Roast Cod Fillet - Cod, crushed peas, tartare, crispy potatoes. £19.00

DESSERTS
Lemon Posset - Set cream, shortbread, raspberry compote. £6.95
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50'),
((SELECT id FROM restaurants WHERE name='Shrimpwreck'), 'text', 'STARTERS
Scottish Oysters - Half dozen Loch Creran oysters, shallot vinegar. £14.00
Crab Croquettes - Dressed crab, lemon aioli, pickled fennel. £9.50

MAINS
Beer-Battered Haddock - East coast haddock, triple-cooked chips, tartare. £16.50
Whole Grilled Lemon Sole - Lemon sole, brown butter, capers, samphire. £24.00
Seafood Linguine - Prawns, mussels, squid, chilli, white wine. £18.50
Roast Cod Fillet - Cod, crushed peas, tartare, crispy potatoes. £19.00

DESSERTS
Lemon Posset - Set cream, shortbread, raspberry compote. £6.95
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50'),
((SELECT id FROM restaurants WHERE name='Bross Bagels Portobello'), 'text', 'STARTERS
Sourdough Toast - Toasted sourdough, butter, jam. £4.50
Cardamom Bun - Swedish-style cardamom bun. £3.50

MAINS
Avocado Toast - Sourdough, smashed avocado, chilli, egg. £8.50
Breakfast Roll - Scottish roll, bacon, egg, brown sauce. £6.50
Soup & Sourdough - Daily soup with buttered sourdough. £7.50
Smoked Salmon Bagel - Cream cheese, capers, dill. £8.00

DESSERTS
Cinnamon Roll - Iced cinnamon roll. £3.80
Lemon Tart - Shortcrust, lemon curd. £4.20'),
((SELECT id FROM restaurants WHERE name='Civerinos Portobello'), 'text', 'STARTERS
Garlic Focaccia - Rosemary, sea salt, olive oil. £5.50
Tomato Bruschetta - Sourdough, cherry tomato, basil. £6.50

MAINS
Margherita - San Marzano, mozzarella, basil. £10.50
Diavola - Spicy salami, mozzarella, chilli honey. £13.00
Quattro Formaggi - Four cheeses, walnut, honey. £13.50
Vegetariana - Aubergine, courgette, peppers, olives. £12.50

DESSERTS
Nutella Pizza - Wood-fired base, Nutella, hazelnut. £7.50
Tiramisu - Mascarpone, coffee, cocoa. £6.50'),
((SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello'), 'text', 'STARTERS
Sourdough Toast - Toasted sourdough, butter, jam. £4.50
Cardamom Bun - Swedish-style cardamom bun. £3.50

MAINS
Avocado Toast - Sourdough, smashed avocado, chilli, egg. £8.50
Breakfast Roll - Scottish roll, bacon, egg, brown sauce. £6.50
Soup & Sourdough - Daily soup with buttered sourdough. £7.50
Smoked Salmon Bagel - Cream cheese, capers, dill. £8.00

DESSERTS
Cinnamon Roll - Iced cinnamon roll. £3.80
Lemon Tart - Shortcrust, lemon curd. £4.20'),
((SELECT id FROM restaurants WHERE name='Dulse'), 'text', 'STARTERS
Scottish Oysters - Half dozen Loch Creran oysters, shallot vinegar. £14.00
Crab Croquettes - Dressed crab, lemon aioli, pickled fennel. £9.50

MAINS
Beer-Battered Haddock - East coast haddock, triple-cooked chips, tartare. £16.50
Whole Grilled Lemon Sole - Lemon sole, brown butter, capers, samphire. £24.00
Seafood Linguine - Prawns, mussels, squid, chilli, white wine. £18.50
Roast Cod Fillet - Cod, crushed peas, tartare, crispy potatoes. £19.00

DESSERTS
Lemon Posset - Set cream, shortbread, raspberry compote. £6.95
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50'),
((SELECT id FROM restaurants WHERE name='Condita'), 'text', 'STARTERS
Cullen Skink - Smoked haddock, potato and leek chowder with crusty bread. £7.50
Haggis Bon Bons - Crisp haggis with neeps and a whisky cream dip. £6.95

MAINS
Ayrshire Pork Belly - Slow-roast belly, champ mash, cider jus, crackling. £17.50
Highland Venison Loin - Roast venison, neeps, black pudding, red wine jus. £26.00
Pan-Fried Sea Trout - Sea trout, samphire, new potatoes, lemon butter. £19.50
Braised Beef Cheek - Slow-braised cheek, root vegetables, horseradish mash. £18.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £7.50
Cranachan - Raspberries, whisky cream, toasted oats. £6.95');

-- 6) Menu items for every venue (restaurant_id set for direct lookup)
INSERT INTO menu_items (menu_id, restaurant_id, name, description, price, allergens, calories, category, tags) VALUES
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Kitchin') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Kitchin'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Kitchin') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Kitchin'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Kitchin') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Kitchin'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Kitchin') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Kitchin'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Kitchin') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Kitchin'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Kitchin') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Kitchin'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Kitchin') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Kitchin'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Kitchin') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Kitchin'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart') LIMIT 1), (SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart'), 'French Onion Soup', 'Caramelised onion, gruyere crouton', 7.50, ARRAY['gluten','dairy']::text[], 380, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart') LIMIT 1), (SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart'), 'Chicken Liver Parfait', 'Smooth parfait, toasted brioche, chutney', 8.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart') LIMIT 1), (SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart'), 'Steak Frites', 'Bavette steak, peppercorn sauce, fries', 19.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart') LIMIT 1), (SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart'), 'Coq au Vin', 'Braised chicken, red wine, bacon, mushrooms', 17.50, ARRAY['dairy']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart') LIMIT 1), (SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart'), 'Cassoulet', 'Slow-cooked beans, duck, sausage', 18.00, ARRAY['dairy']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart') LIMIT 1), (SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart'), 'Bouillabaisse', 'Provencal fish stew, rouille, croutons', 21.00, ARRAY['fish','shellfish','gluten','dairy']::text[], 560, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart') LIMIT 1), (SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart'), 'Creme Brulee', 'Vanilla custard, caramelised sugar', 6.50, ARRAY['dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart') LIMIT 1), (SELECT id FROM restaurants WHERE name='Restaurant Martin Wishart'), 'Tarte Tatin', 'Caramelised apple tart, creme fraiche', 7.00, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Heron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Heron'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Heron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Heron'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Heron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Heron'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Heron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Heron'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Heron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Heron'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Heron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Heron'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Heron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Heron'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Heron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Heron'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Ship on the Shore') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Ship on the Shore'), 'Scottish Oysters', 'Half dozen Loch Creran oysters, shallot vinegar', 14.00, ARRAY['shellfish']::text[], 120, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Ship on the Shore') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Ship on the Shore'), 'Crab Croquettes', 'Dressed crab, lemon aioli, pickled fennel', 9.50, ARRAY['shellfish','gluten','egg']::text[], 280, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Ship on the Shore') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Ship on the Shore'), 'Beer-Battered Haddock', 'East coast haddock, triple-cooked chips, tartare', 16.50, ARRAY['fish','gluten','egg']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Ship on the Shore') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Ship on the Shore'), 'Whole Grilled Lemon Sole', 'Lemon sole, brown butter, capers, samphire', 24.00, ARRAY['fish','dairy']::text[], 420, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Ship on the Shore') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Ship on the Shore'), 'Seafood Linguine', 'Prawns, mussels, squid, chilli, white wine', 18.50, ARRAY['shellfish','gluten','fish']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Ship on the Shore') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Ship on the Shore'), 'Roast Cod Fillet', 'Cod, crushed peas, tartare, crispy potatoes', 19.00, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Ship on the Shore') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Ship on the Shore'), 'Lemon Posset', 'Set cream, shortbread, raspberry compote', 6.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Ship on the Shore') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Ship on the Shore'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fishers in Leith') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fishers in Leith'), 'Scottish Oysters', 'Half dozen Loch Creran oysters, shallot vinegar', 14.00, ARRAY['shellfish']::text[], 120, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fishers in Leith') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fishers in Leith'), 'Crab Croquettes', 'Dressed crab, lemon aioli, pickled fennel', 9.50, ARRAY['shellfish','gluten','egg']::text[], 280, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fishers in Leith') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fishers in Leith'), 'Beer-Battered Haddock', 'East coast haddock, triple-cooked chips, tartare', 16.50, ARRAY['fish','gluten','egg']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fishers in Leith') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fishers in Leith'), 'Whole Grilled Lemon Sole', 'Lemon sole, brown butter, capers, samphire', 24.00, ARRAY['fish','dairy']::text[], 420, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fishers in Leith') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fishers in Leith'), 'Seafood Linguine', 'Prawns, mussels, squid, chilli, white wine', 18.50, ARRAY['shellfish','gluten','fish']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fishers in Leith') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fishers in Leith'), 'Roast Cod Fillet', 'Cod, crushed peas, tartare, crispy potatoes', 19.00, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fishers in Leith') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fishers in Leith'), 'Lemon Posset', 'Set cream, shortbread, raspberry compote', 6.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fishers in Leith') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fishers in Leith'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The King''s Wark') LIMIT 1), (SELECT id FROM restaurants WHERE name='The King''s Wark'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The King''s Wark') LIMIT 1), (SELECT id FROM restaurants WHERE name='The King''s Wark'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The King''s Wark') LIMIT 1), (SELECT id FROM restaurants WHERE name='The King''s Wark'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The King''s Wark') LIMIT 1), (SELECT id FROM restaurants WHERE name='The King''s Wark'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The King''s Wark') LIMIT 1), (SELECT id FROM restaurants WHERE name='The King''s Wark'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The King''s Wark') LIMIT 1), (SELECT id FROM restaurants WHERE name='The King''s Wark'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The King''s Wark') LIMIT 1), (SELECT id FROM restaurants WHERE name='The King''s Wark'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The King''s Wark') LIMIT 1), (SELECT id FROM restaurants WHERE name='The King''s Wark'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Barry Fish') LIMIT 1), (SELECT id FROM restaurants WHERE name='Barry Fish'), 'Scottish Oysters', 'Half dozen Loch Creran oysters, shallot vinegar', 14.00, ARRAY['shellfish']::text[], 120, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Barry Fish') LIMIT 1), (SELECT id FROM restaurants WHERE name='Barry Fish'), 'Crab Croquettes', 'Dressed crab, lemon aioli, pickled fennel', 9.50, ARRAY['shellfish','gluten','egg']::text[], 280, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Barry Fish') LIMIT 1), (SELECT id FROM restaurants WHERE name='Barry Fish'), 'Beer-Battered Haddock', 'East coast haddock, triple-cooked chips, tartare', 16.50, ARRAY['fish','gluten','egg']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Barry Fish') LIMIT 1), (SELECT id FROM restaurants WHERE name='Barry Fish'), 'Whole Grilled Lemon Sole', 'Lemon sole, brown butter, capers, samphire', 24.00, ARRAY['fish','dairy']::text[], 420, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Barry Fish') LIMIT 1), (SELECT id FROM restaurants WHERE name='Barry Fish'), 'Seafood Linguine', 'Prawns, mussels, squid, chilli, white wine', 18.50, ARRAY['shellfish','gluten','fish']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Barry Fish') LIMIT 1), (SELECT id FROM restaurants WHERE name='Barry Fish'), 'Roast Cod Fillet', 'Cod, crushed peas, tartare, crispy potatoes', 19.00, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Barry Fish') LIMIT 1), (SELECT id FROM restaurants WHERE name='Barry Fish'), 'Lemon Posset', 'Set cream, shortbread, raspberry compote', 6.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Barry Fish') LIMIT 1), (SELECT id FROM restaurants WHERE name='Barry Fish'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Ardfern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Ardfern'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Ardfern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Ardfern'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Ardfern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Ardfern'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Ardfern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Ardfern'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Ardfern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Ardfern'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Ardfern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Ardfern'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Ardfern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Ardfern'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Ardfern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Ardfern'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Little Chartroom') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Little Chartroom'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Little Chartroom') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Little Chartroom'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Little Chartroom') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Little Chartroom'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Little Chartroom') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Little Chartroom'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Little Chartroom') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Little Chartroom'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Little Chartroom') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Little Chartroom'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Little Chartroom') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Little Chartroom'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Little Chartroom') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Little Chartroom'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Roseleaf Bar Cafe'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Toast') LIMIT 1), (SELECT id FROM restaurants WHERE name='Toast'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Toast') LIMIT 1), (SELECT id FROM restaurants WHERE name='Toast'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Toast') LIMIT 1), (SELECT id FROM restaurants WHERE name='Toast'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Toast') LIMIT 1), (SELECT id FROM restaurants WHERE name='Toast'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Toast') LIMIT 1), (SELECT id FROM restaurants WHERE name='Toast'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Toast') LIMIT 1), (SELECT id FROM restaurants WHERE name='Toast'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Toast') LIMIT 1), (SELECT id FROM restaurants WHERE name='Toast'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Toast') LIMIT 1), (SELECT id FROM restaurants WHERE name='Toast'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Teuchters Landing') LIMIT 1), (SELECT id FROM restaurants WHERE name='Teuchters Landing'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Teuchters Landing') LIMIT 1), (SELECT id FROM restaurants WHERE name='Teuchters Landing'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Teuchters Landing') LIMIT 1), (SELECT id FROM restaurants WHERE name='Teuchters Landing'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Teuchters Landing') LIMIT 1), (SELECT id FROM restaurants WHERE name='Teuchters Landing'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Teuchters Landing') LIMIT 1), (SELECT id FROM restaurants WHERE name='Teuchters Landing'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Teuchters Landing') LIMIT 1), (SELECT id FROM restaurants WHERE name='Teuchters Landing'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Teuchters Landing') LIMIT 1), (SELECT id FROM restaurants WHERE name='Teuchters Landing'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Teuchters Landing') LIMIT 1), (SELECT id FROM restaurants WHERE name='Teuchters Landing'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Granary') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Granary'), 'Chicken Wings', 'Six wings, hot sauce, blue cheese dip', 7.50, ARRAY['dairy','egg']::text[], 480, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Granary') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Granary'), 'Mac & Cheese Bites', 'Crispy mac and cheese, ranch dip', 6.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Granary') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Granary'), 'Classic Cheeseburger', 'Beef patty, cheddar, pickles, house sauce', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Granary') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Granary'), 'Bacon Double', 'Two patties, bacon, cheese, onion rings', 15.50, ARRAY['gluten','dairy','egg']::text[], 1100, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Granary') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Granary'), 'Buttermilk Chicken Burger', 'Fried chicken, slaw, sriracha mayo', 12.95, ARRAY['gluten','dairy','egg']::text[], 860, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Granary') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Granary'), 'Vegan Burger', 'Plant patty, vegan cheese, pickles', 11.95, ARRAY['gluten','soy']::text[], 640, 'Mains', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Granary') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Granary'), 'Salted Caramel Shake', 'Thick milkshake', 5.50, ARRAY['dairy','egg']::text[], 520, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Granary') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Granary'), 'Brownie Sundae', 'Brownie, ice cream, sauce', 6.00, ARRAY['gluten','dairy','egg']::text[], 560, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nobles Bar & Restaurant'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bodega') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bodega'), 'Guacamole & Chips', 'Fresh guacamole, tortilla chips', 6.50, ARRAY[]::text[], 320, 'Starters', ARRAY['vegetarian','vegan','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bodega') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bodega'), 'Chicken Quesadilla', 'Cheese, chicken, salsa, sour cream', 7.50, ARRAY['gluten','dairy']::text[], 460, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bodega') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bodega'), 'Beef Tacos', 'Three tacos, slow-cooked beef, salsa, lime', 10.50, ARRAY['gluten','dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bodega') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bodega'), 'Chicken Burrito', 'Rice, beans, chicken, cheese, salsa', 11.00, ARRAY['gluten','dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bodega') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bodega'), 'Veggie Tacos', 'Roast veg, black beans, avocado', 9.50, ARRAY['gluten','dairy']::text[], 520, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bodega') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bodega'), 'Pork Carnitas', 'Slow-cooked pork, pickled onion, tacos', 10.95, ARRAY['gluten']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bodega') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bodega'), 'Churros', 'Cinnamon sugar, chocolate dip', 5.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bodega') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bodega'), 'Tres Leches Cake', 'Three-milk sponge', 5.50, ARRAY['gluten','dairy','egg']::text[], 440, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dukes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dukes'), 'Chicken Wings', 'Six wings, hot sauce, blue cheese dip', 7.50, ARRAY['dairy','egg']::text[], 480, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dukes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dukes'), 'Mac & Cheese Bites', 'Crispy mac and cheese, ranch dip', 6.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dukes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dukes'), 'Classic Cheeseburger', 'Beef patty, cheddar, pickles, house sauce', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dukes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dukes'), 'Bacon Double', 'Two patties, bacon, cheese, onion rings', 15.50, ARRAY['gluten','dairy','egg']::text[], 1100, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dukes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dukes'), 'Buttermilk Chicken Burger', 'Fried chicken, slaw, sriracha mayo', 12.95, ARRAY['gluten','dairy','egg']::text[], 860, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dukes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dukes'), 'Vegan Burger', 'Plant patty, vegan cheese, pickles', 11.95, ARRAY['gluten','soy']::text[], 640, 'Mains', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dukes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dukes'), 'Salted Caramel Shake', 'Thick milkshake', 5.50, ARRAY['dairy','egg']::text[], 520, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dukes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dukes'), 'Brownie Sundae', 'Brownie, ice cream, sauce', 6.00, ARRAY['gluten','dairy','egg']::text[], 560, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana') LIMIT 1), (SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana'), 'Garlic Focaccia', 'Rosemary, sea salt, olive oil', 5.50, ARRAY['gluten']::text[], 320, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana') LIMIT 1), (SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana'), 'Tomato Bruschetta', 'Sourdough, cherry tomato, basil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana') LIMIT 1), (SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana'), 'Margherita', 'San Marzano, mozzarella, basil', 10.50, ARRAY['gluten','dairy']::text[], 760, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana') LIMIT 1), (SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana'), 'Diavola', 'Spicy salami, mozzarella, chilli honey', 13.00, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana') LIMIT 1), (SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana'), 'Quattro Formaggi', 'Four cheeses, walnut, honey', 13.50, ARRAY['gluten','dairy','nuts']::text[], 920, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana') LIMIT 1), (SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana'), 'Vegetariana', 'Aubergine, courgette, peppers, olives', 12.50, ARRAY['gluten','dairy']::text[], 720, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana') LIMIT 1), (SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana'), 'Nutella Pizza', 'Wood-fired base, Nutella, hazelnut', 7.50, ARRAY['gluten','dairy','nuts']::text[], 620, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana') LIMIT 1), (SELECT id FROM restaurants WHERE name='Razzo Pizza Napoletana'), 'Tiramisu', 'Mascarpone, coffee, cocoa', 6.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria') LIMIT 1), (SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria'), 'Garlic Focaccia', 'Rosemary, sea salt, olive oil', 5.50, ARRAY['gluten']::text[], 320, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria') LIMIT 1), (SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria'), 'Tomato Bruschetta', 'Sourdough, cherry tomato, basil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria') LIMIT 1), (SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria'), 'Margherita', 'San Marzano, mozzarella, basil', 10.50, ARRAY['gluten','dairy']::text[], 760, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria') LIMIT 1), (SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria'), 'Diavola', 'Spicy salami, mozzarella, chilli honey', 13.00, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria') LIMIT 1), (SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria'), 'Quattro Formaggi', 'Four cheeses, walnut, honey', 13.50, ARRAY['gluten','dairy','nuts']::text[], 920, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria') LIMIT 1), (SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria'), 'Vegetariana', 'Aubergine, courgette, peppers, olives', 12.50, ARRAY['gluten','dairy']::text[], 720, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria') LIMIT 1), (SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria'), 'Nutella Pizza', 'Wood-fired base, Nutella, hazelnut', 7.50, ARRAY['gluten','dairy','nuts']::text[], 620, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria') LIMIT 1), (SELECT id FROM restaurants WHERE name='Origano Cafe & Pizzeria'), 'Tiramisu', 'Mascarpone, coffee, cocoa', 6.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vittoria on the Walk') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vittoria on the Walk'), 'Bruschetta', 'Toasted sourdough, tomato, basil, garlic, olive oil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vittoria on the Walk') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vittoria on the Walk'), 'Arancini', 'Saffron risotto balls, mozzarella, tomato dip', 7.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vittoria on the Walk') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vittoria on the Walk'), 'Margherita Pizza', 'San Marzano tomato, fior di latte, basil', 11.00, ARRAY['gluten','dairy']::text[], 780, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vittoria on the Walk') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vittoria on the Walk'), 'Ox Cheek Pappardelle', 'Slow-braised ox cheek, pappardelle, parmesan', 17.50, ARRAY['gluten','dairy','egg']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vittoria on the Walk') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vittoria on the Walk'), 'Wild Mushroom Risotto', 'Arborio, porcini, parmesan, truffle', 15.50, ARRAY['dairy']::text[], 560, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vittoria on the Walk') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vittoria on the Walk'), 'Sea Bass', 'Pan-fried bass, crushed potato, salsa verde', 19.50, ARRAY['fish']::text[], 480, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vittoria on the Walk') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vittoria on the Walk'), 'Tiramisu', 'Coffee-soaked sponge, mascarpone, cocoa', 7.00, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vittoria on the Walk') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vittoria on the Walk'), 'Panna Cotta', 'Vanilla set cream, berry compote', 6.50, ARRAY['dairy']::text[], 340, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Domenico') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Domenico'), 'Bruschetta', 'Toasted sourdough, tomato, basil, garlic, olive oil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Domenico') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Domenico'), 'Arancini', 'Saffron risotto balls, mozzarella, tomato dip', 7.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Domenico') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Domenico'), 'Margherita Pizza', 'San Marzano tomato, fior di latte, basil', 11.00, ARRAY['gluten','dairy']::text[], 780, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Domenico') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Domenico'), 'Ox Cheek Pappardelle', 'Slow-braised ox cheek, pappardelle, parmesan', 17.50, ARRAY['gluten','dairy','egg']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Domenico') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Domenico'), 'Wild Mushroom Risotto', 'Arborio, porcini, parmesan, truffle', 15.50, ARRAY['dairy']::text[], 560, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Domenico') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Domenico'), 'Sea Bass', 'Pan-fried bass, crushed potato, salsa verde', 19.50, ARRAY['fish']::text[], 480, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Domenico') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Domenico'), 'Tiramisu', 'Coffee-soaked sponge, mascarpone, cocoa', 7.00, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Domenico') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Domenico'), 'Panna Cotta', 'Vanilla set cream, berry compote', 6.50, ARRAY['dairy']::text[], 340, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Alby''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Alby''s'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Alby''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Alby''s'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Alby''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Alby''s'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Alby''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Alby''s'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Alby''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Alby''s'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Alby''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Alby''s'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Alby''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Alby''s'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Alby''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Alby''s'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sabzi') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sabzi'), 'Vegetable Samosa', 'Spiced potato and pea, tamarind chutney', 5.50, ARRAY['gluten']::text[], 320, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sabzi') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sabzi'), 'Chicken Pakora', 'Crispy spiced chicken, mint dip', 6.50, ARRAY['gluten','dairy']::text[], 380, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sabzi') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sabzi'), 'Butter Chicken', 'Tandoori chicken, tomato and cream sauce', 13.50, ARRAY['dairy']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sabzi') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sabzi'), 'Lamb Rogan Josh', 'Slow-cooked lamb, aromatic spices', 14.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sabzi') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sabzi'), 'Chana Masala', 'Chickpeas, tomato, ginger, spices', 10.50, ARRAY[]::text[], 420, 'Mains', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sabzi') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sabzi'), 'Chicken Tikka Masala', 'Grilled chicken, creamy spiced sauce', 13.00, ARRAY['dairy']::text[], 660, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sabzi') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sabzi'), 'Gulab Jamun', 'Warm milk dumplings, rose syrup', 4.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sabzi') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sabzi'), 'Kulfi', 'Cardamom ice cream, pistachio', 4.50, ARRAY['dairy','nuts']::text[], 300, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cutting Chaii') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cutting Chaii'), 'Vegetable Samosa', 'Spiced potato and pea, tamarind chutney', 5.50, ARRAY['gluten']::text[], 320, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cutting Chaii') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cutting Chaii'), 'Chicken Pakora', 'Crispy spiced chicken, mint dip', 6.50, ARRAY['gluten','dairy']::text[], 380, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cutting Chaii') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cutting Chaii'), 'Butter Chicken', 'Tandoori chicken, tomato and cream sauce', 13.50, ARRAY['dairy']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cutting Chaii') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cutting Chaii'), 'Lamb Rogan Josh', 'Slow-cooked lamb, aromatic spices', 14.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cutting Chaii') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cutting Chaii'), 'Chana Masala', 'Chickpeas, tomato, ginger, spices', 10.50, ARRAY[]::text[], 420, 'Mains', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cutting Chaii') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cutting Chaii'), 'Chicken Tikka Masala', 'Grilled chicken, creamy spiced sauce', 13.00, ARRAY['dairy']::text[], 660, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cutting Chaii') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cutting Chaii'), 'Gulab Jamun', 'Warm milk dumplings, rose syrup', 4.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cutting Chaii') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cutting Chaii'), 'Kulfi', 'Cardamom ice cream, pistachio', 4.50, ARRAY['dairy','nuts']::text[], 300, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nami') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nami'), 'Gyoza', 'Pan-fried pork dumplings, soy dip', 6.50, ARRAY['gluten','soy','sesame']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nami') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nami'), 'Salt & Pepper Squid', 'Crispy squid, chilli, garlic', 7.50, ARRAY['shellfish','gluten']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nami') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nami'), 'Pad Thai', 'Rice noodles, prawns, tamarind, peanuts', 12.50, ARRAY['shellfish','nuts','egg','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nami') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nami'), 'Chicken Katsu Curry', 'Panko chicken, rice, katsu sauce', 13.50, ARRAY['gluten','egg','soy']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nami') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nami'), 'Ramen', 'Rich broth, noodles, pork belly, egg', 14.00, ARRAY['gluten','egg','soy','sesame']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nami') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nami'), 'Green Curry', 'Thai green curry, chicken, jasmine rice', 13.00, ARRAY['fish','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nami') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nami'), 'Mochi Ice Cream', 'Assorted flavours', 5.50, ARRAY['dairy']::text[], 260, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nami') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nami'), 'Mango Sticky Rice', 'Coconut sticky rice, mango', 6.00, ARRAY[]::text[], 380, 'Desserts', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Scran & Scallie') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Scran & Scallie'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Scran & Scallie') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Scran & Scallie'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Scran & Scallie') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Scran & Scallie'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Scran & Scallie') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Scran & Scallie'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Scran & Scallie') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Scran & Scallie'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Scran & Scallie') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Scran & Scallie'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Scran & Scallie') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Scran & Scallie'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Scran & Scallie') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Scran & Scallie'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Purslane Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Purslane Restaurant'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Purslane Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Purslane Restaurant'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Purslane Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Purslane Restaurant'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Purslane Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Purslane Restaurant'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Purslane Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Purslane Restaurant'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Purslane Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Purslane Restaurant'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Purslane Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Purslane Restaurant'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Purslane Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Purslane Restaurant'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Skua') LIMIT 1), (SELECT id FROM restaurants WHERE name='Skua'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Skua') LIMIT 1), (SELECT id FROM restaurants WHERE name='Skua'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Skua') LIMIT 1), (SELECT id FROM restaurants WHERE name='Skua'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Skua') LIMIT 1), (SELECT id FROM restaurants WHERE name='Skua'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Skua') LIMIT 1), (SELECT id FROM restaurants WHERE name='Skua'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Skua') LIMIT 1), (SELECT id FROM restaurants WHERE name='Skua'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Skua') LIMIT 1), (SELECT id FROM restaurants WHERE name='Skua'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Skua') LIMIT 1), (SELECT id FROM restaurants WHERE name='Skua'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Avery') LIMIT 1), (SELECT id FROM restaurants WHERE name='Avery'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Avery') LIMIT 1), (SELECT id FROM restaurants WHERE name='Avery'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Avery') LIMIT 1), (SELECT id FROM restaurants WHERE name='Avery'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Avery') LIMIT 1), (SELECT id FROM restaurants WHERE name='Avery'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Avery') LIMIT 1), (SELECT id FROM restaurants WHERE name='Avery'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Avery') LIMIT 1), (SELECT id FROM restaurants WHERE name='Avery'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Avery') LIMIT 1), (SELECT id FROM restaurants WHERE name='Avery'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Avery') LIMIT 1), (SELECT id FROM restaurants WHERE name='Avery'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sotto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sotto'), 'Bruschetta', 'Toasted sourdough, tomato, basil, garlic, olive oil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sotto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sotto'), 'Arancini', 'Saffron risotto balls, mozzarella, tomato dip', 7.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sotto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sotto'), 'Margherita Pizza', 'San Marzano tomato, fior di latte, basil', 11.00, ARRAY['gluten','dairy']::text[], 780, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sotto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sotto'), 'Ox Cheek Pappardelle', 'Slow-braised ox cheek, pappardelle, parmesan', 17.50, ARRAY['gluten','dairy','egg']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sotto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sotto'), 'Wild Mushroom Risotto', 'Arborio, porcini, parmesan, truffle', 15.50, ARRAY['dairy']::text[], 560, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sotto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sotto'), 'Sea Bass', 'Pan-fried bass, crushed potato, salsa verde', 19.50, ARRAY['fish']::text[], 480, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sotto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sotto'), 'Tiramisu', 'Coffee-soaked sponge, mascarpone, cocoa', 7.00, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Sotto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Sotto'), 'Panna Cotta', 'Vanilla set cream, berry compote', 6.50, ARRAY['dairy']::text[], 340, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Moss') LIMIT 1), (SELECT id FROM restaurants WHERE name='Moss'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Moss') LIMIT 1), (SELECT id FROM restaurants WHERE name='Moss'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Moss') LIMIT 1), (SELECT id FROM restaurants WHERE name='Moss'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Moss') LIMIT 1), (SELECT id FROM restaurants WHERE name='Moss'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Moss') LIMIT 1), (SELECT id FROM restaurants WHERE name='Moss'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Moss') LIMIT 1), (SELECT id FROM restaurants WHERE name='Moss'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Moss') LIMIT 1), (SELECT id FROM restaurants WHERE name='Moss'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Moss') LIMIT 1), (SELECT id FROM restaurants WHERE name='Moss'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Eorna') LIMIT 1), (SELECT id FROM restaurants WHERE name='Eorna'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Eorna') LIMIT 1), (SELECT id FROM restaurants WHERE name='Eorna'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Eorna') LIMIT 1), (SELECT id FROM restaurants WHERE name='Eorna'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Eorna') LIMIT 1), (SELECT id FROM restaurants WHERE name='Eorna'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Eorna') LIMIT 1), (SELECT id FROM restaurants WHERE name='Eorna'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Eorna') LIMIT 1), (SELECT id FROM restaurants WHERE name='Eorna'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Eorna') LIMIT 1), (SELECT id FROM restaurants WHERE name='Eorna'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Eorna') LIMIT 1), (SELECT id FROM restaurants WHERE name='Eorna'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nok''s Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nok''s Kitchen'), 'Gyoza', 'Pan-fried pork dumplings, soy dip', 6.50, ARRAY['gluten','soy','sesame']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nok''s Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nok''s Kitchen'), 'Salt & Pepper Squid', 'Crispy squid, chilli, garlic', 7.50, ARRAY['shellfish','gluten']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nok''s Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nok''s Kitchen'), 'Pad Thai', 'Rice noodles, prawns, tamarind, peanuts', 12.50, ARRAY['shellfish','nuts','egg','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nok''s Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nok''s Kitchen'), 'Chicken Katsu Curry', 'Panko chicken, rice, katsu sauce', 13.50, ARRAY['gluten','egg','soy']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nok''s Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nok''s Kitchen'), 'Ramen', 'Rich broth, noodles, pork belly, egg', 14.00, ARRAY['gluten','egg','soy','sesame']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nok''s Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nok''s Kitchen'), 'Green Curry', 'Thai green curry, chicken, jasmine rice', 13.00, ARRAY['fish','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nok''s Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nok''s Kitchen'), 'Mochi Ice Cream', 'Assorted flavours', 5.50, ARRAY['dairy']::text[], 260, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Nok''s Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Nok''s Kitchen'), 'Mango Sticky Rice', 'Coconut sticky rice, mango', 6.00, ARRAY[]::text[], 380, 'Desserts', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Stockbridge Restaurant'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bells Diner') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bells Diner'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bells Diner') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bells Diner'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bells Diner') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bells Diner'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bells Diner') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bells Diner'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bells Diner') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bells Diner'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bells Diner') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bells Diner'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bells Diner') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bells Diner'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bells Diner') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bells Diner'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Raeburn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Raeburn'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Raeburn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Raeburn'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Raeburn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Raeburn'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Raeburn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Raeburn'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Raeburn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Raeburn'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Raeburn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Raeburn'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Raeburn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Raeburn'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Raeburn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Raeburn'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hector''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hector''s'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hector''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hector''s'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hector''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hector''s'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hector''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hector''s'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hector''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hector''s'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hector''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hector''s'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hector''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hector''s'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hector''s') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hector''s'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Smith & Gertrude') LIMIT 1), (SELECT id FROM restaurants WHERE name='Smith & Gertrude'), 'Cheese & Charcuterie Board', 'Selection of cheeses, cured meats, pickles', 14.00, ARRAY['dairy','gluten']::text[], 620, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Smith & Gertrude') LIMIT 1), (SELECT id FROM restaurants WHERE name='Smith & Gertrude'), 'Padron Peppers', 'Blistered peppers, sea salt', 5.50, ARRAY[]::text[], 180, 'Starters', ARRAY['vegetarian','vegan','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Smith & Gertrude') LIMIT 1), (SELECT id FROM restaurants WHERE name='Smith & Gertrude'), 'Burrata & Tomato', 'Creamy burrata, heritage tomato, basil', 10.50, ARRAY['dairy']::text[], 340, 'Mains', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Smith & Gertrude') LIMIT 1), (SELECT id FROM restaurants WHERE name='Smith & Gertrude'), 'Patatas Bravas', 'Crispy potatoes, spicy sauce, aioli', 6.50, ARRAY['dairy','egg']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Smith & Gertrude') LIMIT 1), (SELECT id FROM restaurants WHERE name='Smith & Gertrude'), 'Croquetas', 'Ham croquettes, aioli', 7.50, ARRAY['gluten','dairy','egg']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Smith & Gertrude') LIMIT 1), (SELECT id FROM restaurants WHERE name='Smith & Gertrude'), 'Anchovy Toast', 'Sourdough, anchovies, butter, parsley', 7.50, ARRAY['gluten','fish','dairy']::text[], 320, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Smith & Gertrude') LIMIT 1), (SELECT id FROM restaurants WHERE name='Smith & Gertrude'), 'Basque Cheesecake', 'Burnt basque cheesecake', 6.50, ARRAY['dairy','egg','gluten']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Smith & Gertrude') LIMIT 1), (SELECT id FROM restaurants WHERE name='Smith & Gertrude'), 'Chocolate Pot', 'Dark chocolate mousse, sea salt', 6.00, ARRAY['dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Soderberg Stockbridge') LIMIT 1), (SELECT id FROM restaurants WHERE name='Soderberg Stockbridge'), 'Sourdough Toast', 'Toasted sourdough, butter, jam', 4.50, ARRAY['gluten','dairy']::text[], 280, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Soderberg Stockbridge') LIMIT 1), (SELECT id FROM restaurants WHERE name='Soderberg Stockbridge'), 'Cardamom Bun', 'Swedish-style cardamom bun', 3.50, ARRAY['gluten','dairy','egg']::text[], 320, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Soderberg Stockbridge') LIMIT 1), (SELECT id FROM restaurants WHERE name='Soderberg Stockbridge'), 'Avocado Toast', 'Sourdough, smashed avocado, chilli, egg', 8.50, ARRAY['gluten','egg']::text[], 380, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Soderberg Stockbridge') LIMIT 1), (SELECT id FROM restaurants WHERE name='Soderberg Stockbridge'), 'Breakfast Roll', 'Scottish roll, bacon, egg, brown sauce', 6.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Soderberg Stockbridge') LIMIT 1), (SELECT id FROM restaurants WHERE name='Soderberg Stockbridge'), 'Soup & Sourdough', 'Daily soup with buttered sourdough', 7.50, ARRAY['gluten','dairy']::text[], 320, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Soderberg Stockbridge') LIMIT 1), (SELECT id FROM restaurants WHERE name='Soderberg Stockbridge'), 'Smoked Salmon Bagel', 'Cream cheese, capers, dill', 8.00, ARRAY['gluten','dairy','fish']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Soderberg Stockbridge') LIMIT 1), (SELECT id FROM restaurants WHERE name='Soderberg Stockbridge'), 'Cinnamon Roll', 'Iced cinnamon roll', 3.80, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Soderberg Stockbridge') LIMIT 1), (SELECT id FROM restaurants WHERE name='Soderberg Stockbridge'), 'Lemon Tart', 'Shortcrust, lemon curd', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Noto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Noto'), 'Gyoza', 'Pan-fried pork dumplings, soy dip', 6.50, ARRAY['gluten','soy','sesame']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Noto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Noto'), 'Salt & Pepper Squid', 'Crispy squid, chilli, garlic', 7.50, ARRAY['shellfish','gluten']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Noto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Noto'), 'Pad Thai', 'Rice noodles, prawns, tamarind, peanuts', 12.50, ARRAY['shellfish','nuts','egg','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Noto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Noto'), 'Chicken Katsu Curry', 'Panko chicken, rice, katsu sauce', 13.50, ARRAY['gluten','egg','soy']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Noto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Noto'), 'Ramen', 'Rich broth, noodles, pork belly, egg', 14.00, ARRAY['gluten','egg','soy','sesame']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Noto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Noto'), 'Green Curry', 'Thai green curry, chicken, jasmine rice', 13.00, ARRAY['fish','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Noto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Noto'), 'Mochi Ice Cream', 'Assorted flavours', 5.50, ARRAY['dairy']::text[], 260, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Noto') LIMIT 1), (SELECT id FROM restaurants WHERE name='Noto'), 'Mango Sticky Rice', 'Coconut sticky rice, mango', 6.00, ARRAY[]::text[], 380, 'Desserts', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tipo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tipo'), 'Bruschetta', 'Toasted sourdough, tomato, basil, garlic, olive oil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tipo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tipo'), 'Arancini', 'Saffron risotto balls, mozzarella, tomato dip', 7.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tipo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tipo'), 'Margherita Pizza', 'San Marzano tomato, fior di latte, basil', 11.00, ARRAY['gluten','dairy']::text[], 780, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tipo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tipo'), 'Ox Cheek Pappardelle', 'Slow-braised ox cheek, pappardelle, parmesan', 17.50, ARRAY['gluten','dairy','egg']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tipo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tipo'), 'Wild Mushroom Risotto', 'Arborio, porcini, parmesan, truffle', 15.50, ARRAY['dairy']::text[], 560, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tipo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tipo'), 'Sea Bass', 'Pan-fried bass, crushed potato, salsa verde', 19.50, ARRAY['fish']::text[], 480, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tipo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tipo'), 'Tiramisu', 'Coffee-soaked sponge, mascarpone, cocoa', 7.00, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tipo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tipo'), 'Panna Cotta', 'Vanilla set cream, berry compote', 6.50, ARRAY['dairy']::text[], 340, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Little Capo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Little Capo'), 'Bruschetta', 'Toasted sourdough, tomato, basil, garlic, olive oil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Little Capo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Little Capo'), 'Arancini', 'Saffron risotto balls, mozzarella, tomato dip', 7.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Little Capo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Little Capo'), 'Margherita Pizza', 'San Marzano tomato, fior di latte, basil', 11.00, ARRAY['gluten','dairy']::text[], 780, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Little Capo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Little Capo'), 'Ox Cheek Pappardelle', 'Slow-braised ox cheek, pappardelle, parmesan', 17.50, ARRAY['gluten','dairy','egg']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Little Capo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Little Capo'), 'Wild Mushroom Risotto', 'Arborio, porcini, parmesan, truffle', 15.50, ARRAY['dairy']::text[], 560, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Little Capo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Little Capo'), 'Sea Bass', 'Pan-fried bass, crushed potato, salsa verde', 19.50, ARRAY['fish']::text[], 480, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Little Capo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Little Capo'), 'Tiramisu', 'Coffee-soaked sponge, mascarpone, cocoa', 7.00, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Little Capo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Little Capo'), 'Panna Cotta', 'Vanilla set cream, berry compote', 6.50, ARRAY['dairy']::text[], 340, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe St Honore') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe St Honore'), 'French Onion Soup', 'Caramelised onion, gruyere crouton', 7.50, ARRAY['gluten','dairy']::text[], 380, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe St Honore') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe St Honore'), 'Chicken Liver Parfait', 'Smooth parfait, toasted brioche, chutney', 8.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe St Honore') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe St Honore'), 'Steak Frites', 'Bavette steak, peppercorn sauce, fries', 19.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe St Honore') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe St Honore'), 'Coq au Vin', 'Braised chicken, red wine, bacon, mushrooms', 17.50, ARRAY['dairy']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe St Honore') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe St Honore'), 'Cassoulet', 'Slow-cooked beans, duck, sausage', 18.00, ARRAY['dairy']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe St Honore') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe St Honore'), 'Bouillabaisse', 'Provencal fish stew, rouille, croutons', 21.00, ARRAY['fish','shellfish','gluten','dairy']::text[], 560, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe St Honore') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe St Honore'), 'Creme Brulee', 'Vanilla custard, caramelised sugar', 6.50, ARRAY['dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe St Honore') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe St Honore'), 'Tarte Tatin', 'Caramelised apple tart, creme fraiche', 7.00, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Bon Vivant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Bon Vivant'), 'Cheese & Charcuterie Board', 'Selection of cheeses, cured meats, pickles', 14.00, ARRAY['dairy','gluten']::text[], 620, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Bon Vivant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Bon Vivant'), 'Padron Peppers', 'Blistered peppers, sea salt', 5.50, ARRAY[]::text[], 180, 'Starters', ARRAY['vegetarian','vegan','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Bon Vivant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Bon Vivant'), 'Burrata & Tomato', 'Creamy burrata, heritage tomato, basil', 10.50, ARRAY['dairy']::text[], 340, 'Mains', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Bon Vivant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Bon Vivant'), 'Patatas Bravas', 'Crispy potatoes, spicy sauce, aioli', 6.50, ARRAY['dairy','egg']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Bon Vivant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Bon Vivant'), 'Croquetas', 'Ham croquettes, aioli', 7.50, ARRAY['gluten','dairy','egg']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Bon Vivant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Bon Vivant'), 'Anchovy Toast', 'Sourdough, anchovies, butter, parsley', 7.50, ARRAY['gluten','fish','dairy']::text[], 320, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Bon Vivant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Bon Vivant'), 'Basque Cheesecake', 'Burnt basque cheesecake', 6.50, ARRAY['dairy','egg','gluten']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Bon Vivant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Bon Vivant'), 'Chocolate Pot', 'Dark chocolate mousse, sea salt', 6.00, ARRAY['dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dishoom Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dishoom Edinburgh'), 'Vegetable Samosa', 'Spiced potato and pea, tamarind chutney', 5.50, ARRAY['gluten']::text[], 320, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dishoom Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dishoom Edinburgh'), 'Chicken Pakora', 'Crispy spiced chicken, mint dip', 6.50, ARRAY['gluten','dairy']::text[], 380, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dishoom Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dishoom Edinburgh'), 'Butter Chicken', 'Tandoori chicken, tomato and cream sauce', 13.50, ARRAY['dairy']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dishoom Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dishoom Edinburgh'), 'Lamb Rogan Josh', 'Slow-cooked lamb, aromatic spices', 14.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dishoom Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dishoom Edinburgh'), 'Chana Masala', 'Chickpeas, tomato, ginger, spices', 10.50, ARRAY[]::text[], 420, 'Mains', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dishoom Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dishoom Edinburgh'), 'Chicken Tikka Masala', 'Grilled chicken, creamy spiced sauce', 13.00, ARRAY['dairy']::text[], 660, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dishoom Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dishoom Edinburgh'), 'Gulab Jamun', 'Warm milk dumplings, rose syrup', 4.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dishoom Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dishoom Edinburgh'), 'Kulfi', 'Cardamom ice cream, pistachio', 4.50, ARRAY['dairy','nuts']::text[], 300, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Urban Angel') LIMIT 1), (SELECT id FROM restaurants WHERE name='Urban Angel'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Urban Angel') LIMIT 1), (SELECT id FROM restaurants WHERE name='Urban Angel'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Urban Angel') LIMIT 1), (SELECT id FROM restaurants WHERE name='Urban Angel'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Urban Angel') LIMIT 1), (SELECT id FROM restaurants WHERE name='Urban Angel'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Urban Angel') LIMIT 1), (SELECT id FROM restaurants WHERE name='Urban Angel'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Urban Angel') LIMIT 1), (SELECT id FROM restaurants WHERE name='Urban Angel'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Urban Angel') LIMIT 1), (SELECT id FROM restaurants WHERE name='Urban Angel'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Urban Angel') LIMIT 1), (SELECT id FROM restaurants WHERE name='Urban Angel'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Mussel Inn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Mussel Inn'), 'Scottish Oysters', 'Half dozen Loch Creran oysters, shallot vinegar', 14.00, ARRAY['shellfish']::text[], 120, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Mussel Inn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Mussel Inn'), 'Crab Croquettes', 'Dressed crab, lemon aioli, pickled fennel', 9.50, ARRAY['shellfish','gluten','egg']::text[], 280, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Mussel Inn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Mussel Inn'), 'Beer-Battered Haddock', 'East coast haddock, triple-cooked chips, tartare', 16.50, ARRAY['fish','gluten','egg']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Mussel Inn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Mussel Inn'), 'Whole Grilled Lemon Sole', 'Lemon sole, brown butter, capers, samphire', 24.00, ARRAY['fish','dairy']::text[], 420, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Mussel Inn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Mussel Inn'), 'Seafood Linguine', 'Prawns, mussels, squid, chilli, white wine', 18.50, ARRAY['shellfish','gluten','fish']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Mussel Inn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Mussel Inn'), 'Roast Cod Fillet', 'Cod, crushed peas, tartare, crispy potatoes', 19.00, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Mussel Inn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Mussel Inn'), 'Lemon Posset', 'Set cream, shortbread, raspberry compote', 6.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Mussel Inn') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Mussel Inn'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Baba') LIMIT 1), (SELECT id FROM restaurants WHERE name='Baba'), 'Cheese & Charcuterie Board', 'Selection of cheeses, cured meats, pickles', 14.00, ARRAY['dairy','gluten']::text[], 620, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Baba') LIMIT 1), (SELECT id FROM restaurants WHERE name='Baba'), 'Padron Peppers', 'Blistered peppers, sea salt', 5.50, ARRAY[]::text[], 180, 'Starters', ARRAY['vegetarian','vegan','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Baba') LIMIT 1), (SELECT id FROM restaurants WHERE name='Baba'), 'Burrata & Tomato', 'Creamy burrata, heritage tomato, basil', 10.50, ARRAY['dairy']::text[], 340, 'Mains', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Baba') LIMIT 1), (SELECT id FROM restaurants WHERE name='Baba'), 'Patatas Bravas', 'Crispy potatoes, spicy sauce, aioli', 6.50, ARRAY['dairy','egg']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Baba') LIMIT 1), (SELECT id FROM restaurants WHERE name='Baba'), 'Croquetas', 'Ham croquettes, aioli', 7.50, ARRAY['gluten','dairy','egg']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Baba') LIMIT 1), (SELECT id FROM restaurants WHERE name='Baba'), 'Anchovy Toast', 'Sourdough, anchovies, butter, parsley', 7.50, ARRAY['gluten','fish','dairy']::text[], 320, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Baba') LIMIT 1), (SELECT id FROM restaurants WHERE name='Baba'), 'Basque Cheesecake', 'Burnt basque cheesecake', 6.50, ARRAY['dairy','egg','gluten']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Baba') LIMIT 1), (SELECT id FROM restaurants WHERE name='Baba'), 'Chocolate Pot', 'Dark chocolate mousse, sea salt', 6.00, ARRAY['dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh'), 'Prawn Cocktail', 'Prawns, marie rose, avocado', 8.50, ARRAY['shellfish','dairy','egg']::text[], 320, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh'), 'Bone Marrow & Parsley', 'Roasted marrow, sourdough toast', 7.50, ARRAY['gluten']::text[], 420, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh'), '8oz Sirloin Steak', 'Dry-aged sirloin, chips, peppercorn sauce', 26.00, ARRAY['dairy']::text[], 820, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh'), '10oz Ribeye Steak', 'Marbled ribeye, grilled tomato, chips', 29.00, ARRAY['dairy']::text[], 920, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh'), 'Beef Burger', 'Dry-aged patty, cheddar, brioche, chips', 15.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh'), 'Roast Chicken', 'Half roast chicken, gravy, chips', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh'), 'Sticky Toffee Pudding', 'Date sponge, toffee, ice cream', 7.00, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh') LIMIT 1), (SELECT id FROM restaurants WHERE name='Hawksmoor Edinburgh'), 'Cheesecake', 'Baked vanilla cheesecake, berries', 7.00, ARRAY['gluten','dairy','egg']::text[], 460, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Dome') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Dome'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Dome') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Dome'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Dome') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Dome'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Dome') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Dome'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Dome') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Dome'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Dome') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Dome'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Dome') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Dome'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Dome') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Dome'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Badger & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Badger & Co'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Badger & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Badger & Co'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Badger & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Badger & Co'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Badger & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Badger & Co'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Badger & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Badger & Co'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Badger & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Badger & Co'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Badger & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Badger & Co'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Badger & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Badger & Co'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Rabble') LIMIT 1), (SELECT id FROM restaurants WHERE name='Rabble'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Rabble') LIMIT 1), (SELECT id FROM restaurants WHERE name='Rabble'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Rabble') LIMIT 1), (SELECT id FROM restaurants WHERE name='Rabble'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Rabble') LIMIT 1), (SELECT id FROM restaurants WHERE name='Rabble'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Rabble') LIMIT 1), (SELECT id FROM restaurants WHERE name='Rabble'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Rabble') LIMIT 1), (SELECT id FROM restaurants WHERE name='Rabble'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Rabble') LIMIT 1), (SELECT id FROM restaurants WHERE name='Rabble'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Rabble') LIMIT 1), (SELECT id FROM restaurants WHERE name='Rabble'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Queens Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Queens Arms'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Queens Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Queens Arms'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Queens Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Queens Arms'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Queens Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Queens Arms'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Queens Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Queens Arms'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Queens Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Queens Arms'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Queens Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Queens Arms'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Queens Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Queens Arms'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vinette') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vinette'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vinette') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vinette'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vinette') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vinette'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vinette') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vinette'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vinette') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vinette'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vinette') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vinette'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vinette') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vinette'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Vinette') LIMIT 1), (SELECT id FROM restaurants WHERE name='Vinette'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Lyla') LIMIT 1), (SELECT id FROM restaurants WHERE name='Lyla'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Lyla') LIMIT 1), (SELECT id FROM restaurants WHERE name='Lyla'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Lyla') LIMIT 1), (SELECT id FROM restaurants WHERE name='Lyla'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Lyla') LIMIT 1), (SELECT id FROM restaurants WHERE name='Lyla'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Lyla') LIMIT 1), (SELECT id FROM restaurants WHERE name='Lyla'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Lyla') LIMIT 1), (SELECT id FROM restaurants WHERE name='Lyla'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Lyla') LIMIT 1), (SELECT id FROM restaurants WHERE name='Lyla'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Lyla') LIMIT 1), (SELECT id FROM restaurants WHERE name='Lyla'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Witchery by the Castle') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Witchery by the Castle'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Witchery by the Castle') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Witchery by the Castle'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Witchery by the Castle') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Witchery by the Castle'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Witchery by the Castle') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Witchery by the Castle'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Witchery by the Castle') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Witchery by the Castle'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Witchery by the Castle') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Witchery by the Castle'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Witchery by the Castle') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Witchery by the Castle'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Witchery by the Castle') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Witchery by the Castle'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cannonball Restaurant & Bar'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Wedgwood the Restaurant'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Devil''s Advocate') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Devil''s Advocate'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Devil''s Advocate') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Devil''s Advocate'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Devil''s Advocate') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Devil''s Advocate'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Devil''s Advocate') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Devil''s Advocate'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Devil''s Advocate') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Devil''s Advocate'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Devil''s Advocate') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Devil''s Advocate'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Devil''s Advocate') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Devil''s Advocate'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Devil''s Advocate') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Devil''s Advocate'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Angels with Bagpipes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Angels with Bagpipes'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Angels with Bagpipes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Angels with Bagpipes'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Angels with Bagpipes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Angels with Bagpipes'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Angels with Bagpipes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Angels with Bagpipes'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Angels with Bagpipes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Angels with Bagpipes'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Angels with Bagpipes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Angels with Bagpipes'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Angels with Bagpipes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Angels with Bagpipes'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Angels with Bagpipes') LIMIT 1), (SELECT id FROM restaurants WHERE name='Angels with Bagpipes'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Makars Mash Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Makars Mash Bar'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Makars Mash Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Makars Mash Bar'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Makars Mash Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Makars Mash Bar'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Makars Mash Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Makars Mash Bar'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Makars Mash Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Makars Mash Bar'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Makars Mash Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Makars Mash Bar'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Makars Mash Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Makars Mash Bar'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Makars Mash Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Makars Mash Bar'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Copper Still') LIMIT 1), (SELECT id FROM restaurants WHERE name='Copper Still'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Copper Still') LIMIT 1), (SELECT id FROM restaurants WHERE name='Copper Still'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Copper Still') LIMIT 1), (SELECT id FROM restaurants WHERE name='Copper Still'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Copper Still') LIMIT 1), (SELECT id FROM restaurants WHERE name='Copper Still'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Copper Still') LIMIT 1), (SELECT id FROM restaurants WHERE name='Copper Still'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Copper Still') LIMIT 1), (SELECT id FROM restaurants WHERE name='Copper Still'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Copper Still') LIMIT 1), (SELECT id FROM restaurants WHERE name='Copper Still'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Copper Still') LIMIT 1), (SELECT id FROM restaurants WHERE name='Copper Still'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Luckenbooths') LIMIT 1), (SELECT id FROM restaurants WHERE name='Luckenbooths'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Luckenbooths') LIMIT 1), (SELECT id FROM restaurants WHERE name='Luckenbooths'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Luckenbooths') LIMIT 1), (SELECT id FROM restaurants WHERE name='Luckenbooths'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Luckenbooths') LIMIT 1), (SELECT id FROM restaurants WHERE name='Luckenbooths'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Luckenbooths') LIMIT 1), (SELECT id FROM restaurants WHERE name='Luckenbooths'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Luckenbooths') LIMIT 1), (SELECT id FROM restaurants WHERE name='Luckenbooths'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Luckenbooths') LIMIT 1), (SELECT id FROM restaurants WHERE name='Luckenbooths'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Luckenbooths') LIMIT 1), (SELECT id FROM restaurants WHERE name='Luckenbooths'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The World''s End') LIMIT 1), (SELECT id FROM restaurants WHERE name='The World''s End'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The World''s End') LIMIT 1), (SELECT id FROM restaurants WHERE name='The World''s End'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The World''s End') LIMIT 1), (SELECT id FROM restaurants WHERE name='The World''s End'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The World''s End') LIMIT 1), (SELECT id FROM restaurants WHERE name='The World''s End'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The World''s End') LIMIT 1), (SELECT id FROM restaurants WHERE name='The World''s End'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The World''s End') LIMIT 1), (SELECT id FROM restaurants WHERE name='The World''s End'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The World''s End') LIMIT 1), (SELECT id FROM restaurants WHERE name='The World''s End'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The World''s End') LIMIT 1), (SELECT id FROM restaurants WHERE name='The World''s End'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tolbooth Tavern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tolbooth Tavern'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tolbooth Tavern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tolbooth Tavern'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tolbooth Tavern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tolbooth Tavern'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tolbooth Tavern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tolbooth Tavern'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tolbooth Tavern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tolbooth Tavern'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tolbooth Tavern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tolbooth Tavern'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tolbooth Tavern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tolbooth Tavern'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Tolbooth Tavern') LIMIT 1), (SELECT id FROM restaurants WHERE name='Tolbooth Tavern'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Parliament Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Parliament Arms'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Parliament Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Parliament Arms'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Parliament Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Parliament Arms'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Parliament Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Parliament Arms'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Parliament Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Parliament Arms'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Parliament Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Parliament Arms'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Parliament Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Parliament Arms'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Parliament Arms') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Parliament Arms'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar'), 'Scottish Oysters', 'Half dozen Loch Creran oysters, shallot vinegar', 14.00, ARRAY['shellfish']::text[], 120, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar'), 'Crab Croquettes', 'Dressed crab, lemon aioli, pickled fennel', 9.50, ARRAY['shellfish','gluten','egg']::text[], 280, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar'), 'Beer-Battered Haddock', 'East coast haddock, triple-cooked chips, tartare', 16.50, ARRAY['fish','gluten','egg']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar'), 'Whole Grilled Lemon Sole', 'Lemon sole, brown butter, capers, samphire', 24.00, ARRAY['fish','dairy']::text[], 420, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar'), 'Seafood Linguine', 'Prawns, mussels, squid, chilli, white wine', 18.50, ARRAY['shellfish','gluten','fish']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar'), 'Roast Cod Fillet', 'Cod, crushed peas, tartare, crispy potatoes', 19.00, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar'), 'Lemon Posset', 'Set cream, shortbread, raspberry compote', 6.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='White Horse Oyster & Seafood Bar'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Piggs Wine Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Piggs Wine Bar'), 'Cheese & Charcuterie Board', 'Selection of cheeses, cured meats, pickles', 14.00, ARRAY['dairy','gluten']::text[], 620, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Piggs Wine Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Piggs Wine Bar'), 'Padron Peppers', 'Blistered peppers, sea salt', 5.50, ARRAY[]::text[], 180, 'Starters', ARRAY['vegetarian','vegan','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Piggs Wine Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Piggs Wine Bar'), 'Burrata & Tomato', 'Creamy burrata, heritage tomato, basil', 10.50, ARRAY['dairy']::text[], 340, 'Mains', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Piggs Wine Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Piggs Wine Bar'), 'Patatas Bravas', 'Crispy potatoes, spicy sauce, aioli', 6.50, ARRAY['dairy','egg']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Piggs Wine Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Piggs Wine Bar'), 'Croquetas', 'Ham croquettes, aioli', 7.50, ARRAY['gluten','dairy','egg']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Piggs Wine Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Piggs Wine Bar'), 'Anchovy Toast', 'Sourdough, anchovies, butter, parsley', 7.50, ARRAY['gluten','fish','dairy']::text[], 320, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Piggs Wine Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Piggs Wine Bar'), 'Basque Cheesecake', 'Burnt basque cheesecake', 6.50, ARRAY['dairy','egg','gluten']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Piggs Wine Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Piggs Wine Bar'), 'Chocolate Pot', 'Dark chocolate mousse, sea salt', 6.00, ARRAY['dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cask & Vine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cask & Vine'), 'Cheese & Charcuterie Board', 'Selection of cheeses, cured meats, pickles', 14.00, ARRAY['dairy','gluten']::text[], 620, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cask & Vine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cask & Vine'), 'Padron Peppers', 'Blistered peppers, sea salt', 5.50, ARRAY[]::text[], 180, 'Starters', ARRAY['vegetarian','vegan','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cask & Vine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cask & Vine'), 'Burrata & Tomato', 'Creamy burrata, heritage tomato, basil', 10.50, ARRAY['dairy']::text[], 340, 'Mains', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cask & Vine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cask & Vine'), 'Patatas Bravas', 'Crispy potatoes, spicy sauce, aioli', 6.50, ARRAY['dairy','egg']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cask & Vine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cask & Vine'), 'Croquetas', 'Ham croquettes, aioli', 7.50, ARRAY['gluten','dairy','egg']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cask & Vine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cask & Vine'), 'Anchovy Toast', 'Sourdough, anchovies, butter, parsley', 7.50, ARRAY['gluten','fish','dairy']::text[], 320, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cask & Vine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cask & Vine'), 'Basque Cheesecake', 'Burnt basque cheesecake', 6.50, ARRAY['dairy','egg','gluten']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cask & Vine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cask & Vine'), 'Chocolate Pot', 'Dark chocolate mousse, sea salt', 6.00, ARRAY['dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Howies Victoria Street') LIMIT 1), (SELECT id FROM restaurants WHERE name='Howies Victoria Street'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Howies Victoria Street') LIMIT 1), (SELECT id FROM restaurants WHERE name='Howies Victoria Street'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Howies Victoria Street') LIMIT 1), (SELECT id FROM restaurants WHERE name='Howies Victoria Street'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Howies Victoria Street') LIMIT 1), (SELECT id FROM restaurants WHERE name='Howies Victoria Street'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Howies Victoria Street') LIMIT 1), (SELECT id FROM restaurants WHERE name='Howies Victoria Street'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Howies Victoria Street') LIMIT 1), (SELECT id FROM restaurants WHERE name='Howies Victoria Street'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Howies Victoria Street') LIMIT 1), (SELECT id FROM restaurants WHERE name='Howies Victoria Street'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Howies Victoria Street') LIMIT 1), (SELECT id FROM restaurants WHERE name='Howies Victoria Street'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Oink') LIMIT 1), (SELECT id FROM restaurants WHERE name='Oink'), 'Chicken Wings', 'Six wings, hot sauce, blue cheese dip', 7.50, ARRAY['dairy','egg']::text[], 480, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Oink') LIMIT 1), (SELECT id FROM restaurants WHERE name='Oink'), 'Mac & Cheese Bites', 'Crispy mac and cheese, ranch dip', 6.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Oink') LIMIT 1), (SELECT id FROM restaurants WHERE name='Oink'), 'Classic Cheeseburger', 'Beef patty, cheddar, pickles, house sauce', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Oink') LIMIT 1), (SELECT id FROM restaurants WHERE name='Oink'), 'Bacon Double', 'Two patties, bacon, cheese, onion rings', 15.50, ARRAY['gluten','dairy','egg']::text[], 1100, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Oink') LIMIT 1), (SELECT id FROM restaurants WHERE name='Oink'), 'Buttermilk Chicken Burger', 'Fried chicken, slaw, sriracha mayo', 12.95, ARRAY['gluten','dairy','egg']::text[], 860, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Oink') LIMIT 1), (SELECT id FROM restaurants WHERE name='Oink'), 'Vegan Burger', 'Plant patty, vegan cheese, pickles', 11.95, ARRAY['gluten','soy']::text[], 640, 'Mains', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Oink') LIMIT 1), (SELECT id FROM restaurants WHERE name='Oink'), 'Salted Caramel Shake', 'Thick milkshake', 5.50, ARRAY['dairy','egg']::text[], 520, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Oink') LIMIT 1), (SELECT id FROM restaurants WHERE name='Oink'), 'Brownie Sundae', 'Brownie, ice cream, sauce', 6.00, ARRAY['gluten','dairy','egg']::text[], 560, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cold Town House') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cold Town House'), 'Garlic Focaccia', 'Rosemary, sea salt, olive oil', 5.50, ARRAY['gluten']::text[], 320, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cold Town House') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cold Town House'), 'Tomato Bruschetta', 'Sourdough, cherry tomato, basil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cold Town House') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cold Town House'), 'Margherita', 'San Marzano, mozzarella, basil', 10.50, ARRAY['gluten','dairy']::text[], 760, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cold Town House') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cold Town House'), 'Diavola', 'Spicy salami, mozzarella, chilli honey', 13.00, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cold Town House') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cold Town House'), 'Quattro Formaggi', 'Four cheeses, walnut, honey', 13.50, ARRAY['gluten','dairy','nuts']::text[], 920, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cold Town House') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cold Town House'), 'Vegetariana', 'Aubergine, courgette, peppers, olives', 12.50, ARRAY['gluten','dairy']::text[], 720, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cold Town House') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cold Town House'), 'Nutella Pizza', 'Wood-fired base, Nutella, hazelnut', 7.50, ARRAY['gluten','dairy','nuts']::text[], 620, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cold Town House') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cold Town House'), 'Tiramisu', 'Mascarpone, coffee, cocoa', 6.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Last Drop') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Last Drop'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Last Drop') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Last Drop'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Last Drop') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Last Drop'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Last Drop') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Last Drop'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Last Drop') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Last Drop'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Last Drop') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Last Drop'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Last Drop') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Last Drop'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Last Drop') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Last Drop'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mary''s Milk Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mary''s Milk Bar'), 'Sourdough Toast', 'Toasted sourdough, butter, jam', 4.50, ARRAY['gluten','dairy']::text[], 280, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mary''s Milk Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mary''s Milk Bar'), 'Cardamom Bun', 'Swedish-style cardamom bun', 3.50, ARRAY['gluten','dairy','egg']::text[], 320, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mary''s Milk Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mary''s Milk Bar'), 'Avocado Toast', 'Sourdough, smashed avocado, chilli, egg', 8.50, ARRAY['gluten','egg']::text[], 380, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mary''s Milk Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mary''s Milk Bar'), 'Breakfast Roll', 'Scottish roll, bacon, egg, brown sauce', 6.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mary''s Milk Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mary''s Milk Bar'), 'Soup & Sourdough', 'Daily soup with buttered sourdough', 7.50, ARRAY['gluten','dairy']::text[], 320, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mary''s Milk Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mary''s Milk Bar'), 'Smoked Salmon Bagel', 'Cream cheese, capers, dill', 8.00, ARRAY['gluten','dairy','fish']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mary''s Milk Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mary''s Milk Bar'), 'Cinnamon Roll', 'Iced cinnamon roll', 3.80, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mary''s Milk Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mary''s Milk Bar'), 'Lemon Tart', 'Shortcrust, lemon curd', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Petit Paris') LIMIT 1), (SELECT id FROM restaurants WHERE name='Petit Paris'), 'French Onion Soup', 'Caramelised onion, gruyere crouton', 7.50, ARRAY['gluten','dairy']::text[], 380, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Petit Paris') LIMIT 1), (SELECT id FROM restaurants WHERE name='Petit Paris'), 'Chicken Liver Parfait', 'Smooth parfait, toasted brioche, chutney', 8.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Petit Paris') LIMIT 1), (SELECT id FROM restaurants WHERE name='Petit Paris'), 'Steak Frites', 'Bavette steak, peppercorn sauce, fries', 19.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Petit Paris') LIMIT 1), (SELECT id FROM restaurants WHERE name='Petit Paris'), 'Coq au Vin', 'Braised chicken, red wine, bacon, mushrooms', 17.50, ARRAY['dairy']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Petit Paris') LIMIT 1), (SELECT id FROM restaurants WHERE name='Petit Paris'), 'Cassoulet', 'Slow-cooked beans, duck, sausage', 18.00, ARRAY['dairy']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Petit Paris') LIMIT 1), (SELECT id FROM restaurants WHERE name='Petit Paris'), 'Bouillabaisse', 'Provencal fish stew, rouille, croutons', 21.00, ARRAY['fish','shellfish','gluten','dairy']::text[], 560, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Petit Paris') LIMIT 1), (SELECT id FROM restaurants WHERE name='Petit Paris'), 'Creme Brulee', 'Vanilla custard, caramelised sugar', 6.50, ARRAY['dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Petit Paris') LIMIT 1), (SELECT id FROM restaurants WHERE name='Petit Paris'), 'Tarte Tatin', 'Caramelised apple tart, creme fraiche', 7.00, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Beehive Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Beehive Restaurant'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Beehive Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Beehive Restaurant'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Beehive Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Beehive Restaurant'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Beehive Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Beehive Restaurant'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Beehive Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Beehive Restaurant'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Beehive Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Beehive Restaurant'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Beehive Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Beehive Restaurant'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Beehive Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='Beehive Restaurant'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Montpeliers') LIMIT 1), (SELECT id FROM restaurants WHERE name='Montpeliers'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Montpeliers') LIMIT 1), (SELECT id FROM restaurants WHERE name='Montpeliers'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Montpeliers') LIMIT 1), (SELECT id FROM restaurants WHERE name='Montpeliers'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Montpeliers') LIMIT 1), (SELECT id FROM restaurants WHERE name='Montpeliers'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Montpeliers') LIMIT 1), (SELECT id FROM restaurants WHERE name='Montpeliers'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Montpeliers') LIMIT 1), (SELECT id FROM restaurants WHERE name='Montpeliers'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Montpeliers') LIMIT 1), (SELECT id FROM restaurants WHERE name='Montpeliers'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Montpeliers') LIMIT 1), (SELECT id FROM restaurants WHERE name='Montpeliers'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='McLarens on the Corner') LIMIT 1), (SELECT id FROM restaurants WHERE name='McLarens on the Corner'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='McLarens on the Corner') LIMIT 1), (SELECT id FROM restaurants WHERE name='McLarens on the Corner'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='McLarens on the Corner') LIMIT 1), (SELECT id FROM restaurants WHERE name='McLarens on the Corner'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='McLarens on the Corner') LIMIT 1), (SELECT id FROM restaurants WHERE name='McLarens on the Corner'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='McLarens on the Corner') LIMIT 1), (SELECT id FROM restaurants WHERE name='McLarens on the Corner'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='McLarens on the Corner') LIMIT 1), (SELECT id FROM restaurants WHERE name='McLarens on the Corner'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='McLarens on the Corner') LIMIT 1), (SELECT id FROM restaurants WHERE name='McLarens on the Corner'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='McLarens on the Corner') LIMIT 1), (SELECT id FROM restaurants WHERE name='McLarens on the Corner'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fin & Grape') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fin & Grape'), 'Scottish Oysters', 'Half dozen Loch Creran oysters, shallot vinegar', 14.00, ARRAY['shellfish']::text[], 120, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fin & Grape') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fin & Grape'), 'Crab Croquettes', 'Dressed crab, lemon aioli, pickled fennel', 9.50, ARRAY['shellfish','gluten','egg']::text[], 280, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fin & Grape') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fin & Grape'), 'Beer-Battered Haddock', 'East coast haddock, triple-cooked chips, tartare', 16.50, ARRAY['fish','gluten','egg']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fin & Grape') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fin & Grape'), 'Whole Grilled Lemon Sole', 'Lemon sole, brown butter, capers, samphire', 24.00, ARRAY['fish','dairy']::text[], 420, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fin & Grape') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fin & Grape'), 'Seafood Linguine', 'Prawns, mussels, squid, chilli, white wine', 18.50, ARRAY['shellfish','gluten','fish']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fin & Grape') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fin & Grape'), 'Roast Cod Fillet', 'Cod, crushed peas, tartare, crispy potatoes', 19.00, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fin & Grape') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fin & Grape'), 'Lemon Posset', 'Set cream, shortbread, raspberry compote', 6.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Fin & Grape') LIMIT 1), (SELECT id FROM restaurants WHERE name='Fin & Grape'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Three Birds') LIMIT 1), (SELECT id FROM restaurants WHERE name='Three Birds'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Three Birds') LIMIT 1), (SELECT id FROM restaurants WHERE name='Three Birds'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Three Birds') LIMIT 1), (SELECT id FROM restaurants WHERE name='Three Birds'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Three Birds') LIMIT 1), (SELECT id FROM restaurants WHERE name='Three Birds'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Three Birds') LIMIT 1), (SELECT id FROM restaurants WHERE name='Three Birds'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Three Birds') LIMIT 1), (SELECT id FROM restaurants WHERE name='Three Birds'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Three Birds') LIMIT 1), (SELECT id FROM restaurants WHERE name='Three Birds'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Three Birds') LIMIT 1), (SELECT id FROM restaurants WHERE name='Three Birds'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Grande') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Grande'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Grande') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Grande'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Grande') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Grande'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Grande') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Grande'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Grande') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Grande'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Grande') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Grande'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Grande') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Grande'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Cafe Grande') LIMIT 1), (SELECT id FROM restaurants WHERE name='Cafe Grande'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Salt Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Salt Cafe'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Salt Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Salt Cafe'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Salt Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Salt Cafe'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Salt Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Salt Cafe'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Salt Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Salt Cafe'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Salt Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Salt Cafe'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Salt Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Salt Cafe'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Salt Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Salt Cafe'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Honeycomb & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Honeycomb & Co'), 'Full Scottish Breakfast', 'Bacon, sausage, black pudding, egg, tattie scone, beans', 12.50, ARRAY['gluten','dairy','egg']::text[], 820, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Honeycomb & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Honeycomb & Co'), 'Avocado on Sourdough', 'Smashed avocado, poached eggs, chilli, seeds', 9.95, ARRAY['gluten','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Honeycomb & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Honeycomb & Co'), 'Eggs Benedict', 'Poached eggs, ham, hollandaise, muffin', 9.50, ARRAY['gluten','dairy','egg']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Honeycomb & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Honeycomb & Co'), 'Club Sandwich', 'Chicken, bacon, egg, mayo, fries', 10.50, ARRAY['gluten','dairy','egg']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Honeycomb & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Honeycomb & Co'), 'Soup & Sandwich', 'Soup of the day with a filled granary sandwich', 8.95, ARRAY['gluten','dairy']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Honeycomb & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Honeycomb & Co'), 'Sweetcorn Fritters', 'Fritters, avocado salsa, poached egg', 10.95, ARRAY['gluten','egg','dairy']::text[], 460, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Honeycomb & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Honeycomb & Co'), 'Carrot Cake', 'Spiced sponge, cream cheese icing', 4.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Honeycomb & Co') LIMIT 1), (SELECT id FROM restaurants WHERE name='Honeycomb & Co'), 'Lemon Drizzle', 'Citrus sponge, syrup', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mia Italian Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mia Italian Kitchen'), 'Bruschetta', 'Toasted sourdough, tomato, basil, garlic, olive oil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mia Italian Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mia Italian Kitchen'), 'Arancini', 'Saffron risotto balls, mozzarella, tomato dip', 7.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mia Italian Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mia Italian Kitchen'), 'Margherita Pizza', 'San Marzano tomato, fior di latte, basil', 11.00, ARRAY['gluten','dairy']::text[], 780, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mia Italian Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mia Italian Kitchen'), 'Ox Cheek Pappardelle', 'Slow-braised ox cheek, pappardelle, parmesan', 17.50, ARRAY['gluten','dairy','egg']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mia Italian Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mia Italian Kitchen'), 'Wild Mushroom Risotto', 'Arborio, porcini, parmesan, truffle', 15.50, ARRAY['dairy']::text[], 560, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mia Italian Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mia Italian Kitchen'), 'Sea Bass', 'Pan-fried bass, crushed potato, salsa verde', 19.50, ARRAY['fish']::text[], 480, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mia Italian Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mia Italian Kitchen'), 'Tiramisu', 'Coffee-soaked sponge, mascarpone, cocoa', 7.00, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Mia Italian Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Mia Italian Kitchen'), 'Panna Cotta', 'Vanilla set cream, berry compote', 6.50, ARRAY['dairy']::text[], 340, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Saffron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Saffron'), 'Vegetable Samosa', 'Spiced potato and pea, tamarind chutney', 5.50, ARRAY['gluten']::text[], 320, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Saffron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Saffron'), 'Chicken Pakora', 'Crispy spiced chicken, mint dip', 6.50, ARRAY['gluten','dairy']::text[], 380, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Saffron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Saffron'), 'Butter Chicken', 'Tandoori chicken, tomato and cream sauce', 13.50, ARRAY['dairy']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Saffron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Saffron'), 'Lamb Rogan Josh', 'Slow-cooked lamb, aromatic spices', 14.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Saffron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Saffron'), 'Chana Masala', 'Chickpeas, tomato, ginger, spices', 10.50, ARRAY[]::text[], 420, 'Mains', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Saffron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Saffron'), 'Chicken Tikka Masala', 'Grilled chicken, creamy spiced sauce', 13.00, ARRAY['dairy']::text[], 660, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Saffron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Saffron'), 'Gulab Jamun', 'Warm milk dumplings, rose syrup', 4.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Saffron') LIMIT 1), (SELECT id FROM restaurants WHERE name='Saffron'), 'Kulfi', 'Cardamom ice cream, pistachio', 4.50, ARRAY['dairy','nuts']::text[], 300, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Gurkha Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Gurkha Cafe'), 'Vegetable Samosa', 'Spiced potato and pea, tamarind chutney', 5.50, ARRAY['gluten']::text[], 320, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Gurkha Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Gurkha Cafe'), 'Chicken Pakora', 'Crispy spiced chicken, mint dip', 6.50, ARRAY['gluten','dairy']::text[], 380, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Gurkha Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Gurkha Cafe'), 'Butter Chicken', 'Tandoori chicken, tomato and cream sauce', 13.50, ARRAY['dairy']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Gurkha Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Gurkha Cafe'), 'Lamb Rogan Josh', 'Slow-cooked lamb, aromatic spices', 14.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Gurkha Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Gurkha Cafe'), 'Chana Masala', 'Chickpeas, tomato, ginger, spices', 10.50, ARRAY[]::text[], 420, 'Mains', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Gurkha Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Gurkha Cafe'), 'Chicken Tikka Masala', 'Grilled chicken, creamy spiced sauce', 13.00, ARRAY['dairy']::text[], 660, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Gurkha Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Gurkha Cafe'), 'Gulab Jamun', 'Warm milk dumplings, rose syrup', 4.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Gurkha Cafe') LIMIT 1), (SELECT id FROM restaurants WHERE name='Gurkha Cafe'), 'Kulfi', 'Cardamom ice cream, pistachio', 4.50, ARRAY['dairy','nuts']::text[], 300, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Decanter') LIMIT 1), (SELECT id FROM restaurants WHERE name='Decanter'), 'Cheese & Charcuterie Board', 'Selection of cheeses, cured meats, pickles', 14.00, ARRAY['dairy','gluten']::text[], 620, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Decanter') LIMIT 1), (SELECT id FROM restaurants WHERE name='Decanter'), 'Padron Peppers', 'Blistered peppers, sea salt', 5.50, ARRAY[]::text[], 180, 'Starters', ARRAY['vegetarian','vegan','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Decanter') LIMIT 1), (SELECT id FROM restaurants WHERE name='Decanter'), 'Burrata & Tomato', 'Creamy burrata, heritage tomato, basil', 10.50, ARRAY['dairy']::text[], 340, 'Mains', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Decanter') LIMIT 1), (SELECT id FROM restaurants WHERE name='Decanter'), 'Patatas Bravas', 'Crispy potatoes, spicy sauce, aioli', 6.50, ARRAY['dairy','egg']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Decanter') LIMIT 1), (SELECT id FROM restaurants WHERE name='Decanter'), 'Croquetas', 'Ham croquettes, aioli', 7.50, ARRAY['gluten','dairy','egg']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Decanter') LIMIT 1), (SELECT id FROM restaurants WHERE name='Decanter'), 'Anchovy Toast', 'Sourdough, anchovies, butter, parsley', 7.50, ARRAY['gluten','fish','dairy']::text[], 320, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Decanter') LIMIT 1), (SELECT id FROM restaurants WHERE name='Decanter'), 'Basque Cheesecake', 'Burnt basque cheesecake', 6.50, ARRAY['dairy','egg','gluten']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Decanter') LIMIT 1), (SELECT id FROM restaurants WHERE name='Decanter'), 'Chocolate Pot', 'Dark chocolate mousse, sea salt', 6.00, ARRAY['dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Papillo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Papillo'), 'Bruschetta', 'Toasted sourdough, tomato, basil, garlic, olive oil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Papillo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Papillo'), 'Arancini', 'Saffron risotto balls, mozzarella, tomato dip', 7.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Papillo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Papillo'), 'Margherita Pizza', 'San Marzano tomato, fior di latte, basil', 11.00, ARRAY['gluten','dairy']::text[], 780, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Papillo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Papillo'), 'Ox Cheek Pappardelle', 'Slow-braised ox cheek, pappardelle, parmesan', 17.50, ARRAY['gluten','dairy','egg']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Papillo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Papillo'), 'Wild Mushroom Risotto', 'Arborio, porcini, parmesan, truffle', 15.50, ARRAY['dairy']::text[], 560, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Papillo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Papillo'), 'Sea Bass', 'Pan-fried bass, crushed potato, salsa verde', 19.50, ARRAY['fish']::text[], 480, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Papillo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Papillo'), 'Tiramisu', 'Coffee-soaked sponge, mascarpone, cocoa', 7.00, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Papillo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Papillo'), 'Panna Cotta', 'Vanilla set cream, berry compote', 6.50, ARRAY['dairy']::text[], 340, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Pomelo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Pomelo'), 'Gyoza', 'Pan-fried pork dumplings, soy dip', 6.50, ARRAY['gluten','soy','sesame']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Pomelo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Pomelo'), 'Salt & Pepper Squid', 'Crispy squid, chilli, garlic', 7.50, ARRAY['shellfish','gluten']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Pomelo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Pomelo'), 'Pad Thai', 'Rice noodles, prawns, tamarind, peanuts', 12.50, ARRAY['shellfish','nuts','egg','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Pomelo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Pomelo'), 'Chicken Katsu Curry', 'Panko chicken, rice, katsu sauce', 13.50, ARRAY['gluten','egg','soy']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Pomelo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Pomelo'), 'Ramen', 'Rich broth, noodles, pork belly, egg', 14.00, ARRAY['gluten','egg','soy','sesame']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Pomelo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Pomelo'), 'Green Curry', 'Thai green curry, chicken, jasmine rice', 13.00, ARRAY['fish','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Pomelo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Pomelo'), 'Mochi Ice Cream', 'Assorted flavours', 5.50, ARRAY['dairy']::text[], 260, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Pomelo') LIMIT 1), (SELECT id FROM restaurants WHERE name='Pomelo'), 'Mango Sticky Rice', 'Coconut sticky rice, mango', 6.00, ARRAY[]::text[], 380, 'Desserts', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Timberyard') LIMIT 1), (SELECT id FROM restaurants WHERE name='Timberyard'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Timberyard') LIMIT 1), (SELECT id FROM restaurants WHERE name='Timberyard'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Timberyard') LIMIT 1), (SELECT id FROM restaurants WHERE name='Timberyard'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Timberyard') LIMIT 1), (SELECT id FROM restaurants WHERE name='Timberyard'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Timberyard') LIMIT 1), (SELECT id FROM restaurants WHERE name='Timberyard'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Timberyard') LIMIT 1), (SELECT id FROM restaurants WHERE name='Timberyard'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Timberyard') LIMIT 1), (SELECT id FROM restaurants WHERE name='Timberyard'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Timberyard') LIMIT 1), (SELECT id FROM restaurants WHERE name='Timberyard'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Harajuku Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Harajuku Kitchen'), 'Gyoza', 'Pan-fried pork dumplings, soy dip', 6.50, ARRAY['gluten','soy','sesame']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Harajuku Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Harajuku Kitchen'), 'Salt & Pepper Squid', 'Crispy squid, chilli, garlic', 7.50, ARRAY['shellfish','gluten']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Harajuku Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Harajuku Kitchen'), 'Pad Thai', 'Rice noodles, prawns, tamarind, peanuts', 12.50, ARRAY['shellfish','nuts','egg','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Harajuku Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Harajuku Kitchen'), 'Chicken Katsu Curry', 'Panko chicken, rice, katsu sauce', 13.50, ARRAY['gluten','egg','soy']::text[], 700, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Harajuku Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Harajuku Kitchen'), 'Ramen', 'Rich broth, noodles, pork belly, egg', 14.00, ARRAY['gluten','egg','soy','sesame']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Harajuku Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Harajuku Kitchen'), 'Green Curry', 'Thai green curry, chicken, jasmine rice', 13.00, ARRAY['fish','soy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Harajuku Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Harajuku Kitchen'), 'Mochi Ice Cream', 'Assorted flavours', 5.50, ARRAY['dairy']::text[], 260, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Harajuku Kitchen') LIMIT 1), (SELECT id FROM restaurants WHERE name='Harajuku Kitchen'), 'Mango Sticky Rice', 'Coconut sticky rice, mango', 6.00, ARRAY[]::text[], 380, 'Desserts', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Blackbird') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Blackbird'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Blackbird') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Blackbird'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Blackbird') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Blackbird'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Blackbird') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Blackbird'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Blackbird') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Blackbird'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Blackbird') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Blackbird'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Blackbird') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Blackbird'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Blackbird') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Blackbird'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bennets Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bennets Bar'), 'Cullen Skink', 'Smoked haddock chowder with crusty bread', 6.95, ARRAY['fish','dairy','gluten']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bennets Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bennets Bar'), 'Salt & Pepper Squid', 'Crispy squid, garlic mayo, lemon', 7.50, ARRAY['shellfish','gluten','egg']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bennets Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bennets Bar'), 'Fish and Chips', 'Beer-battered haddock, chips, mushy peas, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 820, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bennets Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bennets Bar'), 'Steak & Ale Pie', 'Slow-cooked beef, puff pastry, mash, gravy', 14.95, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bennets Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bennets Bar'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche, chips', 14.50, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bennets Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bennets Bar'), 'Haggis, Neeps & Tatties', 'Traditional with whisky sauce', 13.50, ARRAY['dairy']::text[], 620, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bennets Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bennets Bar'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, ice cream', 6.95, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bennets Bar') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bennets Bar'), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 450, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine'), 'Cheese & Charcuterie Board', 'Selection of cheeses, cured meats, pickles', 14.00, ARRAY['dairy','gluten']::text[], 620, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine'), 'Padron Peppers', 'Blistered peppers, sea salt', 5.50, ARRAY[]::text[], 180, 'Starters', ARRAY['vegetarian','vegan','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine'), 'Burrata & Tomato', 'Creamy burrata, heritage tomato, basil', 10.50, ARRAY['dairy']::text[], 340, 'Mains', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine'), 'Patatas Bravas', 'Crispy potatoes, spicy sauce, aioli', 6.50, ARRAY['dairy','egg']::text[], 420, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine'), 'Croquetas', 'Ham croquettes, aioli', 7.50, ARRAY['gluten','dairy','egg']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine'), 'Anchovy Toast', 'Sourdough, anchovies, butter, parsley', 7.50, ARRAY['gluten','fish','dairy']::text[], 320, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine'), 'Basque Cheesecake', 'Burnt basque cheesecake', 6.50, ARRAY['dairy','egg','gluten']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine') LIMIT 1), (SELECT id FROM restaurants WHERE name='Muna''s Ethiopian Cuisine'), 'Chocolate Pot', 'Dark chocolate mousse, sea salt', 6.00, ARRAY['dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian','gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant'), 'Scottish Oysters', 'Half dozen Loch Creran oysters, shallot vinegar', 14.00, ARRAY['shellfish']::text[], 120, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant'), 'Crab Croquettes', 'Dressed crab, lemon aioli, pickled fennel', 9.50, ARRAY['shellfish','gluten','egg']::text[], 280, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant'), 'Beer-Battered Haddock', 'East coast haddock, triple-cooked chips, tartare', 16.50, ARRAY['fish','gluten','egg']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant'), 'Whole Grilled Lemon Sole', 'Lemon sole, brown butter, capers, samphire', 24.00, ARRAY['fish','dairy']::text[], 420, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant'), 'Seafood Linguine', 'Prawns, mussels, squid, chilli, white wine', 18.50, ARRAY['shellfish','gluten','fish']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant'), 'Roast Cod Fillet', 'Cod, crushed peas, tartare, crispy potatoes', 19.00, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant'), 'Lemon Posset', 'Set cream, shortbread, raspberry compote', 6.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Esplanade Bar & Restaurant'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Shrimpwreck') LIMIT 1), (SELECT id FROM restaurants WHERE name='Shrimpwreck'), 'Scottish Oysters', 'Half dozen Loch Creran oysters, shallot vinegar', 14.00, ARRAY['shellfish']::text[], 120, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Shrimpwreck') LIMIT 1), (SELECT id FROM restaurants WHERE name='Shrimpwreck'), 'Crab Croquettes', 'Dressed crab, lemon aioli, pickled fennel', 9.50, ARRAY['shellfish','gluten','egg']::text[], 280, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Shrimpwreck') LIMIT 1), (SELECT id FROM restaurants WHERE name='Shrimpwreck'), 'Beer-Battered Haddock', 'East coast haddock, triple-cooked chips, tartare', 16.50, ARRAY['fish','gluten','egg']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Shrimpwreck') LIMIT 1), (SELECT id FROM restaurants WHERE name='Shrimpwreck'), 'Whole Grilled Lemon Sole', 'Lemon sole, brown butter, capers, samphire', 24.00, ARRAY['fish','dairy']::text[], 420, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Shrimpwreck') LIMIT 1), (SELECT id FROM restaurants WHERE name='Shrimpwreck'), 'Seafood Linguine', 'Prawns, mussels, squid, chilli, white wine', 18.50, ARRAY['shellfish','gluten','fish']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Shrimpwreck') LIMIT 1), (SELECT id FROM restaurants WHERE name='Shrimpwreck'), 'Roast Cod Fillet', 'Cod, crushed peas, tartare, crispy potatoes', 19.00, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Shrimpwreck') LIMIT 1), (SELECT id FROM restaurants WHERE name='Shrimpwreck'), 'Lemon Posset', 'Set cream, shortbread, raspberry compote', 6.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Shrimpwreck') LIMIT 1), (SELECT id FROM restaurants WHERE name='Shrimpwreck'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bross Bagels Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bross Bagels Portobello'), 'Sourdough Toast', 'Toasted sourdough, butter, jam', 4.50, ARRAY['gluten','dairy']::text[], 280, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bross Bagels Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bross Bagels Portobello'), 'Cardamom Bun', 'Swedish-style cardamom bun', 3.50, ARRAY['gluten','dairy','egg']::text[], 320, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bross Bagels Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bross Bagels Portobello'), 'Avocado Toast', 'Sourdough, smashed avocado, chilli, egg', 8.50, ARRAY['gluten','egg']::text[], 380, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bross Bagels Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bross Bagels Portobello'), 'Breakfast Roll', 'Scottish roll, bacon, egg, brown sauce', 6.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bross Bagels Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bross Bagels Portobello'), 'Soup & Sourdough', 'Daily soup with buttered sourdough', 7.50, ARRAY['gluten','dairy']::text[], 320, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bross Bagels Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bross Bagels Portobello'), 'Smoked Salmon Bagel', 'Cream cheese, capers, dill', 8.00, ARRAY['gluten','dairy','fish']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bross Bagels Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bross Bagels Portobello'), 'Cinnamon Roll', 'Iced cinnamon roll', 3.80, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Bross Bagels Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Bross Bagels Portobello'), 'Lemon Tart', 'Shortcrust, lemon curd', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Civerinos Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Civerinos Portobello'), 'Garlic Focaccia', 'Rosemary, sea salt, olive oil', 5.50, ARRAY['gluten']::text[], 320, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Civerinos Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Civerinos Portobello'), 'Tomato Bruschetta', 'Sourdough, cherry tomato, basil', 6.50, ARRAY['gluten']::text[], 260, 'Starters', ARRAY['vegetarian','vegan']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Civerinos Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Civerinos Portobello'), 'Margherita', 'San Marzano, mozzarella, basil', 10.50, ARRAY['gluten','dairy']::text[], 760, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Civerinos Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Civerinos Portobello'), 'Diavola', 'Spicy salami, mozzarella, chilli honey', 13.00, ARRAY['gluten','dairy']::text[], 880, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Civerinos Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Civerinos Portobello'), 'Quattro Formaggi', 'Four cheeses, walnut, honey', 13.50, ARRAY['gluten','dairy','nuts']::text[], 920, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Civerinos Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Civerinos Portobello'), 'Vegetariana', 'Aubergine, courgette, peppers, olives', 12.50, ARRAY['gluten','dairy']::text[], 720, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Civerinos Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Civerinos Portobello'), 'Nutella Pizza', 'Wood-fired base, Nutella, hazelnut', 7.50, ARRAY['gluten','dairy','nuts']::text[], 620, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Civerinos Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Civerinos Portobello'), 'Tiramisu', 'Mascarpone, coffee, cocoa', 6.50, ARRAY['gluten','dairy','egg']::text[], 420, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello'), 'Sourdough Toast', 'Toasted sourdough, butter, jam', 4.50, ARRAY['gluten','dairy']::text[], 280, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello'), 'Cardamom Bun', 'Swedish-style cardamom bun', 3.50, ARRAY['gluten','dairy','egg']::text[], 320, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello'), 'Avocado Toast', 'Sourdough, smashed avocado, chilli, egg', 8.50, ARRAY['gluten','egg']::text[], 380, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello'), 'Breakfast Roll', 'Scottish roll, bacon, egg, brown sauce', 6.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello'), 'Soup & Sourdough', 'Daily soup with buttered sourdough', 7.50, ARRAY['gluten','dairy']::text[], 320, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello'), 'Smoked Salmon Bagel', 'Cream cheese, capers, dill', 8.00, ARRAY['gluten','dairy','fish']::text[], 380, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello'), 'Cinnamon Roll', 'Iced cinnamon roll', 3.80, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello') LIMIT 1), (SELECT id FROM restaurants WHERE name='Twelve Triangles Portobello'), 'Lemon Tart', 'Shortcrust, lemon curd', 4.20, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dulse') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dulse'), 'Scottish Oysters', 'Half dozen Loch Creran oysters, shallot vinegar', 14.00, ARRAY['shellfish']::text[], 120, 'Starters', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dulse') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dulse'), 'Crab Croquettes', 'Dressed crab, lemon aioli, pickled fennel', 9.50, ARRAY['shellfish','gluten','egg']::text[], 280, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dulse') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dulse'), 'Beer-Battered Haddock', 'East coast haddock, triple-cooked chips, tartare', 16.50, ARRAY['fish','gluten','egg']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dulse') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dulse'), 'Whole Grilled Lemon Sole', 'Lemon sole, brown butter, capers, samphire', 24.00, ARRAY['fish','dairy']::text[], 420, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dulse') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dulse'), 'Seafood Linguine', 'Prawns, mussels, squid, chilli, white wine', 18.50, ARRAY['shellfish','gluten','fish']::text[], 640, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dulse') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dulse'), 'Roast Cod Fillet', 'Cod, crushed peas, tartare, crispy potatoes', 19.00, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dulse') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dulse'), 'Lemon Posset', 'Set cream, shortbread, raspberry compote', 6.95, ARRAY['dairy','gluten']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Dulse') LIMIT 1), (SELECT id FROM restaurants WHERE name='Dulse'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Condita') LIMIT 1), (SELECT id FROM restaurants WHERE name='Condita'), 'Cullen Skink', 'Smoked haddock, potato and leek chowder with crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Condita') LIMIT 1), (SELECT id FROM restaurants WHERE name='Condita'), 'Haggis Bon Bons', 'Crisp haggis with neeps and a whisky cream dip', 6.95, ARRAY['gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Condita') LIMIT 1), (SELECT id FROM restaurants WHERE name='Condita'), 'Ayrshire Pork Belly', 'Slow-roast belly, champ mash, cider jus, crackling', 17.50, ARRAY['dairy']::text[], 720, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Condita') LIMIT 1), (SELECT id FROM restaurants WHERE name='Condita'), 'Highland Venison Loin', 'Roast venison, neeps, black pudding, red wine jus', 26.00, ARRAY[]::text[], 640, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Condita') LIMIT 1), (SELECT id FROM restaurants WHERE name='Condita'), 'Pan-Fried Sea Trout', 'Sea trout, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Condita') LIMIT 1), (SELECT id FROM restaurants WHERE name='Condita'), 'Braised Beef Cheek', 'Slow-braised cheek, root vegetables, horseradish mash', 18.50, ARRAY['dairy']::text[], 780, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Condita') LIMIT 1), (SELECT id FROM restaurants WHERE name='Condita'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='Condita') LIMIT 1), (SELECT id FROM restaurants WHERE name='Condita'), 'Cranachan', 'Raspberries, whisky cream, toasted oats', 6.95, ARRAY['dairy','gluten']::text[], 360, 'Desserts', ARRAY['vegetarian']::text[]);

-- 7) The Menu Lab (admin-owned) — rich 12-dish menu
INSERT INTO menus (restaurant_id, upload_type, raw_menu_text) VALUES
((SELECT id FROM restaurants WHERE name='The Menu Lab'), 'text', 'STARTERS
Roast Tomato & Basil Soup - Slow-roasted tomato, basil oil, sourdough. £6.50
Garlic & Chilli Prawns - Pan-fried prawns, garlic butter, chilli, lemon. £8.90
Halloumi Fries - Crispy halloumi, honey drizzle, chilli flakes. £7.20
Cullen Skink - Smoked haddock chowder, potato, leek, crusty bread. £7.50

MAINS
Fish and Chips - Beer-battered haddock, triple-cooked chips, tartare. £15.50
Margherita Pizza - San Marzano tomato, mozzarella, fresh basil. £12.00
Chicken Katsu Curry - Panko chicken, jasmine rice, katsu sauce. £14.50
Wild Mushroom Risotto - Arborio rice, porcini, parmesan, truffle oil. £13.80
8oz Beef Burger - Chuck patty, cheddar, brioche bun, skin-on fries. £14.90
Roast Sea Trout - Sea trout fillet, samphire, new potatoes, lemon butter. £19.50

DESSERTS
Sticky Toffee Pudding - Date sponge, toffee sauce, vanilla ice cream. £6.50
Lemon Tart - Shortcrust pastry, lemon curd, creme fraiche. £6.80');

INSERT INTO menu_items (menu_id, restaurant_id, name, description, price, allergens, calories, category, tags) VALUES
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Roast Tomato & Basil Soup', 'Slow-roasted tomato, basil oil, sourdough', 6.50, ARRAY['gluten','dairy']::text[], 260, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Garlic & Chilli Prawns', 'Pan-fried prawns, garlic butter, chilli, lemon', 8.90, ARRAY['shellfish','dairy']::text[], 320, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Halloumi Fries', 'Crispy halloumi, honey drizzle, chilli flakes', 7.20, ARRAY['dairy','gluten']::text[], 410, 'Starters', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Cullen Skink', 'Smoked haddock chowder, potato, leek, crusty bread', 7.50, ARRAY['fish','gluten','dairy']::text[], 340, 'Starters', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Fish and Chips', 'Beer-battered haddock, triple-cooked chips, tartare', 15.50, ARRAY['fish','gluten','egg']::text[], 760, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Margherita Pizza', 'San Marzano tomato, mozzarella, fresh basil', 12.00, ARRAY['gluten','dairy']::text[], 820, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Chicken Katsu Curry', 'Panko chicken, jasmine rice, katsu sauce', 14.50, ARRAY['gluten','egg','soy']::text[], 680, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Wild Mushroom Risotto', 'Arborio rice, porcini, parmesan, truffle oil', 13.80, ARRAY['dairy']::text[], 540, 'Mains', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), '8oz Beef Burger', 'Chuck patty, cheddar, brioche bun, skin-on fries', 14.90, ARRAY['gluten','dairy','egg']::text[], 840, 'Mains', ARRAY[]::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Roast Sea Trout', 'Sea trout fillet, samphire, new potatoes, lemon butter', 19.50, ARRAY['fish','dairy']::text[], 520, 'Mains', ARRAY['gluten-free']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Sticky Toffee Pudding', 'Date sponge, toffee sauce, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg']::text[], 480, 'Desserts', ARRAY['vegetarian']::text[]),
((SELECT id FROM menus WHERE restaurant_id=(SELECT id FROM restaurants WHERE name='The Menu Lab') LIMIT 1), (SELECT id FROM restaurants WHERE name='The Menu Lab'), 'Lemon Tart', 'Shortcrust pastry, lemon curd, creme fraiche', 6.80, ARRAY['gluten','dairy','egg']::text[], 380, 'Desserts', ARRAY['vegetarian']::text[]);

-- 8) Synthetic customer users for behavioural demo (bcrypt hash reused)
INSERT INTO users (name, email, password_hash, role) VALUES
('Demo Diner 1', 'diner1@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer'),
('Demo Diner 2', 'diner2@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer'),
('Demo Diner 3', 'diner3@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer'),
('Demo Diner 4', 'diner4@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer'),
('Demo Diner 5', 'diner5@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer'),
('Demo Diner 6', 'diner6@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer'),
('Demo Diner 7', 'diner7@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer'),
('Demo Diner 8', 'diner8@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer'),
('Demo Diner 9', 'diner9@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer'),
('Demo Diner 10', 'diner10@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer') ON CONFLICT (email) DO NOTHING;

-- 9) Generate ~150 behavioural sessions for The Menu Lab (admin venue)
--    Arrays hold menu_items.id cast to text (column type is TEXT[]); final_choice is TEXT.
DO $$
DECLARE
  v_rest_id INTEGER;
  v_item_ids INTEGER[];
  v_user_ids INTEGER[];
  v_n_items INT;
  i INT;
  j INT;
  n_sessions INT := 150;
  n_view INT;
  n_short INT;
  n_rem INT;
  n_filt INT;
  v_viewed TEXT[];
  v_short TEXT[];
  v_rem TEXT[];
  v_filt TEXT[];
  v_final TEXT;
  v_ts TIMESTAMP;
BEGIN
  SELECT id INTO v_rest_id FROM restaurants WHERE name = 'The Menu Lab';
  SELECT array_agg(id ORDER BY id) INTO v_item_ids FROM menu_items WHERE restaurant_id = v_rest_id;
  v_n_items := array_length(v_item_ids, 1);
  SELECT array_agg(id) INTO v_user_ids FROM users WHERE email LIKE 'diner%@shortlist.test';
  -- include the seeded demo customer too
  SELECT array_append(v_user_ids, id) INTO v_user_ids FROM users WHERE email='customer@shortlist.test';
  FOR i IN 1..n_sessions LOOP
    -- viewed: 3..v_n_items random distinct items
    n_view := 3 + floor(random()* (v_n_items-2))::int;
    SELECT array_agg(v_item_ids[k]::text) INTO v_viewed FROM (
      SELECT k FROM generate_subscripts(v_item_ids,1) AS k ORDER BY random() LIMIT n_view) s;
    -- shortlisted: subset of viewed, 1..3
    n_short := 1 + floor(random()*3)::int;
    SELECT array_agg(x) INTO v_short FROM (SELECT unnest(v_viewed) AS x ORDER BY random() LIMIT n_short) s;
    -- removed: 0..2 from viewed
    n_rem := floor(random()*3)::int;
    IF n_rem > 0 THEN
      SELECT array_agg(x) INTO v_rem FROM (SELECT unnest(v_viewed) AS x ORDER BY random() LIMIT n_rem) s;
    ELSE
      v_rem := ARRAY[]::text[];
    END IF;
    -- filtered: 0..2 random items (allergen-filtered)
    n_filt := floor(random()*3)::int;
    IF n_filt > 0 THEN
      SELECT array_agg(x) INTO v_filt FROM (SELECT unnest(v_viewed) AS x ORDER BY random() LIMIT n_filt) s;
    ELSE
      v_filt := ARRAY[]::text[];
    END IF;
    -- final choice: ~70% pick from shortlist, else NULL
    IF random() < 0.7 THEN
      SELECT x INTO v_final FROM (SELECT unnest(v_short) AS x ORDER BY random() LIMIT 1) s;
    ELSE
      v_final := NULL;
    END IF;
    -- timestamp spread over last 60 days
    v_ts := now() - (floor(random()*60) || ' days')::interval - (floor(random()*1440) || ' minutes')::interval;
    INSERT INTO sessions (user_id, restaurant_id, viewed_items, allergen_filtered_items,
      manually_removed_items, shortlisted_items, final_choice, session_timestamp)
    VALUES (v_user_ids[1 + floor(random()*array_length(v_user_ids,1))::int], v_rest_id,
      v_viewed, v_filt, v_rem, v_short, v_final, v_ts);
  END LOOP;
END $$;

-- 10) Grants for app user
GRANT USAGE ON SCHEMA public TO shortlist;
GRANT ALL ON ALL TABLES IN SCHEMA public TO shortlist;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO shortlist;
GRANT SELECT, INSERT, UPDATE, DELETE ON restaurants, menus, menu_items, sessions, users TO shortlist;

COMMIT;
