// src/config/db.js
// Koneksi ke database MariaDB/MySQL
// Seperti mysqli_connect() di PHP

const mysql = require('mysql2/promise');
require('dotenv').config();

const pool = mysql.createPool({
  host: process.env.DB_HOST,
  port: process.env.DB_PORT,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
  waitForConnections: true,
  connectionLimit: 10,
  charset: 'utf8mb4',
});

// Fungsi test koneksi - dijalankan saat server pertama nyala
async function testConnection() {
  try {
    const conn = await pool.getConnection();
    console.log('✅ Database berhasil terhubung!');
    conn.release();
  } catch (error) {
    console.error('❌ Gagal konek database:', error.message);
    console.error('Cek kembali isi file .env (DB_USER, DB_PASSWORD, DB_NAME)');
    process.exit(1);
  }
}

module.exports = { pool, testConnection };
