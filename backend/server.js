const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json({ limit: '10mb' }));

// Serve frontend static files (built in dist/)
app.use(express.static('/home/ubuntu/shortlist/dist'));

// Health check
app.get('/api/ping', (req, res) => res.json({ status: 'ok', ts: Date.now() }));

// Auth routes
app.use('/api/auth', require('./routes/auth'));

// Menu routes
app.use('/api/menus', require('./routes/menus'));

// Sessions routes
app.use('/api/sessions', require('./routes/sessions'));

// Metrics routes
const metricsRouter = require('./routes/admin');
app.use('/api/admin/metrics', metricsRouter);

// Admin routes (protected with admin middleware)
const adminAuth = require('./middleware/adminAuth');
app.use('/api/admin', adminAuth, require('./routes/admin'));

// Upload routes
app.use('/api/upload', require('./routes/upload'));
// Discover routes
app.use('/api/discover', require('./routes/discover'));
// Profile routes (handles its own JWT auth)
app.use('/api/profile', require('./routes/profile'));

// Fallback: serve index.html for non-API routes (SPA)
app.get('*', (req, res) => {
  if (!req.path.startsWith('/api')) {
    res.sendFile('/home/ubuntu/shortlist/dist/index.html');
  }
});

app.listen(PORT, () => console.log(`ShortList API listening on port ${PORT}`));
