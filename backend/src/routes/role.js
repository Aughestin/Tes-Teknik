// src/routes/role.js
const express = require('express');
const router = express.Router();
const { pool } = require('../config/db');
const auth = require('../middleware/auth');
const rbac = require('../middleware/rbac');

// GET /api/role
router.get('/', auth, rbac('Kelola Role', 'read'), async (req, res) => {
  try {
    const [rows] = await pool.execute('SELECT * FROM user_role ORDER BY id ASC');
    res.json({ success: true, data: rows });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// GET /api/role/:id/permissions
router.get('/:id/permissions', auth, rbac('Kelola Role', 'read'), async (req, res) => {
  try {
    const [role] = await pool.execute('SELECT * FROM user_role WHERE id = ?', [req.params.id]);
    if (role.length === 0) {
      return res.status(404).json({ success: false, message: 'Role tidak ditemukan.' });
    }
    const [perms] = await pool.execute(
      'SELECT * FROM role_permission WHERE id_role = ? ORDER BY modul_fitur ASC',
      [req.params.id]
    );
    res.json({ success: true, data: { role: role[0], permissions: perms } });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

module.exports = router;
