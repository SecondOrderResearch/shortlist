#!/bin/bash
SSH="ssh -o StrictHostKeyChecking=no ubuntu@145.241.242.40"
BASE="http://127.0.0.1:3000"

LOGIN=$($SSH "curl -s -X POST $BASE/api/auth/login -H 'Content-Type: application/json' -d '{\"email\":\"admin@example.com\",\"password\":\"admin123\"}'")
TOKEN=$(echo "$LOGIN" | grep -o '"token":"[^"]*"' | sed 's/"token":"//; s/"$//')
echo "LOGIN role: $(echo "$LOGIN" | grep -o '"role":"[^"]*"')"

echo "=== /api/ping ==="; curl -s -m 5 $BASE/api/ping; echo
echo "=== /api/admin/restaurants ==="; curl -s -m 5 $BASE/api/admin/restaurants -H "Authorization: Bearer $TOKEN"; echo
echo "=== /api/admin/menus/5/items ==="; curl -s -m 5 $BASE/api/admin/menus/5/items -H "Authorization: Bearer $TOKEN" | head -c 400; echo
echo "=== /api/admin/metrics/5 ==="; curl -s -m 5 $BASE/api/admin/metrics/5 -H "Authorization: Bearer $TOKEN" | python3 -m json.tool 2>/dev/null | head -30; echo
