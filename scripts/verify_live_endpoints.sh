#!/bin/bash
# Test all live endpoints end-to-end
SSH="ssh -o StrictHostKeyChecking=no ubuntu@145.241.242.40"
BASE="http://127.0.0.1:3001"

echo "=== PING ==="
$SSH "curl -s $BASE/api/ping"; echo

echo "=== DISCOVER SEARCH (Heron) ==="
$SSH "curl -s \"$BASE/api/discover?q=Heron\"" | head -c 300; echo

echo "=== DISCOVER LOCATION (55.9539, -3.1995) ==="
$SSH "curl -s \"$BASE/api/discover?lat=55.953893&lng=-3.199535\"" | head -c 400; echo

echo "=== DISCOVER MENUS for Heron (id=5) ==="
$SSH "curl -s \"$BASE/api/discover/5/menus\"" | head -c 400; echo

echo "=== MENU ITEMS for menu_id=120 ==="
$SSH "curl -s \"$BASE/api/menus/120/items\"" | head -c 400; echo

echo "=== REGISTER ADMIN USER ==="
$SSH "curl -s -X POST $BASE/api/auth/register -H 'Content-Type: application/json' -d '{\"name\":\"Demo Admin\",\"email\":\"admin@example.com\",\"password\":\"admin123\",\"role\":\"customer\"}'" | head -c 200; echo

echo "=== LOGIN DEMO USER ==="
LOGIN=$($SSH "curl -s -X POST $BASE/api/auth/login -H 'Content-Type: application/json' -d '{\"email\":\"demo@example.com\",\"password\":\"demo123\"}'")
echo "$LOGIN" | head -c 120; echo
TOKEN=$(echo "$LOGIN" | grep -o '"token":"[^"]*"' | sed 's/"token":"//; s/"$//')
echo "TOKEN=$TOKEN"

echo "=== GET PREFERENCES (auth) ==="
$SSH "curl -s \"$BASE/api/profile/preferences\" -H \"Authorization: Bearer $TOKEN\""; echo

echo "=== PUT PREFERENCES ==="
$SSH "curl -s -X PUT $BASE/api/profile/preferences -H 'Content-Type: application/json' -H \"Authorization: Bearer $TOKEN\" -d '{\"allergens\":[\"gluten\",\"shellfish\"],\"dislikes\":[\"cilantro\"],\"dietary\":[\"vegetarian\"]}'"; echo

echo "=== GET PREFERENCES AFTER ==="
$SSH "curl -s \"$BASE/api/profile/preferences\" -H \"Authorization: Bearer $TOKEN\""; echo

echo "=== GET HISTORY ==="
$SSH "curl -s \"$BASE/api/profile/history\" -H \"Authorization: Bearer $TOKEN\"" | head -c 300; echo

echo "=== ADMIN METRICS for Heron (id=5) ==="
$SSH "curl -s \"$BASE/api/admin/restaurants\"" | head -c 300; echo

echo "=== DB VERIFY ==="
ssh -o StrictHostKeyChecking=no ubuntu@145.241.242.40 "sudo -u postgres psql -d shortlist -t -c \"SELECT 'restaurants:', count(*) FROM restaurants UNION ALL SELECT 'menus:', count(*) FROM menus UNION ALL SELECT 'menu_items:', count(*) FROM menu_items UNION ALL SELECT 'heron_items:', count(*) FROM menu_items WHERE restaurant_id=5 UNION ALL SELECT 'heron_sessions:', count(*) FROM sessions WHERE restaurant_id=5 UNION ALL SELECT 'users:', count(*) FROM users;\"" 2>&1
