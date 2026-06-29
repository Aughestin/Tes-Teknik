<template>
  <div class="row g-3">
    <!-- Alert error -->
    <div class="col-12" v-if="errorMsg">
      <div class="alert alert-danger">{{ errorMsg }}</div>
    </div>

    <!-- DATA DIRI -->
    <div class="col-lg-6">
      <div class="card">
        <div class="card-header">
          <h3 class="card-title">Data Diri</h3>
        </div>
        <div class="card-body">
          <div class="row g-4">
            <div class="col-12">
              <div class="row align-items-center">
                <div class="col-auto">
                  <div class="rounded-circle bg-primary d-flex align-items-center justify-content-center text-white" style="width:100px;height:100px;font-size:2rem;">
                    {{ form.nama_pegawai?.charAt(0) || '?' }}
                  </div>
                </div>
                <div class="col">
                  <div class="mb-4">
                    <label class="form-label">NIP <span class="text-danger">*</span></label>
                    <input v-model="form.nip" type="number" min="0" class="form-control" :class="{'is-invalid': errors.nip}" />
                    <div class="invalid-feedback">{{ errors.nip }}</div>
                  </div>
                  <div>
                    <label class="form-label">Nama Lengkap <span class="text-danger">*</span></label>
                    <input v-model="form.nama_pegawai" type="text" class="form-control" :class="{'is-invalid': errors.nama_pegawai}" />
                    <div class="invalid-feedback">{{ errors.nama_pegawai }}</div>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-md-6">
              <label class="form-label">Email <span class="text-danger">*</span></label>
              <input v-model="form.email" type="email" class="form-control" :class="{'is-invalid': errors.email}" />
              <div class="invalid-feedback">{{ errors.email }}</div>
            </div>

            <div class="col-md-6">
              <label class="form-label">Nomor HP <span class="text-danger">*</span></label>
              <input v-model="form.nomor_hp" type="text" class="form-control" placeholder="+6281234567890" :class="{'is-invalid': errors.nomor_hp}" />
              <div class="invalid-feedback">{{ errors.nomor_hp }}</div>
            </div>

            <div class="col-md-5">
              <label class="form-label">Tempat Lahir</label>
              <input v-model="form.tempat_lahir" type="text" class="form-control" />
            </div>

            <div class="col-md-5">
              <label class="form-label">Tanggal Lahir <span class="text-danger">*</span></label>
              <input v-model="form.tanggal_lahir" type="date" class="form-control" @change="hitungUsia" />
            </div>

            <div class="col-md-2">
              <label class="form-label">Usia</label>
              <input :value="usia" type="number" class="form-control" readonly />
            </div>

            <!-- Jenis Kelamin -->
            <div class="col-md-6">
              <div class="form-label">Jenis Kelamin <span class="text-danger">*</span></div>
              <label class="form-check form-check-inline">
                <input v-model="form.jenis_kelamin" class="form-check-input" type="radio" value="L" />
                <span class="form-check-label">Laki-laki</span>
              </label>
              <label class="form-check form-check-inline">
                <input v-model="form.jenis_kelamin" class="form-check-input" type="radio" value="P" />
                <span class="form-check-label">Perempuan</span>
              </label>
            </div>

            <!-- Pendidikan Dinamis -->
            <div class="col-12">
              <div class="card">
                <div class="card-body">
                  <label class="form-label">Riwayat Pendidikan</label>
                  <table class="table table-borderless align-middle">
                    <thead>
                      <tr>
                        <th class="py-0">Jenjang</th>
                        <th class="py-0">Nama Sekolah / PT</th>
                        <th class="py-0">Tahun Lulus</th>
                        <th class="py-0"></th>
                      </tr>
                    </thead>
                    <tbody>
                      <tr v-for="(pend, idx) in form.pendidikan" :key="idx">
                        <td>
                          <select v-model="pend.tingkat_pendidikan" class="form-select">
                            <option value="">Pilih</option>
                            <option value="SD">SD</option>
                            <option value="SMP">SMP</option>
                            <option value="SMA/SMK">SMA/SMK</option>
                            <option value="D3">D3</option>
                            <option value="S1">S1</option>
                            <option value="S2">S2</option>
                            <option value="S3">S3</option>
                          </select>
                        </td>
                        <td>
                          <input v-model="pend.nama_sekolah" type="text" class="form-control" />
                        </td>
                        <td>
                          <input v-model="pend.tahun_lulus" type="number" class="form-control" placeholder="2020" />
                        </td>
                        <td>
                          <button type="button" class="btn btn-sm btn-outline-danger" @click="hapusPendidikan(idx)">✕</button>
                        </td>
                      </tr>
                    </tbody>
                  </table>
                  <div class="text-center">
                    <button type="button" class="btn btn-primary btn-sm" @click="tambahPendidikan">+ Tambah Pendidikan</button>
                  </div>
                </div>
              </div>
            </div>

            <div class="col-12">
              <label class="form-label">Alamat Lengkap</label>
              <textarea v-model="form.alamat_lengkap" class="form-control" rows="3"></textarea>
            </div>

            <!-- Autocomplete Kecamatan -->
            <div class="col-md-4">
              <label class="form-label">Kecamatan</label>
              <input v-model="searchKecamatan" type="text" class="form-control" placeholder="Ketik kecamatan..." @input="cariKecamatan" />
              <div v-if="kecamatanList.length > 0" class="list-group position-absolute" style="z-index:999;width:200px;">
                <button v-for="k in kecamatanList" :key="k.id" type="button" class="list-group-item list-group-item-action" @click="pilihKecamatan(k)">
                  {{ k.kecamatan }}, {{ k.kabupaten }}
                </button>
              </div>
            </div>

            <div class="col-md-4">
              <label class="form-label">Kabupaten</label>
              <input v-model="form.kabupaten" type="text" class="form-control" readonly />
            </div>

            <div class="col-md-4">
              <label class="form-label">Provinsi</label>
              <input v-model="form.provinsi" type="text" class="form-control" readonly />
            </div>

            <div class="col-md-6">
              <div class="form-label">Status Pernikahan</div>
              <label class="form-check">
                <input v-model="form.status_kawin" class="form-check-input" type="radio" value="tidak kawin" />
                <span class="form-check-label">Belum Menikah</span>
              </label>
              <label class="form-check">
                <input v-model="form.status_kawin" class="form-check-input" type="radio" value="kawin" />
                <span class="form-check-label">Menikah</span>
              </label>
            </div>

            <div class="col-md-6">
              <label class="form-label">Jumlah Anak</label>
              <input v-model="form.jumlah_anak" type="number" min="0" class="form-control" />
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- DATA KEPEGAWAIAN -->
    <div class="col-lg-6">
      <div class="card">
        <div class="card-header">
          <h3 class="card-title">Data Kepegawaian</h3>
        </div>
        <div class="card-body">
          <div class="row g-4">
            <div class="col-12">
              <label class="form-label">Tanggal Masuk <span class="text-danger">*</span></label>
              <input v-model="form.tanggal_masuk" type="date" class="form-control" />
            </div>

            <div class="col-md-6">
              <label class="form-label">Jabatan</label>
              <select v-model="form.id_jabatan" class="form-select">
                <option value="">Pilih jabatan</option>
                <option v-for="j in jabatanList" :key="j.id" :value="j.id">{{ j.nama }}</option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">Departemen</label>
              <select v-model="form.id_departemen" class="form-select">
                <option value="">Pilih departemen</option>
                <option v-for="d in departemenList" :key="d.id" :value="d.id">{{ d.nama }}</option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">Status Kontrak <span class="text-danger">*</span></label>
              <select v-model="form.status_kontrak" class="form-select">
                <option value="">Pilih status</option>
                <option value="PKWTT">PKWTT (Tetap)</option>
                <option value="PKWT">PKWT (Kontrak)</option>
                <option value="Magang">Magang</option>
              </select>
            </div>

            <div class="col-md-6">
              <label class="form-label">Jarak Rumah-Kantor (km) <span class="text-danger">*</span></label>
              <input v-model="form.jarak_rumah_kantor" type="number" min="1" class="form-control" />
            </div>

            <div class="col-md-6">
              <label class="form-label">Status</label>
              <label class="form-check form-switch form-switch-3">
                <input v-model="form.statusAktif" class="form-check-input" type="checkbox" />
                <span class="form-check-label">{{ form.statusAktif ? 'Aktif' : 'Nonaktif' }}</span>
              </label>
            </div>
          </div>
        </div>
        <div class="card-footer d-flex">
          <div class="d-flex gap-2 ms-auto">
            <button class="btn btn-primary" @click="simpan" :disabled="loading">
              <span v-if="loading" class="spinner-border spinner-border-sm me-1"></span>
              Simpan
            </button>
            <button class="btn btn-outline-primary" @click="goBack()">Kembali</button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
