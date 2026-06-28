<script setup>

import * as XLSX from 'xlsx';
import jsPDF from 'jspdf';
import autoTable from 'jspdf-autotable';

definePageMeta({
  title: "Data Pegawai",
  layout: false,
});

useSeoMeta({ title: "Data Pegawai" });

import {
  IconPencil, IconPlus, IconSearch, IconTrash,
  IconFileDescription, IconCloudDownload, IconChevronRight, IconChevronLeft,
} from "@tabler/icons-vue";

const { get, del, patch } = useApi();
const { user } = useAuth();

// Cek role — Manager HRD (role 2) hanya bisa lihat
const isReadOnly = computed(() => user.value?.id_role === 2);

// ===== STATE =====
const pegawaiList  = ref([]);
const loading      = ref(true);
const totalData    = ref(0);
const totalPages   = ref(1);

// Filter & Search
const page         = ref(1);
const limit        = ref(10);
const search       = ref('');
const filterJabatan = ref('');
const filterKontrak = ref('');
const minMasaKerja = ref('');
const maxMasaKerja = ref('');
const jabatanList  = ref([]);

// Bulk select
const selectedIds  = ref([]);
const selectAll    = ref(false);

// Modal hapus
const hapusIds     = ref([]);
const hapusNama    = ref('');

// ===== FETCH DATA =====
const fetchPegawai = async () => {
  loading.value = true;
  selectedIds.value = [];
  selectAll.value = false;

  const params = {
    page: page.value,
    limit: limit.value,
  };
  if (search.value)        params.search = search.value;
  if (filterJabatan.value) params.id_jabatan = filterJabatan.value;
  if (filterKontrak.value) params.status_kontrak = filterKontrak.value;
  if (minMasaKerja.value)  params.minMasaKerja = minMasaKerja.value;
  if (maxMasaKerja.value)  params.maxMasaKerja = maxMasaKerja.value;

  const result = await get('/pegawai', params);
  if (result?.ok && result.data.success) {
    pegawaiList.value = result.data.data;
    totalData.value   = result.data.pagination.total;
    totalPages.value  = result.data.pagination.totalPages;
  }
  loading.value = false;
};

// Fetch jabatan untuk dropdown filter
const fetchJabatan = async () => {
  const result = await get('/pegawai/master/jabatan');
  if (result?.ok) jabatanList.value = result.data.data;
};

onMounted(() => {
  fetchPegawai();
  fetchJabatan();
});

// Reset ke page 1 saat filter berubah
watch([search, filterJabatan, filterKontrak, minMasaKerja, maxMasaKerja], () => {
  page.value = 1;
  fetchPegawai();
});

// ===== FORMAT TANGGAL =====
const formatTanggal = (tgl) => {
  if (!tgl) return '-';
  return new Date(tgl).toLocaleDateString('id-ID', {
    day: 'numeric', month: 'short', year: 'numeric'
  });
};

// ===== BULK SELECT =====
const toggleSelectAll = () => {
  if (selectAll.value) {
    selectedIds.value = pegawaiList.value.map(p => p.id);
  } else {
    selectedIds.value = [];
  }
};

const toggleSelect = (id) => {
  const idx = selectedIds.value.indexOf(id);
  if (idx === -1) selectedIds.value.push(id);
  else selectedIds.value.splice(idx, 1);
  selectAll.value = selectedIds.value.length === pegawaiList.value.length;
};

// ===== HAPUS =====
const konfirmasiHapus = (id, nama) => {
  hapusIds.value = [id];
  hapusNama.value = nama;
};

const konfirmasiHapusBulk = () => {
  hapusIds.value = [...selectedIds.value];
  hapusNama.value = `${selectedIds.value.length} pegawai`;
};

const hapusPegawai = async () => {
  const result = await del('/pegawai', { ids: hapusIds.value });
  if (result?.ok && result.data.success) {
    await fetchPegawai();
    hapusIds.value = [];
  } else {
    alert(result?.data?.message || 'Gagal menghapus data.');
  }
};

// ===== UBAH STATUS BULK =====
const ubahStatusBulk = async (status) => {
  const result = await patch('/pegawai/status', {
    ids: selectedIds.value,
    status,
  });
  if (result?.ok && result.data.success) {
    await fetchPegawai();
  } else {
    alert(result?.data?.message || 'Gagal mengubah status.');
  }
};

// ===== PAGINASI =====
const goToPage = (p) => {
  if (p < 1 || p > totalPages.value) return;
  page.value = p;
  fetchPegawai();
};

const pageNumbers = computed(() => {
  const pages = [];
  for (let i = 1; i <= totalPages.value; i++) pages.push(i);
  return pages;
});

