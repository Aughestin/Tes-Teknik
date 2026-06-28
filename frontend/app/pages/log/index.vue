<template>
  <div class="card">
    <div class="card-header">
      <div class="d-flex gap-2 ms-auto">
        <div class="input-group" style="width:250px">
          <input v-model="search" type="text" class="form-control" placeholder="Cari aktivitas..." />
          <button class="btn btn-outline-secondary" type="button">
            <IconSearch stroke="2" size="16" />
          </button>
        </div>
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
            <th>User</th>
            <th>Aktivitas</th>
            <th>Detail</th>
            <th>IP</th>
            <th>Waktu</th>
          </tr>
        </thead>
        <tbody>
          <tr v-if="filteredList.length === 0">
            <td colspan="6" class="text-center text-muted py-4">Belum ada log aktivitas</td>
          </tr>
          <tr v-for="(item, index) in filteredList" :key="item.id">
            <td class="text-center">{{ (page - 1) * limit + index + 1 }}</td>
            <td>
              <div class="fw-semibold">{{ item.nama || '-' }}</div>
              <div class="text-muted small">{{ item.username || '-' }}</div>
            </td>
            <td>
              <span class="badge" :class="badgeClass(item.title)">{{ item.title }}</span>
            </td>
            <td class="text-muted small" style="max-width:250px">{{ item.content }}</td>
            <td class="text-muted small">{{ item.ip || '-' }}</td>
            <td class="text-muted small text-nowrap">{{ formatTanggal(item.created_at) }}</td>
          </tr>
        </tbody>
      </table>
    </div>

    <div class="card-footer d-flex align-items-center justify-content-between">
      <div class="text-muted small">Total {{ total }} log</div>
      <ul class="pagination m-0">
        <li class="page-item" :class="{ disabled: page === 1 }">
          <a class="page-link" href="#" @click.prevent="goToPage(page - 1)">‹</a>
        </li>
        <li v-for="p in totalPages" :key="p" class="page-item" :class="{ active: p === page }">
          <a class="page-link" href="#" @click.prevent="goToPage(p)">{{ p }}</a>
        </li>
        <li class="page-item" :class="{ disabled: page === totalPages }">
          <a class="page-link" href="#" @click.prevent="goToPage(page + 1)">›</a>
        </li>
      </ul>
    </div>
  </div>
</template>

<script setup>
definePageMeta({ title: "Log Aktifitas" });
useSeoMeta({ title: "Log Aktifitas" });

import { IconSearch } from "@tabler/icons-vue";

const { get } = useApi();

const logList  = ref([]);
const loading  = ref(true);
const search   = ref('');
const page     = ref(1);
const limit    = ref(20);
const total    = ref(0);
const totalPages = ref(1);

const fetchLog = async () => {
  loading.value = true;
  const result = await get('/log', { page: page.value, limit: limit.value });
  if (result?.ok && result.data.success) {
    logList.value  = result.data.data;
    total.value    = result.data.pagination.total;
    totalPages.value = result.data.pagination.totalPages;
  }
  loading.value = false;
};

onMounted(fetchLog);

const goToPage = (p) => {
  if (p < 1 || p > totalPages.value) return;
  page.value = p;
  fetchLog();
};

const filteredList = computed(() => {
  if (!search.value) return logList.value;
  const q = search.value.toLowerCase();
  return logList.value.filter(item =>
    item.title?.toLowerCase().includes(q) ||
    item.content?.toLowerCase().includes(q) ||
    item.username?.toLowerCase().includes(q) ||
    item.nama?.toLowerCase().includes(q)
  );
});

const formatTanggal = (tgl) => {
  if (!tgl) return '-';
  return new Date(tgl).toLocaleDateString('id-ID', {
    day: 'numeric', month: 'short', year: 'numeric',
    hour: '2-digit', minute: '2-digit'
  });
};

const badgeClass = (title) => {
  if (!title) return 'bg-secondary-lt';
  if (title.includes('Login'))  return 'bg-green-lt';
  if (title.includes('Logout')) return 'bg-yellow-lt';
  if (title.includes('Hapus'))  return 'bg-red-lt';
  if (title.includes('Tambah')) return 'bg-blue-lt';
  if (title.includes('Edit'))   return 'bg-azure-lt';
  return 'bg-secondary-lt';
};
</script>