const { goBack } = useGoBack();
const { get, post, put } = useApi();
const route = useRoute();
const router = useRouter();

// Cek apakah mode edit (ada id di URL)
const isEdit = computed(() => !!route.params.id);

const form = reactive({
  nip: '',
  nama_pegawai: '',
  email: '',
  nomor_hp: '',
  tempat_lahir: '',
  tanggal_lahir: '',
  jenis_kelamin: 'L',
  alamat_lengkap: '',
  id_kecamatan: '',
  kabupaten: '',
  provinsi: '',
  status_kawin: 'tidak kawin',
  jumlah_anak: 0,
  tanggal_masuk: '',
  id_jabatan: '',
  id_departemen: '',
  status_kontrak: '',
  jarak_rumah_kantor: '',
  statusAktif: true,
  pendidikan: [],
});

const errors   = reactive({});
const errorMsg = ref('');
const loading  = ref(false);
const usia     = ref(0);

// Dropdown data
const jabatanList    = ref([]);
const departemenList = ref([]);

// Autocomplete kecamatan
const searchKecamatan = ref('');
const kecamatanList   = ref([]);

// Hitung usia otomatis
const hitungUsia = () => {
  if (!form.tanggal_lahir) return;
  const lahir = new Date(form.tanggal_lahir);
  const today = new Date();
  let umur = today.getFullYear() - lahir.getFullYear();
  if (today.getMonth() < lahir.getMonth() ||
     (today.getMonth() === lahir.getMonth() && today.getDate() < lahir.getDate())) {
    umur--;
  }
  usia.value = umur;
};

