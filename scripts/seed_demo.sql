-- ShortList clean seed data (matches schema.sql exactly)
-- Run on fresh DB to populate demo data
-- Idempotent: uses INSERT ... ON CONFLICT DO NOTHING

-- ============================================
-- USERS
-- ============================================
-- Admin user (restaurant_admin)
INSERT INTO users (name, email, password_hash, role) VALUES
('Admin User', 'admin@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'restaurant_admin'),
('Demo Customer', 'customer@shortlist.test', '$2a$10$8CWtTruRDaYtvSkSGpZ/3ughQsB5zqq1SZVoDG8VAaxOzB4z0W0P6', 'customer')
ON CONFLICT (email) DO NOTHING;

-- ============================================
-- RESTAURANTS
-- ============================================
INSERT INTO restaurants (name, location, owner_id) VALUES
('The Menu Lab', 'Edinburgh, UK', (SELECT id FROM users WHERE email = 'admin@shortlist.test')),
('Harbour Kitchen', 'Leith, Edinburgh', (SELECT id FROM users WHERE email = 'admin@shortlist.test')),
('Basil & Thyme', 'Stockbridge, Edinburgh', (SELECT id FROM users WHERE email = 'admin@shortlist.test'))
ON CONFLICT DO NOTHING;

-- ============================================
-- MENUS
-- ============================================
-- The Menu Lab - text upload
INSERT INTO menus (restaurant_id, upload_type, raw_menu_text, raw_url) VALUES
((SELECT id FROM restaurants WHERE name = 'The Menu Lab'), 'text',
  E'STARTERS\nSoup of the Day - Roast tomato and basil, served with sourdough bread. £6.50\nGarlic Prawns - Pan-fried prawns in garlic butter with chilli. £8.90\nHalloumi Fries - Crispy halloumi with honey drizzle. £7.20\n\nMAINS\nFish and Chips - Beer-battered haddock, triple-cooked chips, tartare sauce. £15.50\nMargherita Pizza - San Marzano tomato, mozzarella, fresh basil. £12.00\nChicken Katsu Curry - Panko chicken, jasmine rice, katsu sauce. £14.50\nMushroom Risotto - Arborio rice, porcini, parmesan, truffle oil. £13.80\nBeef Burger - 6oz patty, cheddar, brioche bun, fries. £14.90\n\nDESSERTS\nChocolate Brownie - Warm brownie, vanilla ice cream. £6.50\nLemon Tart - Shortcrust pastry, lemon curd, creme fraiche. £6.80',
  NULL
),
-- The Menu Lab - URL upload (demo)
((SELECT id FROM restaurants WHERE name = 'The Menu Lab'), 'url',
  'https://example.com/menu-lab-menu', -- demo URL
  'https://example.com/menu-lab-menu'
),
-- Harbour Kitchen - text upload
((SELECT id FROM restaurants WHERE name = 'Harbour Kitchen'), 'text',
  E'SEAFOOD STARTERS\nOysters - Fresh Scottish oysters, shallot vinegar. £12.00\nCrab Thermidor - Dressed crab in creamy sauce. £14.50\nScallops - Pan-seared with pea puree. £11.50\n\nMAIN COURSES\nLobster Thermidor - Half lobster, mustard sauce. £32.00\nSeabass - Roasted with samphire, butter sauce. £24.00\nFish Pie - Salmon, haddock, prawns, cheesy mash. £18.50\n\nDESSERTS\nSticky Toffee Pudding - Dates, toffee sauce, vanilla ice cream. £7.50\nEton Meringue - Meringue, strawberries, cream. £7.00',
  NULL
),
-- Basil & Thyme - URL upload
((SELECT id FROM restaurants WHERE name = 'Basil & Thyme'), 'url',
  'https://basilandthyme.co.uk/menu',
  'https://basilandthyme.co.uk/menu')
ON CONFLICT DO NOTHING;

-- ============================================
-- MENU ITEMS
-- ============================================
-- The Menu Lab items
INSERT INTO menu_items (menu_id, name, description, price, allergens, calories, category, tags) VALUES
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Soup of the Day', 'Roast tomato and basil, sourdough bread', 6.50, ARRAY['gluten','dairy'], 280, 'Starters', ARRAY['vegetarian']),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Garlic Prawns', 'Pan-fried prawns in garlic butter with chilli', 8.90, ARRAY['shellfish','dairy'], 320, 'Starters', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Halloumi Fries', 'Crispy halloumi with honey drizzle', 7.20, ARRAY['dairy','gluten'], 410, 'Starters', ARRAY['vegetarian']),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Fish and Chips', 'Beer-battered haddock, triple-cooked chips, tartare sauce', 15.50, ARRAY['gluten','fish','egg'], 720, 'Mains', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Margherita Pizza', 'San Marzano tomato, mozzarella, fresh basil', 12.00, ARRAY['gluten','dairy'], 890, 'Mains', ARRAY['vegetarian']),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Chicken Katsu Curry', 'Panko chicken, jasmine rice, katsu sauce', 14.50, ARRAY['gluten','egg','soy'], 650, 'Mains', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Mushroom Risotto', 'Arborio rice, porcini, parmesan, truffle oil', 13.80, ARRAY['dairy'], 540, 'Mains', ARRAY['vegetarian']),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Beef Burger', '6oz patty, cheddar, brioche bun, fries', 14.90, ARRAY['gluten','dairy','egg'], 780, 'Mains', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Chocolate Brownie', 'Warm brownie, vanilla ice cream', 6.50, ARRAY['gluten','dairy','egg'], 450, 'Desserts', ARRAY['vegetarian']),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1), 'Lemon Tart', 'Shortcrust pastry, lemon curd, creme fraiche', 6.80, ARRAY['gluten','dairy','egg'], 380, 'Desserts', ARRAY['vegetarian'])
ON CONFLICT DO NOTHING;

-- Harbour Kitchen items
INSERT INTO menu_items (menu_id, name, description, price, allergens, calories, category, tags) VALUES
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1), 'Oysters', 'Fresh Scottish oysters, shallot vinegar', 12.00, ARRAY['shellfish'], 120, 'Seafood Starters', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1), 'Crab Thermidor', 'Dressed crab in creamy sauce', 14.50, ARRAY['shellfish','dairy'], 350, 'Seafood Starters', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1), 'Scallops', 'Pan-seared with pea puree', 11.50, ARRAY['shellfish'], 220, 'Seafood Starters', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1), 'Lobster Thermidor', 'Half lobster, mustard sauce', 32.00, ARRAY['shellfish','dairy'], 550, 'Main Courses', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1), 'Seabass', 'Roasted with samphire, butter sauce', 24.00, ARRAY['fish','dairy'], 420, 'Main Courses', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1), 'Fish Pie', 'Salmon, haddock, prawns, cheesy mash', 18.50, ARRAY['fish','dairy','gluten'], 580, 'Main Courses', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1), 'Sticky Toffee Pudding', 'Dates, toffee sauce, vanilla ice cream', 7.50, ARRAY['gluten','dairy','egg'], 480, 'Desserts', ARRAY['vegetarian']),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1), 'Eton Meringue', 'Meringue, strawberries, cream', 7.00, ARRAY['dairy','egg'], 320, 'Desserts', ARRAY['vegetarian'])
ON CONFLICT DO NOTHING;

