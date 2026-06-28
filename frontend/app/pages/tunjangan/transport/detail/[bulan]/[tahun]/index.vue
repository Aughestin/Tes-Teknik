<template>
  <div>
    <div v-if="loading" class="text-center py-5">
      <div class="spinner-border text-primary"></div>
    </div>
    <div v-else>
      <div class="d-flex align-items-center justify-content-between mb-3">
        <h3 class="mb-0">{{ summary.nama_bulan }} {{ summary.tahun }}</h3>
        <div class="d-flex gap-2">
          <div class="badge bg-blue-lt fs-6 px-3 py-2">
            {{ summary.total_penerima }} Penerima
          </div>
          <div class="badge bg-green-lt fs-6 px-3 py-2">
            Total: {{ summary.total_tunjangan_formatted }}
          </div>
        </div>
      </div>

      <div class="card">
        <div class="card-header">
          <div class="ms-auto">
            <div class="input-group" style="width:220px">
              <input v-model="search" type="text" class="form-control" placeholder="Cari nama..." />
              <button class="btn btn-outline-secondary" type="button">
                <IconSearch stroke="2" size="16" />
              </button>
            </div>
          </div>
        </div>
        <div class="table-responsive card-body p-0">
          <table class="table table-vcenter">
            <thead>
              <tr>
                <th width="5">No</th>
                <th>NIP</th>
                <th>Nama Penerima</th>
                <th class="text-center">Kilometer</th>
                <th class="text-center">Hari Masuk</th>
                <th class="text-end">Nominal</th>
              </tr>
            </thead>
            <tbody>
              <tr v-if="filteredData.length === 0">
                <td colspan="6" class="text-center text-muted py-4">Tidak ada data</td>
              </tr>
              <tr v-for="(item, index) in filteredData" :key="item.id">
                <td class="text-center">{{ index + 1 }}</td>
                <td>{{ item.nip }}</td>
                <td>{{ item.nama_pegawai }}</td>
                <td class="text-center">{{ item.km }} km</td>
                <td class="text-center">{{ item.hari_masuk }} hari</td>
                <td class="text-end">Rp {{ formatRupiah(item.nominal) }}</td>
              </tr>
            </tbody>
            <tfoot v-if="filteredData.length > 0">
              <tr class="fw-bold">
                <td colspan="5" class="text-end">Total:</td>
                <td class="text-end">{{ summary.total_tunjangan_formatted }}</td>
              </tr>
            </tfoot>
          </table>
        </div>
        <div class="card-footer">
          <button class="btn btn-outline-secondary btn-sm" @click="$router.back()">
            ← Kembali
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
definePageMeta({ title: "Detail Tunjangan Transport" });

import { IconSearch } from "@tabler/icons-vue";

const { get } = useApi();
const route   = useRoute();

const { bulan, tahun } = route.params;

const loading  = ref(true);
const dataList = ref([]);
const summary  = ref({});
const search   = ref('');

const formatRupiah = (angka) => Number(angka).toLocaleString('id-ID');

const filteredData = computed(() => {
  if (!search.value) return dataList.value;
  return dataList.value.filter(item =>
    item.nama_pegawai.toLowerCase().includes(search.value.toLowerCase())
  );
});

onMounted(async () => {
  const result = await get(`/tunjangan/detail/${bulan}/${tahun}`);
  if (result?.ok && result.data.success) {
    dataList.value = result.data.data;
    summary.value  = result.data.summary;
  }
  loading.value = false;
});
</script>