// Pendidikan dinamis
const tambahPendidikan = () => {
  form.pendidikan.push({ tingkat_pendidikan: '', nama_sekolah: '', tahun_lulus: '' });
};
const hapusPendidikan = (idx) => {
  form.pendidikan.splice(idx, 1);
};

// Autocomplete kecamatan
let debounceTimer;
const cariKecamatan = () => {
  clearTimeout(debounceTimer);
  debounceTimer = setTimeout(async () => {
    if (searchKecamatan.value.length < 3) {
      kecamatanList.value = [];
      return;
    }
    const result = await get('/pegawai/master/wilayah', { kecamatan: searchKecamatan.value });
    if (result?.ok) kecamatanList.value = result.data.data;
  }, 400);
};

const pilihKecamatan = (k) => {
  form.id_kecamatan  = k.id;
  searchKecamatan.value = k.kecamatan;
  form.kabupaten     = k.kabupaten;
  form.provinsi      = k.provinsi;
  kecamatanList.value = [];
};

// Load dropdown & data edit
onMounted(async () => {
  const [jab, dep] = await Promise.all([
    get('/pegawai/master/jabatan'),
    get('/pegawai/master/departemen'),
  ]);
  if (jab?.ok)  jabatanList.value    = jab.data.data;
  if (dep?.ok)  departemenList.value = dep.data.data;

  // Mode edit: load data pegawai
  if (isEdit.value) {
    const result = await get(`/pegawai/${route.params.id}`);
    if (result?.ok && result.data.success) {
      const d = result.data.data;
      Object.assign(form, {
        nip:                d.nip,
        nama_pegawai:       d.nama_pegawai,
        email:              d.email,
        nomor_hp:           d.nomor_hp,
        tempat_lahir:       d.tempat_lahir,
        tanggal_lahir:      d.tanggal_lahir?.split('T')[0],
        alamat_lengkap:     d.alamat_lengkap,
        id_kecamatan:       d.id_kecamatan,
        status_kawin:       d.status_kawin,
        jumlah_anak:        d.jumlah_anak,
        tanggal_masuk:      d.tanggal_masuk?.split('T')[0],
        id_jabatan:         d.id_jabatan,
        id_departemen:      d.id_departemen,
        status_kontrak:     d.status_kontrak,
        jarak_rumah_kantor: d.jarak_rumah_kantor,
        statusAktif:        d.status === 'Aktif',
        pendidikan:         d.pendidikan || [],
      });
      searchKecamatan.value = d.kecamatan || '';
      form.kabupaten  = d.kabupaten || '';
      form.provinsi   = d.provinsi  || '';
      hitungUsia();
    }
  }
});

// Simpan
const simpan = async () => {
  errorMsg.value = '';
  Object.keys(errors).forEach(k => delete errors[k]);

  // Validasi sederhana
  if (!form.nip)             errors.nip = 'NIP wajib diisi.';
  if (!form.nama_pegawai)    errors.nama_pegawai = 'Nama wajib diisi.';
  if (!form.email)           errors.email = 'Email wajib diisi.';
  if (!form.nomor_hp)        errors.nomor_hp = 'Nomor HP wajib diisi.';
  if (!form.tanggal_lahir)   errors.tanggal_lahir = 'Tanggal lahir wajib diisi.';
  if (!form.tanggal_masuk)   errors.tanggal_masuk = 'Tanggal masuk wajib diisi.';
  if (!form.status_kontrak)  errors.status_kontrak = 'Status kontrak wajib diisi.';
  if (!form.jarak_rumah_kantor) errors.jarak_rumah_kantor = 'Jarak wajib diisi.';

  if (Object.keys(errors).length > 0) return;

  loading.value = true;
  try {
    const payload = {
      ...form,
      status: form.statusAktif ? 'Aktif' : 'Nonaktif',
    };

    let result;
    if (isEdit.value) {
      result = await put(`/pegawai/${route.params.id}`, payload);
    } else {
      result = await post('/pegawai', payload);
    }

    if (result?.ok && result.data.success) {
      router.push('/pegawai');
    } else {
      errorMsg.value = result?.data?.message || 'Gagal menyimpan data.';
    }
  } catch (e) {
    errorMsg.value = 'Terjadi kesalahan. Coba lagi.';
  } finally {
    loading.value = false;
  }
};
</script>

<style scoped>
.foto-ptofil {
  width: 100px;
  height: 100px;
  border-radius: 50%;
}
</style>