-- Basil & Thyme items (demo - will be populated from URL fetch)
INSERT INTO menu_items (menu_id, name, description, price, allergens, calories, category, tags) VALUES
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1), 'Caprese Salad', 'Buffalo mozzarella, tomatoes, basil, balsamic', 9.50, ARRAY['dairy'], 280, 'Starters', ARRAY['vegetarian']),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1), 'Pesto Pasta', 'Fresh basil pesto, pine nuts, parmesan', 13.50, ARRAY['gluten','dairy','nuts'], 580, 'Mains', ARRAY['vegetarian']),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1), 'Lamb Ragu', 'Slow-cooked lamb, rosemary, pappardelle', 17.00, ARRAY['gluten'], 620, 'Mains', ARRAY[]),
((SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1), 'Tiramisu', 'Coffee-soaked ladyfingers, mascarpone', 7.00, ARRAY['gluten','dairy','egg'], 420, 'Desserts', ARRAY['vegetarian'])
ON CONFLICT DO NOTHING;

-- ============================================
-- SESSIONS (demo behavioral data for funnel metrics)
-- ============================================
-- Session 1: Customer views items, shortlists Soup, picks Soup
INSERT INTO sessions (user_id, restaurant_id, viewed_items, allergen_filtered_items, manually_removed_items, shortlisted_items, final_choice, session_timestamp) VALUES
((SELECT id FROM users WHERE email = 'customer@shortlist.test'),
 (SELECT id FROM restaurants WHERE name = 'The Menu Lab'),
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Soup of the Day' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Garlic Prawns' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Fish and Chips' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1)
 ]::UUID[],
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Garlic Prawns' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1)
 ]::UUID[],
 ARRAY[]::UUID[],
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Soup of the Day' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1)
 ]::UUID[],
 (SELECT id FROM menu_items WHERE name = 'Soup of the Day' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1),
 now() - interval '2 hours');

