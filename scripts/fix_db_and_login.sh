#!/bin/bash
# Set a known password for the shortlist postgres user and write a valid .env
SSH="ssh -o StrictHostKeyChecking=no ubuntu@145.241.242.40"
NEWPW="Shortlist2026Secure"

echo "=== SET POSTGRES PASSWORD ==="
$SSH "sudo -u postgres psql -d shortlist -c \"ALTER USER shortlist WITH PASSWORD '$NEWPW';\"" 2>&1

echo "=== WRITE VALID .env ==="
$SSH "cat > /home/ubuntu/shortlist/backend/.env << 'ENVEOF'
DATABASE_URL=postgresql://shortlist:$NEWPW@localhost:5432/shortlist
PORT=3000
JWT_SECRET=zFZKxPMJcRHKOT0eqQLQXH/MYJ4BobJp0ESXkW78ryU=
ENVEOF" 2>&1

echo "=== VERIFY .env (password hidden) ==="
$SSH "cat /home/ubuntu/shortlist/backend/.env" 2>&1

echo "=== RESTART PM2 ==="
$SSH "pm2 restart shortlist-api 2>&1 | tail -3; sleep 3; pm2 status 2>&1 | grep shortlist" 2>&1

echo "=== TEST LOGIN VIA PUBLIC IP ==="
curl -s -m 10 -X POST http://145.241.242.40:3000/api/auth/login -H 'Content-Type: application/json' -d '{"email":"admin@example.com","password":"admin123"}' 2>&1
echo