// src/routes/pegawai.js
// CRUD Data Pegawai

const express = require('express');
const router = express.Router();
const { body, validationResult } = require('express-validator');
const { pool } = require('../config/db');
const auth = require('../middleware/auth');
const rbac = require('../middleware/rbac');
const { logActivity } = require('../middleware/logger');
const xss = require('xss');

// Helper hitung usia dari tanggal lahir
function hitungUsia(tanggalLahir) {
  const lahir = new Date(tanggalLahir);
  const today = new Date();
  let usia = today.getFullYear() - lahir.getFullYear();
  const bulanBelum = today.getMonth() < lahir.getMonth();
  const tanggalBelum = today.getMonth() === lahir.getMonth() && today.getDate() < lahir.getDate();
  if (bulanBelum || tanggalBelum) usia--;
  return usia;
}

// ======================================================
// GET /api/pegawai
// Daftar pegawai dengan search, filter, sort, paginasi
// ======================================================
router.get('/', auth, rbac('Modul Data Pegawai', 'read'), async (req, res) => {
  try {
    const page = parseInt(req.query.page) || 1;
    const limit = parseInt(req.query.limit) || 10;
    const offset = (page - 1) * limit;
    const search = xss(req.query.search || '');

    // Hanya kolom yang aman untuk sort
    const sortByAllow = ['nip', 'nama_pegawai', 'tanggal_masuk'];
    const sortBy = sortByAllow.includes(req.query.sortBy) ? req.query.sortBy : 'nama_pegawai';
    const sortOrder = req.query.sortOrder === 'desc' ? 'DESC' : 'ASC';

    let where = 'WHERE 1=1';
    const params = [];

    if (search) {
      where += ' AND (p.nip LIKE ? OR p.nama_pegawai LIKE ?)';
      params.push(`%${search}%`, `%${search}%`);
    }
    if (req.query.status_kontrak) {
      where += ' AND p.status_kontrak = ?';
      params.push(req.query.status_kontrak);
    }
    if (req.query.status) {
      where += ' AND p.status = ?';
      params.push(req.query.status);
    }
    if (req.query.id_jabatan) {
      where += ' AND p.id_jabatan = ?';
      params.push(req.query.id_jabatan);
    }

    const sql = `
      SELECT
        p.id, p.nip, p.nama_pegawai, p.foto_pegawai,
        p.status, p.status_kontrak, p.tanggal_masuk,
        p.jarak_rumah_kantor,
        TIMESTAMPDIFF(YEAR, p.tanggal_masuk, CURDATE()) AS masa_kerja,
        jab.nama AS jabatan,
        dep.nama AS departemen
      FROM pegawai p
      LEFT JOIN master_data jab ON p.id_jabatan = jab.id
      LEFT JOIN master_data dep ON p.id_departemen = dep.id
      ${where}
      ORDER BY p.${sortBy} ${sortOrder}
      LIMIT ? OFFSET ?
    `;
    params.push(limit, offset);

    const [rows] = await pool.execute(sql, params);

    // Hitung total untuk paginasi
    const countParams = params.slice(0, -2);
    const [countRows] = await pool.execute(
      `SELECT COUNT(*) as total FROM pegawai p
       LEFT JOIN master_data jab ON p.id_jabatan = jab.id ${where}`,
      countParams
    );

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
    console.error('GET /pegawai error:', error);
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// GET /api/pegawai/:id
// Detail satu pegawai + riwayat pendidikan
// ======================================================
router.get('/:id', auth, rbac('Modul Data Pegawai', 'read'), async (req, res) => {
  try {
    const [rows] = await pool.execute(
      `SELECT p.*,
              TIMESTAMPDIFF(YEAR, p.tanggal_masuk, CURDATE()) AS masa_kerja,
              jab.nama AS jabatan,
              dep.nama AS departemen,
              w.kecamatan, w.kabupaten, w.provinsi
       FROM pegawai p
       LEFT JOIN master_data jab ON p.id_jabatan = jab.id
       LEFT JOIN master_data dep ON p.id_departemen = dep.id
       LEFT JOIN master_wilayah w ON p.id_kecamatan = w.id
       WHERE p.id = ?`,
      [req.params.id]
    );

    if (rows.length === 0) {
      return res.status(404).json({ success: false, message: 'Pegawai tidak ditemukan.' });
    }

    // Ambil riwayat pendidikan
    const [pendidikan] = await pool.execute(
      'SELECT * FROM pegawai_pendidikan WHERE id_pegawai = ? ORDER BY tahun_lulus ASC',
      [req.params.id]
    );

    res.json({ success: true, data: { ...rows[0], pendidikan } });
  } catch (error) {
    console.error('GET /pegawai/:id error:', error);
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// Aturan validasi untuk tambah & edit pegawai
const validasiPegawai = [
  body('nip').notEmpty().isNumeric().withMessage('NIP harus berupa angka.'),
  body('nama_pegawai').notEmpty().trim().withMessage('Nama pegawai wajib diisi.'),
  body('email').isEmail().withMessage('Format email tidak valid.'),
  body('nomor_hp')
    .matches(/^\+62[0-9]{8,13}$/)
    .withMessage('Format HP harus +62xxx, contoh: +6281234567890'),
  body('tanggal_lahir').isDate().withMessage('Format tanggal lahir tidak valid.'),
  body('tanggal_masuk').isDate().withMessage('Format tanggal masuk tidak valid.'),
  body('jarak_rumah_kantor')
    .isInt({ min: 1, max: 99 })
    .withMessage('Jarak rumah-kantor harus antara 1-99 km.'),
  body('status_kontrak')
    .isIn(['PKWTT', 'PKWT', 'Magang'])
    .withMessage('Status kontrak tidak valid.'),
  body('status').isIn(['Aktif', 'Nonaktif']).withMessage('Status tidak valid.'),
];

// ======================================================
// POST /api/pegawai
// Tambah pegawai baru
// ======================================================
router.post('/', auth, rbac('Modul Data Pegawai', 'create'), validasiPegawai, async (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ success: false, errors: errors.array() });
  }

  try {
    const d = req.body;

    // Hitung usia otomatis dari tanggal lahir
    const usia = hitungUsia(d.tanggal_lahir);

    const [result] = await pool.execute(
      `INSERT INTO pegawai
        (nip, nama_pegawai, email, nomor_hp, tempat_lahir, id_kecamatan,
         alamat_lengkap, jarak_rumah_kantor, tanggal_lahir, usia,
         status_kawin, jumlah_anak, tanggal_masuk, id_jabatan,
         id_departemen, status_kontrak, status, foto_pegawai)
       VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)`,
      [
        xss(d.nip), xss(d.nama_pegawai), xss(d.email), xss(d.nomor_hp),
        xss(d.tempat_lahir || ''), d.id_kecamatan || null,
        xss(d.alamat_lengkap || ''), d.jarak_rumah_kantor, d.tanggal_lahir,
        usia, d.status_kawin || 'tidak kawin', d.jumlah_anak || 0,
        d.tanggal_masuk, d.id_jabatan || null, d.id_departemen || null,
        d.status_kontrak, d.status, d.foto_pegawai || null
      ]
    );

    const newId = result.insertId;

    // Simpan riwayat pendidikan jika ada
    if (d.pendidikan && Array.isArray(d.pendidikan)) {
      for (const pend of d.pendidikan) {
        if (pend.tingkat_pendidikan && pend.nama_sekolah) {
          await pool.execute(
            `INSERT INTO pegawai_pendidikan
              (id_pegawai, tingkat_pendidikan, nama_sekolah, tahun_lulus)
             VALUES (?,?,?,?)`,
            [newId, xss(pend.tingkat_pendidikan), xss(pend.nama_sekolah), pend.tahun_lulus || null]
          );
        }
      }
    }

    await logActivity(req, 'Tambah Pegawai',
      `Menambahkan pegawai: ${d.nama_pegawai} (NIP: ${d.nip})`);

    res.status(201).json({
      success: true,
      message: 'Pegawai berhasil ditambahkan.',
      id: newId
    });
  } catch (error) {
    if (error.code === 'ER_DUP_ENTRY') {
      return res.status(409).json({ success: false, message: 'NIP atau email sudah terdaftar.' });
    }
    console.error('POST /pegawai error:', error);
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// PUT /api/pegawai/:id
// Edit pegawai
// ======================================================
router.put('/:id', auth, rbac('Modul Data Pegawai', 'update'), validasiPegawai, async (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ success: false, errors: errors.array() });
  }

  try {
    const { id } = req.params;
    const d = req.body;

    // Hitung ulang usia otomatis
    const usia = hitungUsia(d.tanggal_lahir);

    await pool.execute(
      `UPDATE pegawai SET
        nip=?, nama_pegawai=?, email=?, nomor_hp=?, tempat_lahir=?,
        id_kecamatan=?, alamat_lengkap=?, jarak_rumah_kantor=?,
        tanggal_lahir=?, usia=?, status_kawin=?, jumlah_anak=?,
        tanggal_masuk=?, id_jabatan=?, id_departemen=?,
        status_kontrak=?, status=?
       WHERE id=?`,
      [
        xss(d.nip), xss(d.nama_pegawai), xss(d.email), xss(d.nomor_hp),
        xss(d.tempat_lahir || ''), d.id_kecamatan || null,
        xss(d.alamat_lengkap || ''), d.jarak_rumah_kantor,
        d.tanggal_lahir, usia, d.status_kawin, d.jumlah_anak,
        d.tanggal_masuk, d.id_jabatan || null, d.id_departemen || null,
        d.status_kontrak, d.status, id
      ]
    );

    // Update pendidikan: hapus lama, insert baru
    await pool.execute('DELETE FROM pegawai_pendidikan WHERE id_pegawai = ?', [id]);
    if (d.pendidikan && Array.isArray(d.pendidikan)) {
      for (const pend of d.pendidikan) {
        if (pend.tingkat_pendidikan && pend.nama_sekolah) {
          await pool.execute(
            `INSERT INTO pegawai_pendidikan
              (id_pegawai, tingkat_pendidikan, nama_sekolah, tahun_lulus)
             VALUES (?,?,?,?)`,
            [id, xss(pend.tingkat_pendidikan), xss(pend.nama_sekolah), pend.tahun_lulus || null]
          );
        }
      }
    }

    await logActivity(req, 'Edit Pegawai', `Mengubah data pegawai ID: ${id}`);

    res.json({ success: true, message: 'Data pegawai berhasil diperbarui.' });
  } catch (error) {
    console.error('PUT /pegawai/:id error:', error);
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// DELETE /api/pegawai
// Hapus banyak pegawai sekaligus (bulk delete)
// Body: { ids: [1, 2, 3] }
// ======================================================
router.delete('/', auth, rbac('Modul Data Pegawai', 'delete'), async (req, res) => {
  try {
    const ids = req.body.ids;
    if (!ids || !Array.isArray(ids) || ids.length === 0) {
      return res.status(400).json({ success: false, message: 'Pilih minimal satu pegawai.' });
    }

    const placeholders = ids.map(() => '?').join(',');
    await pool.execute(`DELETE FROM pegawai WHERE id IN (${placeholders})`, ids);

    await logActivity(req, 'Hapus Pegawai',
      `Menghapus ${ids.length} pegawai. ID: ${ids.join(', ')}`);

    res.json({ success: true, message: `${ids.length} pegawai berhasil dihapus.` });
  } catch (error) {
    console.error('DELETE /pegawai error:', error);
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// PATCH /api/pegawai/status
// Ubah status banyak pegawai sekaligus (bulk update status)
// Body: { ids: [1,2,3], status: 'Nonaktif' }
// ======================================================
router.patch('/status', auth, rbac('Modul Data Pegawai', 'update'), async (req, res) => {
  try {
    const { ids, status } = req.body;
    if (!ids || !Array.isArray(ids) || ids.length === 0) {
      return res.status(400).json({ success: false, message: 'Pilih minimal satu pegawai.' });
    }
    if (!['Aktif', 'Nonaktif'].includes(status)) {
      return res.status(400).json({ success: false, message: 'Status tidak valid.' });
    }

    const placeholders = ids.map(() => '?').join(',');
    await pool.execute(
      `UPDATE pegawai SET status = ? WHERE id IN (${placeholders})`,
      [status, ...ids]
    );

    await logActivity(req, 'Ubah Status Pegawai',
      `Mengubah status ${ids.length} pegawai menjadi "${status}". ID: ${ids.join(', ')}`);

    res.json({ success: true, message: `Status ${ids.length} pegawai berhasil diubah.` });
  } catch (error) {
    console.error('PATCH /pegawai/status error:', error);
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// GET /api/pegawai/master/jabatan
// GET /api/pegawai/master/departemen
// Untuk dropdown di form
// ======================================================
router.get('/master/jabatan', auth, async (req, res) => {
  const [rows] = await pool.execute("SELECT id, nama FROM master_data WHERE tipe = 'jabatan' ORDER BY nama");
  res.json({ success: true, data: rows });
});

router.get('/master/departemen', auth, async (req, res) => {
  const [rows] = await pool.execute("SELECT id, nama FROM master_data WHERE tipe = 'departemen' ORDER BY nama");
  res.json({ success: true, data: rows });
});

// GET /api/pegawai/master/wilayah?kecamatan=bandung
// Autocomplete kecamatan
router.get('/master/wilayah', auth, async (req, res) => {
  const keyword = xss(req.query.kecamatan || '');
  if (keyword.length < 3) return res.json({ success: true, data: [] });
  const [rows] = await pool.execute(
    'SELECT id, kecamatan, kabupaten, provinsi FROM master_wilayah WHERE kecamatan LIKE ? LIMIT 15',
    [`%${keyword}%`]
  );
  res.json({ success: true, data: rows });
});

module.exports = router;
