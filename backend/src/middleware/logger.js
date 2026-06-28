// src/middleware/logger.js
// Catat setiap aktivitas user ke tabel activities

const { pool } = require('../config/db');

async function logActivity(req, title, content) {
  try {
    const userId = req.user ? req.user.id : null;
    const ua = req.headers['user-agent'] || '';
    const ip = req.ip || '';

    await pool.execute(
      `INSERT INTO activities (title, content, ua, ip, url, created_at, updated_at, created_by, updated_by)
       VALUES (?, ?, ?, ?, ?, NOW(), NOW(), ?, ?)`,
      [title, content, ua, ip, req.originalUrl, userId, userId]
    );
  } catch (error) {
    // Kalau log gagal jangan crash server, cukup print
    console.error('Gagal mencatat log:', error.message);
  }
}

module.exports = { logActivity };
