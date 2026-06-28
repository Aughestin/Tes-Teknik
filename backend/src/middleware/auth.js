// src/middleware/auth.js
// Middleware: dijalankan SEBELUM handler utama
// Tugasnya cek apakah user sudah login (punya token JWT valid)

const jwt = require('jsonwebtoken');
const { pool } = require('../config/db');

const authMiddleware = async (req, res, next) => {
  try {
    // Token dikirim lewat header: Authorization: Bearer <token>
    const authHeader = req.headers['authorization'];
    const token = authHeader && authHeader.split(' ')[1];

    if (!token) {
      return res.status(401).json({
        success: false,
        message: 'Token tidak ditemukan. Silakan login terlebih dahulu.'
      });
    }

    // Verifikasi token: valid? sudah expired?
    let decoded;
    try {
      decoded = jwt.verify(token, process.env.JWT_SECRET);
    } catch (err) {
      if (err.name === 'TokenExpiredError') {
        return res.status(401).json({
          success: false,
          message: 'Sesi telah habis. Silakan login kembali.',
          expired: true
        });
      }
      return res.status(401).json({
        success: false,
        message: 'Token tidak valid.'
      });
    }

    // Cek apakah user masih aktif di database
    const [rows] = await pool.execute(
      'SELECT id, nama, username, id_role, disabled FROM user WHERE id = ?',
      [decoded.userId]
    );

    if (rows.length === 0 || rows[0].disabled === 1) {
      return res.status(401).json({
        success: false,
        message: 'Akun tidak aktif atau tidak ditemukan.',
        expired: true
      });
    }

    // Simpan info user ke req.user agar bisa dipakai di route berikutnya
    req.user = rows[0];
    next();
  } catch (error) {
    console.error('Auth middleware error:', error);
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
};

module.exports = authMiddleware;
