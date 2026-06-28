// src/routes/user.js
const express = require('express');
const router = express.Router();
const bcrypt = require('bcryptjs');
const { body, validationResult } = require('express-validator');
const { pool } = require('../config/db');
const auth = require('../middleware/auth');
const rbac = require('../middleware/rbac');
const { logActivity } = require('../middleware/logger');
const xss = require('xss');

// ======================================================
// GET /api/user/generate-password
// ======================================================
router.get('/generate-password', auth, async (req, res) => {
  const upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  const lower = 'abcdefghijklmnopqrstuvwxyz';
  const nums  = '0123456789';
  const sym   = '!@#$%^&*()_+-=';
  const all   = upper + lower + nums + sym;
  let pwd = '';
  pwd += upper[Math.floor(Math.random() * upper.length)];
  pwd += lower[Math.floor(Math.random() * lower.length)];
  pwd += nums[Math.floor(Math.random() * nums.length)];
  pwd += sym[Math.floor(Math.random() * sym.length)];
  for (let i = 4; i < 10; i++) {
    pwd += all[Math.floor(Math.random() * all.length)];
  }
  const result = pwd.split('').sort(() => Math.random() - 0.5).join('');
  res.json({ success: true, password: result });
});

// ======================================================
// GET /api/user/cari-pegawai?nama=budi
// ======================================================
router.get('/cari-pegawai', auth, rbac('Kelola User', 'akses'), async (req, res) => {
  try {
    const keyword = xss(req.query.nama || '');
    if (keyword.length < 2) return res.json({ success: true, data: [] });

    const [rows] = await pool.execute(
      `SELECT p.id, p.nama_pegawai, p.nip
       FROM pegawai p
       WHERE p.nama_pegawai LIKE ?
         AND p.id NOT IN (SELECT id_pegawai FROM user WHERE id_pegawai IS NOT NULL)
       LIMIT 10`,
      [`%${keyword}%`]
    );
    res.json({ success: true, data: rows });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// GET /api/user
// ======================================================
router.get('/', auth, rbac('Kelola User', 'read'), async (req, res) => {
  try {
    const [rows] = await pool.execute(
      `SELECT u.id, u.nama, u.username, u.email, u.disabled, u.last_login,
              r.nama_role, r.id AS id_role
       FROM user u
       JOIN user_role r ON u.id_role = r.id
       ORDER BY u.nama ASC`
    );
    res.json({ success: true, data: rows });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// POST /api/user
// ======================================================
router.post(
  '/',
  auth,
  rbac('Kelola User', 'create'),
  [
    body('id_pegawai').isInt().withMessage('Pilih pegawai yang valid.'),
    body('username')
      .isLength({ min: 6 })
      .matches(/^[a-z0-9]+$/)
      .withMessage('Username min 6 karakter, huruf kecil dan angka saja, tanpa spasi.'),
    body('id_role').isInt().withMessage('Pilih role yang valid.'),
    body('password').isLength({ min: 8 }).withMessage('Password minimal 8 karakter.'),
  ],
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ success: false, errors: errors.array() });
    }

    try {
      const { id_pegawai, username, id_role, password, disabled } = req.body;

      const [existing] = await pool.execute(
        'SELECT id FROM user WHERE username = ?', [xss(username)]
      );
      if (existing.length > 0) {
        return res.status(409).json({ success: false, message: 'Username sudah digunakan.' });
      }

      const [pegawai] = await pool.execute(
        'SELECT nama_pegawai, email FROM pegawai WHERE id = ?', [id_pegawai]
      );
      if (pegawai.length === 0) {
        return res.status(404).json({ success: false, message: 'Pegawai tidak ditemukan.' });
      }

      const [sudahAda] = await pool.execute(
        'SELECT id FROM user WHERE id_pegawai = ?', [id_pegawai]
      );
      if (sudahAda.length > 0) {
        return res.status(409).json({ success: false, message: 'Pegawai ini sudah memiliki akun user.' });
      }

      const password_hash = await bcrypt.hash(password, 12);

      await pool.execute(
        `INSERT INTO user (id_role, id_pegawai, username, password_hash, nama, email, disabled)
         VALUES (?,?,?,?,?,?,?)`,
        [id_role, id_pegawai, xss(username), password_hash,
         pegawai[0].nama_pegawai, pegawai[0].email, disabled ? 1 : 0]
      );

      await logActivity(req, 'Tambah User', `Menambahkan user baru: ${username}`);
      res.status(201).json({ success: true, message: 'User berhasil dibuat.' });
    } catch (error) {
      console.error('POST /user error:', error);
      res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
    }
  }
);

// ======================================================
// PUT /api/user/:id
// ======================================================
router.put('/:id', auth, rbac('Kelola User', 'update'), async (req, res) => {
  try {
    const { id } = req.params;

    if (parseInt(id) === req.user.id) {
      return res.status(403).json({
        success: false,
        message: 'Gunakan menu "My Profile" untuk mengubah data akun sendiri.'
      });
    }

    const { id_role, username, disabled } = req.body;

    if (username) {
      const [existing] = await pool.execute(
        'SELECT id FROM user WHERE username = ? AND id != ?', [xss(username), id]
      );
      if (existing.length > 0) {
        return res.status(409).json({ success: false, message: 'Username sudah digunakan.' });
      }
    }

    await pool.execute(
      'UPDATE user SET id_role=?, username=?, disabled=? WHERE id=?',
      [id_role, xss(username), disabled ? 1 : 0, id]
    );

    await logActivity(req, 'Edit User', `Mengubah data user ID: ${id}`);
    res.json({ success: true, message: 'Data user berhasil diperbarui.' });
  } catch (error) {
    console.error('PUT /user/:id error:', error);
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// DELETE /api/user/:id
// ======================================================
router.delete('/:id', auth, rbac('Kelola User', 'delete'), async (req, res) => {
  try {
    const { id } = req.params;

    if (parseInt(id) === req.user.id) {
      return res.status(403).json({ success: false, message: 'Tidak dapat menghapus akun sendiri.' });
    }

    await pool.execute('DELETE FROM user WHERE id = ?', [id]);
    await logActivity(req, 'Hapus User', `Menghapus user ID: ${id}`);
    res.json({ success: true, message: 'User berhasil dihapus.' });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

module.exports = router;