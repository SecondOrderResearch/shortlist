#!/bin/bash
BASE="http://145.241.242.40:3000"

LOGIN=$(curl -s -m 10 -X POST $BASE/api/auth/login -H 'Content-Type: application/json' -d '{"email":"admin@example.com","password":"admin123"}')
TOKEN=$(echo "$LOGIN" | grep -o '"token":"[^"]*"' | sed 's/"token":"//; s/"$//')
echo "LOGIN role: $(echo "$LOGIN" | grep -o '"role":"[^"]*"')"

echo "=== ADMIN RESTAURANTS ==="
curl -s -m 8 $BASE/api/admin/restaurants -H "Authorization: Bearer $TOKEN" | head -c 300; echo

echo "=== ADMIN METRICS Heron (5) ==="
curl -s -m 8 $BASE/api/admin/metrics/5 -H "Authorization: Bearer $TOKEN" | head -c 400; echo

echo "=== FRONTEND ROOT ==="
curl -s -m 8 $BASE/ | grep -o '<title>[^<]*</title>'

echo "=== FRONTEND /admin route (SPA) ==="
curl -s -m 8 $BASE/admin | grep -o '<title>[^<]*</title>'

echo "=== FRONTEND /login route (SPA) ==="
curl -s -m 8 $BASE/login | grep -o '<title>[^<]*</title>'
