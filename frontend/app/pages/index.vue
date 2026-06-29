<script setup>
definePageMeta({ title: "Dashboard" });
useSeoMeta({ title: "Dashboard" });

const { get } = useApi();

// Ambil data user dari storage
const userData = computed(() => {
  if (!process.client) return {};
  const raw = sessionStorage.getItem('auth_user') || localStorage.getItem('auth_user');
  if (!raw) return {};
  return JSON.parse(raw);
});

const idRole = computed(() => userData.value?.id_role || null);
const namaRole = computed(() => {
  const roles = { 1: 'Superadmin', 2: 'Manager HRD', 3: 'Admin HRD' };
  return roles[idRole.value] || '';
});

// Data untuk Manager HRD
const totalPegawai = ref(0);
const totalKontrak = ref(0);
const totalTetap   = ref(0);
const totalMagang  = ref(0);
const statusSeries = ref([0, 0, 0]);
const genderSeries = ref([0, 0]);
const pegawaiTerbaru = ref([]);
const loading = ref(true);

onMounted(async () => {
  // Hanya load data kalau Manager HRD
  if (idRole.value !== 2) {
    loading.value = false;
    return;
  }

  const result = await get('/pegawai', { limit: 5, sortBy: 'tanggal_masuk', sortOrder: 'desc' });
  if (result?.ok && result.data.success) {
    pegawaiTerbaru.value = result.data.data;
    const all = await get('/pegawai', { limit: 9999 });
    if (all?.ok) {
      const semua = all.data.data;
      totalPegawai.value = all.data.pagination.total;
      totalKontrak.value = semua.filter(p => p.status_kontrak === 'PKWT').length;
      totalTetap.value   = semua.filter(p => p.status_kontrak === 'PKWTT').length;
      totalMagang.value  = semua.filter(p => p.status_kontrak === 'Magang').length;
      statusSeries.value = [totalKontrak.value, totalTetap.value, totalMagang.value];
      const lakiLaki  = semua.filter(p => p.jenis_kelamin === 'L').length;
      const perempuan = semua.filter(p => p.jenis_kelamin === 'P').length;
      genderSeries.value = [lakiLaki, perempuan];
    }
  }
  loading.value = false;
});

const statusPegawaiOptions = {
  chart: { type: "donut", height: 200 },
  labels: ["PKWT", "PKWTT", "Magang"],
  colors: ["rgba(84,128,199,1)", "rgba(43,80,142,1)", "rgba(254,126,0,1)"],
  legend: { position: "bottom" },
  dataLabels: { enabled: true },
};

const genderPegawaiOptions = {
  chart: { type: "donut", height: 200 },
  labels: ["Laki-laki", "Perempuan"],
  colors: ["rgba(43,80,142,1)", "rgba(254,126,0,1)"],
  legend: { position: "bottom" },
  dataLabels: { enabled: true },
};

const formatTanggal = (tgl) => {
  if (!tgl) return '-';
  return new Date(tgl).toLocaleDateString('id-ID', {
    day: 'numeric', month: 'short', year: 'numeric'
  });
};
</script>