// ===== EXPORT =====
const exportExcel = async () => {
  const result = await get('/pegawai', { limit: 9999 });
  if (!result?.ok) return;
  const data = result.data.data.map((p, i) => ({
    'No': i + 1,
    'NIP': p.nip,
    'Nama Pegawai': p.nama_pegawai,
    'Jabatan': p.jabatan || '-',
    'Departemen': p.departemen || '-',
    'Tanggal Masuk': formatTanggal(p.tanggal_masuk),
    'Masa Kerja': `${p.masa_kerja} tahun`,
    'Status Kontrak': p.status_kontrak,
    'Status': p.status,
  }));
  const ws = XLSX.utils.json_to_sheet(data);
  const wb = XLSX.utils.book_new();
  XLSX.utils.book_append_sheet(wb, ws, 'Data Pegawai');
  XLSX.writeFile(wb, 'data-pegawai.xlsx');
};

const exportPDF = async () => {
  const result = await get('/pegawai', { limit: 9999 });
  if (!result?.ok) return;
  const data = result.data.data;

  const doc = new jsPDF('landscape');
  doc.setFontSize(14);
  doc.text('Data Pegawai', 14, 15);

  autoTable(doc, {
    startY: 22,
    head: [['No', 'NIP', 'Nama', 'Jabatan', 'Tgl Masuk', 'Masa Kerja', 'Status']],
    body: data.map((p, i) => [
      i + 1,
      p.nip,
      p.nama_pegawai,
      p.jabatan || '-',
      formatTanggal(p.tanggal_masuk),
      `${p.masa_kerja} thn`,
      p.status,
    ]),
    styles: { fontSize: 8 },
    headStyles: { fillColor: [41, 128, 185] },
  });

  doc.save('data-pegawai.pdf');
};
</script>

<template>
  <NuxtLayout name="default">
<template #actions>
  <div class="d-flex gap-2">
    <div class="dropdown">
      <button class="btn btn-outline-secondary dropdown-toggle" data-bs-toggle="dropdown">
        <IconCloudDownload stroke="2" size="18" /> Export
      </button>
      <div class="dropdown-menu">
        <a href="#" class="dropdown-item" @click.prevent="exportExcel">
          📊 Export Excel (.xlsx)
        </a>
        <a href="#" class="dropdown-item" @click.prevent="exportPDF">
          📄 Export PDF
        </a>
      </div>
    </div>
    <NuxtLink v-if="!isReadOnly" to="/pegawai/form" class="btn btn-primary">
      <IconPlus stroke="2" size="20" /> Tambah
    </NuxtLink>
  </div>
