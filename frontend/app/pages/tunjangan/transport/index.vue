<template>
  <div class="card">
    <div class="card-header">
      <div class="d-flex gap-2 ms-auto align-items-center">
        <!-- Filter Tahun -->
        <select v-model="tahun" class="form-select" style="width:150px">
          <option v-for="t in tahunList" :key="t" :value="t">{{ t }}</option>
        </select>

        <!-- Tombol Hitung Tunjangan (hanya Admin HRD) -->
        <button v-if="isAdminHRD" class="btn btn-success" @click="showModalHitung = true">
          🧮 Hitung Tunjangan
        </button>
      </div>
    </div>

    <div class="table-responsive card-body p-0">
      <div v-if="loading" class="text-center py-5">
        <div class="spinner-border text-primary"></div>
      </div>
      <table v-else class="table table-vcenter">
        <thead>
          <tr>
            <th width="5">No</th>
            <th>Bulan</th>
            <th class="text-center">Total Penerima</th>
            <th class="text-end">Total Tunjangan</th>
            <th class="text-center">Aksi</th>
          </tr>
        </thead>
        <tbody>
          <tr v-if="dataList.length === 0">
            <td colspan="5" class="text-center text-muted py-4">
              Belum ada data tunjangan untuk tahun {{ tahun }}
            </td>
          </tr>
          <tr v-for="(item, index) in dataList" :key="item.bulan">
            <td class="text-center">{{ index + 1 }}</td>
            <td>{{ item.nama_bulan }} {{ item.tahun }}</td>
            <td class="text-center">{{ item.total_penerima }} orang</td>
            <td class="text-end">{{ item.total_tunjangan_formatted }}</td>
            <td class="text-center">
              <NuxtLink
                :to="`/tunjangan/transport/detail/${item.bulan}/${item.tahun}`"
                class="btn btn-primary btn-sm"
              >Detail</NuxtLink>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>

  <!-- Modal Hitung Tunjangan -->
  <div v-if="showModalHitung" class="modal modal-blur fade show d-block" tabindex="-1" style="background:rgba(0,0,0,0.5)">
    <div class="modal-dialog modal-lg modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">Hitung Tunjangan Transport</h5>
          <button type="button" class="btn-close" @click="showModalHitung = false"></button>
        </div>
        <div class="modal-body">
          <div v-if="errorMsg" class="alert alert-danger">{{ errorMsg }}</div>
          <div v-if="successMsg" class="alert alert-success">{{ successMsg }}</div>

          <div class="row g-3 mb-3">
            <div class="col-md-6">
              <label class="form-label">Bulan <span class="text-danger">*</span></label>
              <select v-model="hitungForm.bulan" class="form-select">
                <option v-for="(nama, idx) in namaBulan" :key="idx+1" :value="idx+1">{{ nama }}</option>
              </select>
            </div>
            <div class="col-md-6">
              <label class="form-label">Tahun <span class="text-danger">*</span></label>
              <select v-model="hitungForm.tahun" class="form-select">
                <option v-for="t in tahunList" :key="t" :value="t">{{ t }}</option>
              </select>
            </div>
          </div>

          <!-- Tabel input hari masuk per pegawai -->
          <label class="form-label fw-semibold">Data Kehadiran Pegawai PKWTT (Tetap)</label>
          <div v-if="loadingPegawai" class="text-center py-3">
            <div class="spinner-border spinner-border-sm text-primary"></div>
            <span class="ms-2">Memuat data pegawai...</span>
          </div>
          <div v-else class="table-responsive" style="max-height:300px;overflow-y:auto;">
            <table class="table table-sm table-vcenter">
              <thead class="sticky-top bg-white">
                <tr>
                  <th>NIP</th>
                  <th>Nama Pegawai</th>
                  <th class="text-center">Jarak (km)</th>
                  <th style="width:120px">Hari Masuk <span class="text-danger">*</span></th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="pgw in pegawaiTetap" :key="pgw.id">
                  <td>{{ pgw.nip }}</td>
                  <td>{{ pgw.nama_pegawai }}</td>
                  <td class="text-center">{{ pgw.jarak_rumah_kantor }} km</td>
                  <td>
                    <input
                      v-model="kehadiran[pgw.id]"
                      type="number"
                      min="0"
                      max="31"
                      class="form-control form-control-sm"
                      placeholder="0"
                    />
                  </td>
                </tr>
                <tr v-if="pegawaiTetap.length === 0">
                  <td colspan="4" class="text-center text-muted">Tidak ada pegawai PKWTT aktif</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
        <div class="modal-footer">
          <button class="btn btn-outline-secondary" @click="showModalHitung = false">Batal</button>
          <button class="btn btn-success" @click="hitungTunjangan" :disabled="loadingHitung">
            <span v-if="loadingHitung" class="spinner-border spinner-border-sm me-1"></span>
            Hitung & Simpan
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
definePageMeta({ title: "Tunjangan Transport" });
useSeoMeta({ title: "Tunjangan Transport" });

