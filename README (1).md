# Sistem Informasi Kepegawaian

Aplikasi sistem informasi kepegawaian berbasis web dengan fitur manajemen data pegawai, tunjangan transport, kelola user & role, dan log aktivitas.

## Tech Stack

| Layer | Teknologi |
|---|---|
| Frontend | Nuxt.js 3 (Vue 3) |
| Backend | Node.js + Express.js |
| Database | MariaDB / MySQL |
| Auth | JWT (JSON Web Token) |
| API Docs | Swagger / OpenAPI |

## Akun Demo

| Role | Username | Password |
|---|---|---|
| Superadmin | superadmin | Admin@1234 |
| Manager HRD | managerhrd | Manager@1234 |
| Admin HRD | adminhrd | Admin@1234 |

## Fitur

- Login dengan Username / Email / No. HP + Captcha + JWT
- Role Based Access Control (RBAC) — Superadmin, Manager HRD, Admin HRD
- Dashboard berbeda per role
- Modul Data Pegawai — CRUD, bulk select, export PDF & Excel
- Modul Tunjangan Transport — setting tarif, hitung otomatis
- Kelola User & Role
- Log Aktivitas
- Dokumentasi API (Swagger)

---

## Cara Menjalankan Project

### Yang Dibutuhkan

- Node.js LTS (v18 atau v20) — download di https://nodejs.org
- MariaDB atau MySQL
- phpMyAdmin (opsional, untuk manajemen database)

---

### 1. Clone Repository

```bash
git clone https://github.com/Aughestin/Tes-Teknik
cd nama-repo
```

---

### 2. Setup Database

**Buat database baru di MariaDB/MySQL:**
```sql
CREATE DATABASE kepegawaian CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
```

**Import file SQL:**
```bash
mysql -u root -p kepegawaian < database/kepegawaian.sql
```

Atau lewat phpMyAdmin:
1. Pilih database `kepegawaian`
2. Klik tab **Import**
3. Pilih file `database/kepegawaian.sql`
4. Klik **Go**

---

### 3. Setup Backend

```bash
cd backend
npm install
```

Buat file `.env` di folder `backend`:
```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=password_database_kamu
DB_NAME=kepegawaian

JWT_SECRET=isi_dengan_string_panjang_acak_minimal_32_karakter
JWT_EXPIRES_IN=3m

PORT=5000
FRONTEND_URL=http://localhost:3000
```

> **Catatan:** Jika database tidak menggunakan password, kosongkan nilai `DB_PASSWORD`.

Jalankan backend:
```bash
# Mode development (auto restart saat file berubah)
npm run dev

# Mode production
npm start
```

Server berjalan di: `http://localhost:5000`
Swagger docs di: `http://localhost:5000/api-docs`

---

### 4. Setup Frontend

```bash
cd frontend
npm install
```

Buat file `.env` di folder `frontend`:
```env
NUXT_PUBLIC_API_BASE=http://localhost:5000/api
```

Jalankan frontend:
```bash
npm run dev
```

Frontend berjalan di: `http://localhost:3000`

---

## Struktur Project

```
repo/
├── backend/                  # Node.js API Server
│   ├── src/
│   │   ├── config/
│   │   │   └── db.js         # Koneksi database
│   │   ├── middleware/
│   │   │   ├── auth.js       # Cek JWT token
│   │   │   ├── rbac.js       # Cek hak akses role
│   │   │   └── logger.js     # Catat log aktivitas
│   │   └── routes/
│   │       ├── auth.js       # Login, logout, captcha
│   │       ├── pegawai.js    # CRUD pegawai
│   │       ├── tunjangan.js  # Tunjangan transport
│   │       ├── user.js       # Kelola user
│   │       ├── role.js       # Kelola role
│   │       └── log.js        # Log aktivitas
│   ├── index.js              # Entry point server
│   └── package.json
│
├── frontend/                 # Nuxt.js Frontend
│   ├── app/
│   │   ├── pages/            # Halaman-halaman aplikasi
│   │   ├── components/       # Komponen UI
│   │   ├── composables/      # useApi.js, useAuth.js
│   │   ├── middleware/       # Route guard
│   │   └── features/         # Fitur per modul
│   └── nuxt.config.js
│
├── database/
│   └── kepegawaian.sql       # File SQL database
│
└── README.md
```

---

## Dokumentasi API

Swagger tersedia di: `http://localhost:5000/api-docs`

Endpoint utama:

| Method | Endpoint | Deskripsi |
|---|---|---|
| POST | `/api/auth/captcha` | Generate kode captcha |
| POST | `/api/auth/login` | Login |
| POST | `/api/auth/logout` | Logout |
| GET | `/api/pegawai` | Daftar pegawai |
| POST | `/api/pegawai` | Tambah pegawai |
| PUT | `/api/pegawai/:id` | Edit pegawai |
| DELETE | `/api/pegawai` | Hapus pegawai (bulk) |
| GET | `/api/tunjangan/setting` | Setting tunjangan |
| POST | `/api/tunjangan/setting` | Tambah setting |
| GET | `/api/tunjangan/summary` | Ringkasan tunjangan per bulan |
| GET | `/api/tunjangan/detail/:bulan/:tahun` | Detail tunjangan |
| POST | `/api/tunjangan/hitung` | Hitung tunjangan otomatis |
| GET | `/api/user` | Daftar user |
| POST | `/api/user` | Tambah user |
| GET | `/api/log` | Log aktivitas |

---

## Formula Tunjangan Transport

```
Tunjangan = base_fare × km × hari_masuk
```

**Aturan:**
- Minimal **19 hari** masuk kerja
- Jarak rumah-kantor **lebih dari 5 km**
- Jarak maksimal yang dihitung **25 km**
- Hanya **pegawai PKWTT** (tetap) yang berhak
- Pembulatan km: < 0.5 ke bawah, ≥ 0.5 ke atas

**Contoh:**
- Base fare: Rp 5.000/km
- Jarak: 12 km, Hari masuk: 22 hari
- Tunjangan = 5.000 × 12 × 22 = **Rp 1.320.000**

---

## Catatan

- Backend belum di-deploy ke server publik. Untuk mencoba fungsionalitas penuh, jalankan backend secara lokal mengikuti panduan di atas.
- Frontend telah di-deploy di Vercel: https://technicaltest-kepegawaian.vercel.app/login
