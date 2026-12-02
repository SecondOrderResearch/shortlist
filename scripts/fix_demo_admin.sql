-- Make the demo admin a restaurant_admin and give them Heron
UPDATE users SET role = 'restaurant_admin' WHERE id = 16;
UPDATE restaurants SET owner_id = 16 WHERE id = 5;

-- Verify
SELECT id, name, email, role FROM users WHERE id IN (15, 16);
SELECT id, name, owner_id FROM restaurants WHERE id IN (2, 5);