</template>

    <div class="card">
      <div class="card-header flex-wrap gap-2">
        <div class="d-flex gap-2 ms-auto flex-wrap">
          <!-- Masa Kerja -->
          <div class="d-flex align-items-center gap-1">
            <span class="text-nowrap small">Masa Kerja</span>
            <input v-model="minMasaKerja" type="number" class="form-control form-control-sm" style="width:60px" placeholder="Min" />
            <span>-</span>
            <input v-model="maxMasaKerja" type="number" class="form-control form-control-sm" style="width:60px" placeholder="Max" />
          </div>

          <!-- Filter Jabatan -->
          <select v-model="filterJabatan" class="form-select form-select-sm" style="width:160px">
            <option value="">Semua Jabatan</option>
            <option v-for="j in jabatanList" :key="j.id" :value="j.id">{{ j.nama }}</option>
          </select>

          <!-- Filter Kontrak -->
          <select v-model="filterKontrak" class="form-select form-select-sm" style="width:160px">
            <option value="">Status Kontrak</option>
            <option value="PKWTT">PKWTT</option>
            <option value="PKWT">PKWT</option>
            <option value="Magang">Magang</option>
          </select>

          <!-- Search -->
          <div class="input-group input-group-sm" style="width:200px">
            <input v-model="search" type="text" class="form-control" placeholder="Cari nama / NIP..." />
            <button class="btn btn-outline-secondary" type="button">
              <IconSearch stroke="2" size="16" />
            </button>
          </div>
        </div>
      </div>

      <!-- Floating Action Bar (muncul saat ada yang dicentang) -->
      <div v-if="selectedIds.length > 0 && !isReadOnly" class="alert alert-info mx-3 mt-3 mb-0 d-flex align-items-center gap-2">
        <strong>{{ selectedIds.length }} dipilih</strong>
        <button class="btn btn-sm btn-success ms-2" @click="ubahStatusBulk('Aktif')">Aktifkan</button>
        <button class="btn btn-sm btn-warning" @click="ubahStatusBulk('Nonaktif')">Nonaktifkan</button>
        <button class="btn btn-sm btn-danger" @click="konfirmasiHapusBulk" data-bs-toggle="modal" data-bs-target="#modal-hapus">
          <IconTrash size="14" /> Hapus
        </button>
      </div>

      <div class="table-responsive card-body p-0">
        <div v-if="loading" class="text-center py-5">
          <div class="spinner-border text-primary"></div>
        </div>
        <table v-else class="table table-vcenter">
          <thead>
            <tr>
              <th width="5">
                <input v-if="!isReadOnly" type="checkbox" v-model="selectAll" @change="toggleSelectAll" class="form-check-input" />
              </th>
              <th width="5">No</th>
              <th width="15" class="text-center">Aksi</th>
              <th>NIP</th>
              <th>Nama</th>
              <th>Jabatan</th>
              <th>Tanggal Masuk</th>
              <th>Masa Kerja</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="pegawaiList.length === 0">
              <td colspan="9" class="text-center text-muted py-4">Belum ada data pegawai</td>
            </tr>
            <tr v-for="(item, index) in pegawaiList" :key="item.id">
              <td>
                <input v-if="!isReadOnly" type="checkbox" class="form-check-input"
                  :checked="selectedIds.includes(item.id)"
                  @change="toggleSelect(item.id)" />
              </td>
              <td class="text-center">{{ (page - 1) * limit + index + 1 }}</td>
              <td class="text-nowrap">
                <div class="d-flex gap-1">
                  <NuxtLink v-if="!isReadOnly" :to="`/pegawai/form/${item.id}`" class="text-dark" title="Edit">
                    <IconPencil stroke="1" size="20" />
                  </NuxtLink>
                  <NuxtLink :to="`/pegawai/${item.id}`" class="text-dark" title="Detail">
                    <IconFileDescription stroke="1" size="20" />
                  </NuxtLink>
                  <a v-if="!isReadOnly" href="#" class="text-danger" title="Hapus"
                    data-bs-toggle="modal" data-bs-target="#modal-hapus"
                    @click="konfirmasiHapus(item.id, item.nama_pegawai)">
                    <IconTrash stroke="1" size="20" />
                  </a>
                </div>
              </td>
              <td>{{ item.nip }}</td>
              <td>{{ item.nama_pegawai }}</td>
              <td>{{ item.jabatan || '-' }}</td>
              <td>{{ formatTanggal(item.tanggal_masuk) }}</td>
              <td>{{ item.masa_kerja }} tahun</td>
              <td>
                <span class="badge" :class="{
                  'bg-success': item.status === 'Aktif',
                  'bg-secondary': item.status === 'Nonaktif'
                }">{{ item.status }}</span>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Paginasi -->
      <div class="card-footer d-flex align-items-center justify-content-between">
        <div class="text-muted small">
          Total {{ totalData }} data
        </div>
        <ul class="pagination m-0">
          <li class="page-item" :class="{ disabled: page === 1 }">
            <a class="page-link" href="#" @click.prevent="goToPage(page - 1)">
              <IconChevronLeft size="16" />
            </a>
          </li>
          <li v-for="p in pageNumbers" :key="p" class="page-item" :class="{ active: p === page }">
            <a class="page-link" href="#" @click.prevent="goToPage(p)">{{ p }}</a>
          </li>
          <li class="page-item" :class="{ disabled: page === totalPages }">
            <a class="page-link" href="#" @click.prevent="goToPage(page + 1)">
              <IconChevronRight size="16" />
            </a>
          </li>
        </ul>
      </div>
    </div>

    <!-- Modal Hapus -->
    <div class="modal modal-blur fade" id="modal-hapus" tabindex="-1">
      <div class="modal-dialog modal-sm modal-dialog-centered">
        <div class="modal-content">
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          <div class="modal-status bg-danger"></div>
          <div class="modal-body text-center py-4">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="icon mb-2 text-danger icon-lg">
              <path d="M12 9v4"></path>
              <path d="M10.363 3.591l-8.106 13.534a1.914 1.914 0 0 0 1.636 2.871h16.214a1.914 1.914 0 0 0 1.636 -2.87l-8.106 -13.536a1.914 1.914 0 0 0 -3.274 0z"></path>
              <path d="M12 16h.01"></path>
            </svg>
            <h3 class="mb-1">Hapus Data</h3>
            <div class="text-secondary">Hapus <strong>{{ hapusNama }}</strong>?</div>
          </div>
          <div class="modal-footer">
            <div class="w-100">
              <div class="row">
                <div class="col">
                  <button class="btn w-100" data-bs-dismiss="modal">Batal</button>
                </div>
                <div class="col">
                  <button class="btn btn-danger w-100" data-bs-dismiss="modal" @click="hapusPegawai">Hapus</button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </NuxtLayout>
</template>