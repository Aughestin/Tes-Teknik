// index.js
// File utama server — pertama kali dijalankan saat server start

require('dotenv').config();
const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const rateLimit = require('express-rate-limit');
const { testConnection } = require('./src/config/db');

const app = express();
const PORT = process.env.PORT || 5000;

app.listen(PORT, '0.0.0.0', () => {
  console.log(`Server backend berjalan di port ${PORT}`);
});

// ================================
// MIDDLEWARE KEAMANAN
// ================================

// Helmet: tambah security headers otomatis
app.use(helmet());

// CORS: izinkan request dari frontend saja
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:3000',
  credentials: true,
}));

// Rate limiter global: max 100 request per 15 menit per IP
app.use(rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 100,
  message: { success: false, message: 'Terlalu banyak request. Coba lagi nanti.' },
  standardHeaders: true,
  legacyHeaders: false,
}));

// Rate limiter KETAT untuk login: max 10 percobaan per 15 menit
const loginLimiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 10,
  message: { success: false, message: 'Terlalu banyak percobaan login. Tunggu 15 menit.' },
});

// Parse body JSON dari request
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true }));

// ================================
// SWAGGER DOCS
// ================================
const swaggerUi = require('swagger-ui-express');
const swaggerJsdoc = require('swagger-jsdoc');

const swaggerSpec = swaggerJsdoc({
  definition: {
    openapi: '3.0.0',
    info: {
      title: 'API Kepegawaian',
      version: '1.0.0',
      description: 'API Sistem Informasi Kepegawaian — Modul Tunjangan Transport',
    },
    servers: [{ url: `http://localhost:${PORT}` }],
    components: {
      securitySchemes: {
        bearerAuth: { type: 'http', scheme: 'bearer', bearerFormat: 'JWT' }
      }
    },
    security: [{ bearerAuth: [] }],
  },
  apis: ['./src/routes/*.js'],
});

app.use('/api-docs', swaggerUi.serve, swaggerUi.setup(swaggerSpec, {
  customSiteTitle: 'API Docs — Kepegawaian',
}));

// ================================
// ROUTES
// ================================
const authRoutes      = require('./src/routes/auth');
const pegawaiRoutes   = require('./src/routes/pegawai');
const tunjanganRoutes = require('./src/routes/tunjangan');
const userRoutes      = require('./src/routes/user');
const roleRoutes      = require('./src/routes/role');
const logRoutes       = require('./src/routes/log');

app.use('/api/auth/login', loginLimiter); // rate limit ketat untuk login
app.use('/api/auth',     authRoutes);
app.use('/api/pegawai',  pegawaiRoutes);
app.use('/api/tunjangan', tunjanganRoutes);
app.use('/api/user',     userRoutes);
app.use('/api/role',     roleRoutes);
app.use('/api/log',      logRoutes);

// ================================
// HEALTH CHECK
// ================================
app.get('/health', (req, res) => {
  res.json({ status: 'OK', timestamp: new Date().toISOString() });
});

// ================================
// 404 HANDLER
// ================================
app.use((req, res) => {
  res.status(404).json({
    success: false,
    message: `Endpoint ${req.method} ${req.path} tidak ditemukan.`
  });
});

// ================================
// ERROR HANDLER GLOBAL
// ================================
app.use((err, req, res, next) => {
  console.error('Unhandled error:', err);
  res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
});

// ================================
// START SERVER
// ================================
async function start() {
  await testConnection(); // test DB dulu sebelum server jalan
  app.listen(PORT, () => {
    console.log(`🚀 Server jalan di http://localhost:${PORT}`);
    console.log(`📚 Swagger docs: http://localhost:${PORT}/api-docs`);
    console.log(`❤️  Health check: http://localhost:${PORT}/health`);
  });
}

start();
