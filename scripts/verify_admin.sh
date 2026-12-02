#!/bin/bash
SSH="ssh -o StrictHostKeyChecking=no ubuntu@145.241.242.40"
BASE="http://127.0.0.1:3001"

LOGIN=$($SSH "curl -s -X POST $BASE/api/auth/login -H 'Content-Type: application/json' -d '{\"email\":\"admin@example.com\",\"password\":\"admin123\"}'")
echo "LOGIN RESPONSE:"; echo "$LOGIN" | head -c 300; echo
TOKEN=$(echo "$LOGIN" | grep -o '"token":"[^"]*"' | sed 's/"token":"//; s/"$//')
echo "ROLE check: $(echo "$LOGIN" | grep -o '"role":"[^"]*"')"

echo "=== ADMIN RESTAURANTS ==="
$SSH "curl -s $BASE/api/admin/restaurants -H 'Authorization: Bearer $TOKEN'" | head -c 400; echo

echo "=== ADMIN MENUS for Heron (5) ==="
$SSH "curl -s $BASE/api/admin/restaurants/5/menus -H 'Authorization: Bearer $TOKEN'" | head -c 300; echo

echo "=== ADMIN ITEMS for menu 120 ==="
$SSH "curl -s $BASE/api/admin/menus/120/items -H 'Authorization: Bearer $TOKEN'" | head -c 300; echo

echo "=== ADMIN METRICS for Heron (5) ==="
$SSH "curl -s $BASE/api/admin/metrics/5 -H 'Authorization: Bearer $TOKEN'" | head -c 500; echo

echo "=== FRONTEND LOCATION ==="
$SSH "cat /home/ubuntu/shortlist/frontend/vite.config.js 2>/dev/null; echo '---vercel---'; cat /home/ubuntu/shortlist/frontend/vercel.json 2>/dev/null; echo '---dist---'; ls -la /home/ubuntu/shortlist/frontend/dist/ 2>/dev/null"
