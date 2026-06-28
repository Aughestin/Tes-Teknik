// src/routes/tunjangan.js
// Modul Tunjangan Transport

const express = require('express');
const router = express.Router();
const { body, validationResult } = require('express-validator');
const { pool } = require('../config/db');
const auth = require('../middleware/auth');
const rbac = require('../middleware/rbac');
const { logActivity } = require('../middleware/logger');

const BULAN = ['','Januari','Februari','Maret','April','Mei','Juni',
               'Juli','Agustus','September','Oktober','November','Desember'];

// ======================================================
// GET /api/tunjangan/setting
// ======================================================
router.get('/setting', auth, rbac('Setting Tunjangan', 'read'), async (req, res) => {
  try {
    const [rows] = await pool.execute(
      'SELECT * FROM tunjangan_setting ORDER BY berlaku_mulai DESC'
    );
    res.json({ success: true, data: rows });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// POST /api/tunjangan/setting
// Tambah setting tarif baru
// ======================================================
router.post('/setting',
  auth,
  rbac('Setting Tunjangan', 'create'),
  [
    body('base_fare').isFloat({ min: 0 }).withMessage('Base fare harus angka positif.'),
    body('berlaku_mulai').isDate().withMessage('Tanggal berlaku tidak valid.'),
    body('min_km').isInt({ min: 0 }).withMessage('Min km tidak valid.'),
    body('max_km').isInt({ min: 1 }).withMessage('Max km tidak valid.'),
  ],
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ success: false, errors: errors.array() });
    }
    try {
      const { base_fare, berlaku_mulai, min_km, max_km } = req.body;

      if (parseInt(min_km) >= parseInt(max_km)) {
        return res.status(400).json({
          success: false,
          message: 'Min km harus lebih kecil dari max km.'
        });
      }

      const [result] = await pool.execute(
        'INSERT INTO tunjangan_setting (base_fare, berlaku_mulai, min_km, max_km, created_by) VALUES (?,?,?,?,?)',
        [base_fare, berlaku_mulai, min_km, max_km, req.user.id]
      );

      await logActivity(req, 'Tambah Setting Tunjangan',
        `Base fare: Rp${Number(base_fare).toLocaleString('id-ID')}/km, berlaku: ${berlaku_mulai}`);

      res.status(201).json({ success: true, message: 'Setting tunjangan berhasil disimpan.', id: result.insertId });
    } catch (error) {
      console.error('POST /tunjangan/setting error:', error);
      res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
    }
  }
);