<template>
  <!-- Superadmin & Admin HRD: hanya tampil selamat datang -->
  <div v-if="idRole === 1 || idRole === 3" class="row">
    <div class="col-12">
      <div class="card bg-dark">
        <div class="card-body text-center py-5">
          <img src="@/assets/images/greeting-img.svg" alt="" style="height:200px" class="mb-4" />
          <h2 class="text-white mb-2">
            Selamat Datang, {{ userData.nama }}
          </h2>
          <h4 class="text-warning mb-0">{{ namaRole }}</h4>
          <p class="text-white-50 mt-3 fst-italic">
            "Fokuskan tujuan yang ingin didapat, jangan biarkan faktor lain menghalangi tujuan Anda"
          </p>
        </div>
      </div>
    </div>
  </div>

  <!-- Manager HRD: dashboard lengkap -->
  <div v-else-if="idRole === 2" class="row g-3">
    <div class="col-md-3">
      <div class="card bg-dark h-100">
        <div class="card-body">
          <div class="text-center">
            <img src="@/assets/images/greeting-img.svg" alt="" class="img-fluid mb-4" />
          </div>
          <h3 class="card-title text-white">
            Halo, selamat datang {{ userData.nama }} di Aplikasi Kepegawaian
          </h3>
          <p class="text-white fw-lighter fst-italic">
            "Fokuskan tujuan yang ingin didapat, jangan biarkan faktor lain menghalangi tujuan Anda"
          </p>
        </div>
      </div>
    </div>

    <div class="col-md-9">
      <div class="row g-3">
        <div class="col-12">
          <div class="card">
            <div class="card-body">
              <div v-if="loading" class="text-center py-3">
                <div class="spinner-border text-primary"></div>
              </div>
              <div v-else class="row g-3">
                <div class="col-md-6 col-lg-3">
                  <div class="row align-items-center">
                    <div class="col-auto">
                      <div class="d-flex rounded-circle" style="width:56px;height:56px;background:rgba(84,128,199,1)">
                        <svg xmlns="http://www.w3.org/2000/svg" class="m-auto text-white" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                      </div>
                    </div>
                    <div class="col">
                      <h3 class="fs-2 mb-1">{{ totalPegawai }}</h3>
                      <p class="text-secondary fw-light mb-0">Total Pegawai</p>
                    </div>
                  </div>
                </div>
                <div class="col-md-6 col-lg-3">
                  <div class="row align-items-center">
                    <div class="col-auto">
                      <div class="d-flex rounded-circle" style="width:56px;height:56px;background:rgba(255,171,0,1)">
                        <svg xmlns="http://www.w3.org/2000/svg" class="m-auto text-white" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="7" width="20" height="14" rx="2"/><path d="M16 21V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v16"/></svg>
                      </div>
                    </div>
                    <div class="col">
                      <h3 class="fs-2 mb-1">{{ totalKontrak }}</h3>
                      <p class="text-secondary fw-light mb-0">Total Pegawai Kontrak</p>
                    </div>
                  </div>
                </div>
                <div class="col-md-6 col-lg-3">
                  <div class="row align-items-center">
                    <div class="col-auto">
                      <div class="d-flex rounded-circle" style="width:56px;height:56px;background:rgba(43,180,142,1)">
                        <svg xmlns="http://www.w3.org/2000/svg" class="m-auto text-white" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
                      </div>
                    </div>
                    <div class="col">
                      <h3 class="fs-2 mb-1">{{ totalTetap }}</h3>
                      <p class="text-secondary fw-light mb-0">Total Pegawai Tetap</p>
                    </div>
                  </div>
                </div>
                <div class="col-md-6 col-lg-3">
                  <div class="row align-items-center">
                    <div class="col-auto">
                      <div class="d-flex rounded-circle" style="width:56px;height:56px;background:rgba(220,53,69,1)">
                        <svg xmlns="http://www.w3.org/2000/svg" class="m-auto text-white" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                      </div>
                    </div>
                    <div class="col">
                      <h3 class="fs-2 mb-1">{{ totalMagang }}</h3>
                      <p class="text-secondary fw-light mb-0">Peserta Magang</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="col-md-6">
          <div class="card">
            <div class="card-body">
              <h3 class="card-title">Total Pegawai Berdasarkan Status Kontrak</h3>
              <ClientOnly>
                <apexchart type="donut" height="200" :options="statusPegawaiOptions" :series="statusSeries" />
              </ClientOnly>
            </div>
          </div>
        </div>

        <div class="col-md-6">
          <div class="card">
            <div class="card-body">
              <h3 class="card-title">Total Pegawai Berdasarkan Gender</h3>
              <ClientOnly>
                <apexchart type="donut" height="200" :options="genderPegawaiOptions" :series="genderSeries" />
              </ClientOnly>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="col-12">
      <div class="card">
        <div class="card-header">
          <h3 class="card-title">Data Pegawai Terbaru</h3>
        </div>
        <div class="table-responsive card-body p-0">
          <div v-if="loading" class="text-center py-4">
            <div class="spinner-border text-primary"></div>
          </div>
          <table v-else class="table table-vcenter table-striped card-table">
            <thead>
              <tr>
                <th>No</th>
                <th>NIP</th>
                <th>Nama Lengkap</th>
                <th>Tanggal Masuk</th>
                <th>Status Kepegawaian</th>
                <th>Aksi</th>
              </tr>
            </thead>
            <tbody>
              <tr v-if="pegawaiTerbaru.length === 0">
                <td colspan="6" class="text-center text-muted py-4">Belum ada data pegawai</td>
              </tr>
              <tr v-for="(item, index) in pegawaiTerbaru" :key="item.id">
                <td>{{ index + 1 }}</td>
                <td>{{ item.nip }}</td>
                <td>
                  <div class="d-flex align-items-center gap-2">
                    <div class="rounded-circle bg-primary d-flex align-items-center justify-content-center text-white" style="width:32px;height:32px;font-size:12px;flex-shrink:0">
                      {{ item.nama_pegawai?.charAt(0) }}
                    </div>
                    {{ item.nama_pegawai }}
                  </div>
                </td>
                <td>{{ formatTanggal(item.tanggal_masuk) }}</td>
                <td>
                  <span class="badge" :class="{
                    'bg-primary': item.status_kontrak === 'PKWT',
                    'bg-success': item.status_kontrak === 'PKWTT',
                    'bg-warning text-dark': item.status_kontrak === 'Magang'
                  }">{{ item.status_kontrak }}</span>
                </td>
                <td>
                  <NuxtLink :to="`/pegawai/${item.id}`" class="btn btn-primary btn-sm">Detail</NuxtLink>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</template>