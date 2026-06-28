// src/routes/log.js
const express = require('express');
const router = express.Router();
const { pool } = require('../config/db');
const auth = require('../middleware/auth');
const rbac = require('../middleware/rbac');

// GET /api/log — hanya Superadmin
router.get('/', auth, rbac('Modul Log', 'read'), async (req, res) => {
  try {
    const page = parseInt(req.query.page) || 1;
    const limit = parseInt(req.query.limit) || 20;
    const offset = (page - 1) * limit;

    const [rows] = await pool.execute(
      `SELECT a.id, a.title, a.content, a.ip, a.url, a.created_at,
              u.username, u.nama
       FROM activities a
       LEFT JOIN user u ON a.created_by = u.id
       ORDER BY a.created_at DESC
       LIMIT ? OFFSET ?`,
      [limit, offset]
    );

    const [countRows] = await pool.execute('SELECT COUNT(*) as total FROM activities');

    res.json({
      success: true,
      data: rows,
      pagination: {
        page, limit,
        total: countRows[0].total,
        totalPages: Math.ceil(countRows[0].total / limit)
      }
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

module.exports = router;
