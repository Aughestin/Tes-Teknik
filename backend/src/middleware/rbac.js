// src/middleware/rbac.js
// RBAC = Role Based Access Control
// Cek apakah role user boleh akses modul tertentu
// Selalu dipakai SETELAH auth.js

const { pool } = require('../config/db');

/**
 * Contoh pakai di route:
 * router.get('/', auth, rbac('Modul Data Pegawai', 'read'), handler)
 *
 * Nilai aksi yang valid: 'akses', 'create', 'read', 'update', 'delete'
 */
const rbac = (modulFitur, aksi) => {
  return async (req, res, next) => {
    try {
      const idRole = req.user.id_role;

      // Ambil permission dari database
      const [rows] = await pool.execute(
        'SELECT * FROM role_permission WHERE id_role = ? AND modul_fitur = ?',
        [idRole, modulFitur]
      );

      if (rows.length === 0) {
        return res.status(403).json({
          success: false,
          message: 'Anda tidak memiliki akses ke modul ini.'
        });
      }

      const perm = rows[0];

      // Cek tiap jenis aksi
      if (aksi === 'akses' && perm.akses !== 1) {
        return res.status(403).json({ success: false, message: 'Akses ditolak.' });
      }
      if (aksi === 'create' && perm.create !== 1) {
        return res.status(403).json({ success: false, message: 'Anda tidak berhak menambah data.' });
      }
      if (aksi === 'read' && perm.read === 'No') {
        return res.status(403).json({ success: false, message: 'Anda tidak berhak melihat data ini.' });
      }
      if (aksi === 'update' && perm.update === 'No') {
        return res.status(403).json({ success: false, message: 'Anda tidak berhak mengubah data.' });
      }
      if (aksi === 'delete' && perm.delete === 'No') {
        return res.status(403).json({ success: false, message: 'Anda tidak berhak menghapus data.' });
      }

      // Simpan info permission agar bisa dipakai handler
      req.permission = perm;
      next();
    } catch (error) {
      console.error('RBAC error:', error);
      res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
    }
  };
};

module.exports = rbac;
