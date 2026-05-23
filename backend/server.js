const express = require('express');
const dotenv = require('dotenv');
const cors = require('cors');
const helmet = require('helmet');
const path = require('path');

dotenv.config();

const app = express();

app.use(
  helmet({
    contentSecurityPolicy: false,
    frameguard: false,
  })
);

app.use(cors());
app.use(express.json());

// Логгер запросов
app.use((req, res, next) => {
  console.log(`📥 ${req.method} ${req.url}`);
  next();
});

// Статика
app.use('/wiring', express.static(path.join(__dirname, 'public', 'wiring')));
app.use('/images', express.static(path.join(__dirname, 'images')));
app.use('/uploads', express.static(path.join(__dirname, 'uploads')));
app.use(express.static(path.join(__dirname, 'public')));

// API
app.use('/api/auth', require('./src/routes/auth'));
app.use('/api/cars', require('./src/routes/cars'));
app.use('/api/wiring', require('./src/routes/wiring'));
app.use('/api/seller', require('./src/routes/seller'));
app.use('/api/admin', require('./src/routes/admin'));

app.get('/api/health', (req, res) => {
  res.json({ status: 'OK', message: 'Server running' });
});

// React build
const frontendBuildPath = path.join(__dirname, '..', 'frontend', 'build');
app.use(express.static(frontendBuildPath));

// Все остальные GET-запросы → React
app.get('/{*path}', (req, res) => {
  const requestPath = '/' + (req.params.path || '');
  if (requestPath.startsWith('/api') || requestPath.startsWith('/wiring') || requestPath.startsWith('/images') || requestPath.startsWith('/uploads')) {
    return res.status(404).json({ error: 'Not found' });
  }
  res.sendFile(path.join(frontendBuildPath, 'index.html'));
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`🚀 Server: http://localhost:${PORT}`);
  console.log(`📡 API: http://localhost:${PORT}/api`);
  console.log(`🔧 Editor: http://localhost:${PORT}/coord-tool.html`);
});