// ======================================================
// PUT /api/tunjangan/setting/:id
// Edit setting
// ======================================================
router.put('/setting/:id', auth, rbac('Setting Tunjangan', 'update'), async (req, res) => {
  try {
    const { base_fare, berlaku_mulai, min_km, max_km } = req.body;
    await pool.execute(
      'UPDATE tunjangan_setting SET base_fare=?, berlaku_mulai=?, min_km=?, max_km=? WHERE id=?',
      [base_fare, berlaku_mulai, min_km, max_km, req.params.id]
    );
    await logActivity(req, 'Edit Setting Tunjangan', `Update setting ID: ${req.params.id}`);
    res.json({ success: true, message: 'Setting berhasil diperbarui.' });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// DELETE /api/tunjangan/setting/:id
// ======================================================
router.delete('/setting/:id', auth, rbac('Setting Tunjangan', 'delete'), async (req, res) => {
  try {
    await pool.execute('DELETE FROM tunjangan_setting WHERE id=?', [req.params.id]);
    await logActivity(req, 'Hapus Setting Tunjangan', `Hapus setting ID: ${req.params.id}`);
    res.json({ success: true, message: 'Setting berhasil dihapus.' });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// GET /api/tunjangan/summary?tahun=2025
// Ringkasan per bulan
// ======================================================
router.get('/summary', auth, rbac('Tunjangan Transport', 'read'), async (req, res) => {
  try {
    const tahun = parseInt(req.query.tahun) || new Date().getFullYear();
    const [rows] = await pool.execute(
      `SELECT bulan, tahun,
              COUNT(*) AS total_penerima,
              SUM(nominal) AS total_tunjangan
       FROM tunjangan_transport
       WHERE tahun = ?
       GROUP BY bulan, tahun
       ORDER BY bulan ASC`,
      [tahun]
    );
    const data = rows.map(r => ({
      ...r,
      nama_bulan: BULAN[r.bulan],
      total_tunjangan_formatted: `Rp ${Number(r.total_tunjangan).toLocaleString('id-ID')}`,
    }));
    res.json({ success: true, data, tahun });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// GET /api/tunjangan/detail/:bulan/:tahun
// Detail penerima tunjangan satu bulan
// ======================================================
router.get('/detail/:bulan/:tahun', auth, rbac('Tunjangan Transport', 'read'), async (req, res) => {
  try {
    const { bulan, tahun } = req.params;
    const [rows] = await pool.execute(
      `SELECT tt.id, tt.km, tt.hari_masuk, tt.nominal,
              p.nama_pegawai, p.nip
       FROM tunjangan_transport tt
       JOIN pegawai p ON tt.id_pegawai = p.id
       WHERE tt.bulan = ? AND tt.tahun = ?
       ORDER BY p.nama_pegawai ASC`,
      [bulan, tahun]
    );
    const total = rows.reduce((s, r) => s + Number(r.nominal), 0);
    res.json({
      success: true,
      data: rows,
      summary: {
        bulan: parseInt(bulan),
        nama_bulan: BULAN[parseInt(bulan)],
        tahun: parseInt(tahun),
        total_penerima: rows.length,
        total_tunjangan_formatted: `Rp ${total.toLocaleString('id-ID')}`,
      }
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
  }
});

// ======================================================
// POST /api/tunjangan/hitung
// Hitung tunjangan otomatis bulan berjalan
// Body: { bulan, tahun, data_kehadiran: [{id_pegawai, hari_masuk}] }
// ======================================================
router.post('/hitung',
  auth,
  rbac('Tunjangan Transport', 'akses'),
  [
    body('bulan').isInt({ min: 1, max: 12 }).withMessage('Bulan tidak valid.'),
    body('tahun').isInt({ min: 2000 }).withMessage('Tahun tidak valid.'),
    body('data_kehadiran').isArray({ min: 1 }).withMessage('Data kehadiran wajib diisi.'),
  ],
  async (req, res) => {
    const errors = validationResult(req);
    if (!errors.isEmpty()) {
      return res.status(400).json({ success: false, errors: errors.array() });
    }

    try {
      const { bulan, tahun, data_kehadiran } = req.body;

      // Ambil setting tarif yang berlaku untuk bulan ini
      const tglBulan = `${tahun}-${String(bulan).padStart(2,'0')}-01`;
      const [settingRows] = await pool.execute(
        `SELECT * FROM tunjangan_setting
         WHERE berlaku_mulai <= ?
         ORDER BY berlaku_mulai DESC LIMIT 1`,
        [tglBulan]
      );

      if (settingRows.length === 0) {
        return res.status(400).json({
          success: false,
          message: 'Belum ada setting tunjangan yang berlaku untuk bulan ini.'
        });
      }

      const s = settingRows[0];

      // Ambil semua pegawai PKWTT (tetap) yang aktif
      const [pegawaiList] = await pool.execute(
        `SELECT id, nama_pegawai, jarak_rumah_kantor
         FROM pegawai
         WHERE status_kontrak = 'PKWTT' AND status = 'Aktif'`
      );

      // Buat map: id_pegawai → hari_masuk
      const kehadiranMap = {};
      for (const item of data_kehadiran) {
        kehadiranMap[item.id_pegawai] = parseInt(item.hari_masuk);
      }

      const MIN_HARI = 19;
      let berhasil = 0;
      let totalNominal = 0;

      for (const pgw of pegawaiList) {
        const hari_masuk = kehadiranMap[pgw.id] || 0;

        // Aturan 1: minimal 19 hari masuk
        if (hari_masuk < MIN_HARI) continue;

        const km_asli = pgw.jarak_rumah_kantor;

        // Aturan 2: jarak harus > min_km (default 5 km)
        if (km_asli <= s.min_km) continue;

        // Aturan 3: jarak maksimal max_km (default 25 km)
        // Pembulatan: < 0.5 ke bawah, >= 0.5 ke atas
        let km = Math.min(km_asli, s.max_km);
        km = Math.round(km);

        // Hitung nominal: base_fare × km × hari_masuk
        const nominal = parseFloat(s.base_fare) * km * hari_masuk;
        totalNominal += nominal;

        // Simpan atau update jika sudah pernah dihitung bulan ini
        await pool.execute(
          `INSERT INTO tunjangan_transport
             (id_pegawai, id_setting, bulan, tahun, km, hari_masuk, nominal, created_by)
           VALUES (?,?,?,?,?,?,?,?)
           ON DUPLICATE KEY UPDATE
             id_setting=VALUES(id_setting), km=VALUES(km),
             hari_masuk=VALUES(hari_masuk), nominal=VALUES(nominal),
             updated_at=NOW()`,
          [pgw.id, s.id, bulan, tahun, km, hari_masuk, nominal, req.user.id]
        );
        berhasil++;
      }

      await logActivity(req, 'Hitung Tunjangan',
        `Hitung tunjangan ${BULAN[bulan]} ${tahun}: ${berhasil} penerima, total Rp${totalNominal.toLocaleString('id-ID')}`);

      res.json({
        success: true,
        message: `Tunjangan berhasil dihitung untuk ${berhasil} pegawai.`,
        summary: {
          total_penerima: berhasil,
          total_tunjangan_formatted: `Rp ${totalNominal.toLocaleString('id-ID')}`,
        }
      });
    } catch (error) {
      console.error('POST /tunjangan/hitung error:', error);
      res.status(500).json({ success: false, message: 'Terjadi kesalahan server.' });
    }
  }
);

module.exports = router;