-- Session 2: Another customer views all, filters prawns, shortlists burger, picks burger
INSERT INTO sessions (user_id, restaurant_id, viewed_items, allergen_filtered_items, manually_removed_items, shortlisted_items, final_choice, session_timestamp) VALUES
((SELECT id FROM users WHERE email = 'customer@shortlist.test'),
 (SELECT id FROM restaurants WHERE name = 'The Menu Lab'),
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Soup of the Day' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Fish and Chips' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Margherita Pizza' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Beef Burger' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1)
 ]::UUID[],
 ARRAY[]::UUID[],
 ARRAY[]::UUID[],
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Beef Burger' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Margherita Pizza' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1)
 ]::UUID[],
 (SELECT id FROM menu_items WHERE name = 'Beef Burger' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'The Menu Lab') AND upload_type = 'text' LIMIT 1) LIMIT 1),
 now() - interval '1 hour');

-- Session 3: Customer at Harbour Kitchen
INSERT INTO sessions (user_id, restaurant_id, viewed_items, allergen_filtered_items, manually_removed_items, shortlisted_items, final_choice, session_timestamp) VALUES
((SELECT id FROM users WHERE email = 'customer@shortlist.test'),
 (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen'),
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Oysters' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Lobster Thermidor' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Seabass' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1) LIMIT 1)
 ]::UUID[],
 ARRAY[]::UUID[],
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Oysters' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1) LIMIT 1)
 ]::UUID[],
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Lobster Thermidor' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1) LIMIT 1)
 ]::UUID[],
 (SELECT id FROM menu_items WHERE name = 'Lobster Thermidor' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Harbour Kitchen') LIMIT 1) LIMIT 1),
 now() - interval '30 minutes');

-- Session 4: Customer at Basil & Thyme
INSERT INTO sessions (user_id, restaurant_id, viewed_items, allergen_filtered_items, manually_removed_items, shortlisted_items, final_choice, session_timestamp) VALUES
((SELECT id FROM users WHERE email = 'customer@shortlist.test'),
 (SELECT id FROM restaurants WHERE name = 'Basil & Thyme'),
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Caprese Salad' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Pesto Pasta' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1) LIMIT 1),
   (SELECT id FROM menu_items WHERE name = 'Lamb Ragu' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1) LIMIT 1)
 ]::UUID[],
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Pesto Pasta' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1) LIMIT 1)
 ]::UUID[],
 ARRAY[]::UUID[],
 ARRAY[
   (SELECT id FROM menu_items WHERE name = 'Caprese Salad' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1) LIMIT 1)
 ]::UUID[],
 (SELECT id FROM menu_items WHERE name = 'Caprese Salad' AND menu_id = (SELECT id FROM menus WHERE restaurant_id = (SELECT id FROM restaurants WHERE name = 'Basil & Thyme') LIMIT 1) LIMIT 1),
 now() - interval '10 minutes');