const { get, post } = useApi();
const { user } = useAuth();

const isAdminHRD = computed(() => {
  const raw = sessionStorage.getItem('auth_user') || localStorage.getItem('auth_user');
  if (!raw) return false;
  return JSON.parse(raw).id_role === 3;
});

const namaBulan = ['Januari','Februari','Maret','April','Mei','Juni',
                   'Juli','Agustus','September','Oktober','November','Desember'];

// Buat list tahun (5 tahun ke belakang sampai sekarang)
const tahunSekarang = new Date().getFullYear();
const tahunList = Array.from({ length: 5 }, (_, i) => tahunSekarang - i);

const tahun       = ref(tahunSekarang);
const dataList    = ref([]);
const loading     = ref(true);

// Modal hitung
const showModalHitung = ref(false);
const errorMsg        = ref('');
const successMsg      = ref('');
const loadingHitung   = ref(false);
const loadingPegawai  = ref(false);
const pegawaiTetap    = ref([]);
const kehadiran       = ref({});

const hitungForm = reactive({
  bulan: new Date().getMonth() + 1,
  tahun: tahunSekarang,
});

// Fetch summary tunjangan
const fetchData = async () => {
  loading.value = true;
  const result = await get('/tunjangan/summary', { tahun: tahun.value });
  if (result?.ok && result.data.success) {
    dataList.value = result.data.data;
  }
  loading.value = false;
};

// Load pegawai PKWTT saat modal dibuka
watch(showModalHitung, async (val) => {
  if (!val) return;
  errorMsg.value  = '';
  successMsg.value = '';
  loadingPegawai.value = true;
  const result = await get('/pegawai', { status_kontrak: 'PKWTT', limit: 999 });
  if (result?.ok) {
    pegawaiTetap.value = result.data.data;
    // Reset kehadiran
    kehadiran.value = {};
    pegawaiTetap.value.forEach(p => { kehadiran.value[p.id] = 0; });
  }
  loadingPegawai.value = false;
});

watch(tahun, fetchData);
onMounted(fetchData);

// Hitung tunjangan
const hitungTunjangan = async () => {
  errorMsg.value  = '';
  successMsg.value = '';
  loadingHitung.value = true;

  const data_kehadiran = pegawaiTetap.value.map(p => ({
    id_pegawai: p.id,
    hari_masuk: parseInt(kehadiran.value[p.id]) || 0,
  }));

  const result = await post('/tunjangan/hitung', {
    bulan: hitungForm.bulan,
    tahun: hitungForm.tahun,
    data_kehadiran,
  });

  if (result?.ok && result.data.success) {
    successMsg.value = result.data.message;
    fetchData();
    setTimeout(() => { showModalHitung.value = false; }, 1500);
  } else {
    errorMsg.value = result?.data?.message || 'Gagal menghitung tunjangan.';
  }
  loadingHitung.value = false;
};
</script>