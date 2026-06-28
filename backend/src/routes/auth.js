// src/routes/auth.js
// Endpoint login, logout, captcha, dan data user aktif

const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const { body, validationResult } = require('express-validator');
const { pool } = require('../config/db');
const { logActivity } = require('../middleware/logger');
const authMiddleware = require('../middleware/auth');
const xss = require('xss');

// ======================================================
// POST /api/auth/captcha
// Generate kode captcha baru (5 karakter acak)
// ======================================================
router.post('/captcha', (req, res) => {
  const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  let code = '';
  for (let i = 0; i < 5; i++) {
    code += chars[Math.floor(Math.random() * chars.length)];
  }
  // Simpan di session sederhana: kembalikan ke frontend sebagai "token"
  // Frontend menyimpan token ini dan mengirimnya kembali saat login
  res.json({ success: true, captcha: code });
});

// ======================================================
// POST /api/auth/login
// Login dengan username/email/no.HP + password + captcha
// ======================================================
router.post(
  '/login',
  [
    body('identifier').notEmpty().withMessage('Username/Email/No. HP wajib diisi.').trim(),
    body('password').notEmpty().withMessage('Password wajib diisi.'),
    body('captcha').notEmpty().withMessage('Captcha wajib diisi.'),
    body('captchaToken').notEmpty().withMessage('Token captcha tidak valid.'),
  ],
  async (req, res) => {
    // Cek validasi input
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ success: false, errors: errors.array() });
    }

    try {
      const identifier = xss(req.body.identifier.trim());
      const password = req.body.password;
      const captcha = req.body.captcha.toUpperCase().trim();
      const captchaToken = req.body.captchaToken.toUpperCase().trim();
      const rememberMe = req.body.rememberMe === true;

      // Validasi captcha: jawaban harus sama dengan token yang digenerate
      if (captcha !== captchaToken) {
        return res.status(400).json({
          success: false,
          message: 'Kode captcha salah. Silakan coba lagi.'
        });
      }

      // Cari user berdasarkan username ATAU email ATAU no. HP
      const [rows] = await pool.execute(
        `SELECT u.id, u.nama, u.username, u.password_hash, u.id_role, u.disabled, u.email,
                p.nomor_hp
         FROM user u
         LEFT JOIN pegawai p ON u.id_pegawai = p.id
         WHERE u.username = ? OR u.email = ? OR p.nomor_hp = ?
         LIMIT 1`,
        [identifier, identifier, identifier]
      );

      // Pesan error dibuat sama (tidak bocorkan apakah username ada)
      const gagalMsg = 'Username/Email/No. HP atau password salah.';

      if (rows.length === 0) {
        return res.status(401).json({ success: false, message: gagalMsg });
      }

      const user = rows[0];

      // Cek akun aktif
      if (user.disabled === 1) {
        return res.status(401).json({
          success: false,
          message: 'Akun Anda telah dinonaktifkan. Hubungi administrator.'
        });
      }

      // Verifikasi password pakai bcrypt
      const passwordValid = await bcrypt.compare(password, user.password_hash);
      if (!passwordValid) {
        return res.status(401).json({ success: false, message: gagalMsg });
      }

      // Buat JWT token
      // rememberMe = true  → expired 7 hari
      // rememberMe = false → expired 3 menit (sesuai soal)
      const expiresIn = rememberMe ? '7d' : (process.env.JWT_EXPIRES_IN || '3m');
      const token = jwt.sign(
        { userId: user.id, role: user.id_role },
        process.env.JWT_SECRET,
        { expiresIn }
      );

      // Update last_login
      await pool.execute('UPDATE user SET last_login = NOW() WHERE id = ?', [user.id]);

      // Catat log
      req.user = user;
      await logActivity(req, 'Login', `User "${user.username}" berhasil login.`);

      res.json({
        success: true,
        message: 'Login berhasil.',
        token,
        user: {
          id: user.id,
          nama: user.nama,
          username: user.username,
          id_role: user.id_role,
        },
        // Berapa detik token akan expired (untuk countdown frontend)
        expiresIn: rememberMe ? null : 180,
      });

    } catch (error) {
      console.error('Login error:', error);
      res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
    }
  }
);

// ======================================================
// POST /api/auth/logout
// ======================================================
router.post('/logout', authMiddleware, async (req, res) => {
  try {
    await logActivity(req, 'Logout', `User "${req.user.username}" logout.`);
    // JWT stateless: frontend cukup hapus token dari storage
    res.json({ success: true, message: 'Logout berhasil.' });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// GET /api/auth/me
// Data user yang sedang login
// ======================================================
router.get('/me', authMiddleware, async (req, res) => {
  try {
    const [rows] = await pool.execute(
      `SELECT u.id, u.nama, u.username, u.email, u.id_role,
              r.nama_role,
              p.foto_pegawai, p.nomor_hp
       FROM user u
       JOIN user_role r ON u.id_role = r.id
       LEFT JOIN pegawai p ON u.id_pegawai = p.id
       WHERE u.id = ?`,
      [req.user.id]
    );
    res.json({ success: true, data: rows[0] });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

module.exports = router;
