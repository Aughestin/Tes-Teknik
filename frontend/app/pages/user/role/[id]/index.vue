<template>
  <div>
    <!-- Info Role -->
    <div class="card mb-3">
      <div class="card-body">
        <div v-if="loading" class="text-center py-3">
          <div class="spinner-border text-primary"></div>
        </div>
        <div v-else class="row g-3">
          <div class="col-md-4 col-lg-3">
            <label class="form-label">Nama Role</label>
            <input :value="role.nama_role" type="text" class="form-control" readonly disabled />
          </div>
        </div>
      </div>
    </div>

    <!-- Tabel Hak Akses — semua field disabled (view only) -->
    <div class="card">
      <div class="card-header">
        <h3 class="card-title">Hak Akses — {{ role.nama_role }}</h3>
        <div class="ms-auto">
          <button class="btn btn-outline-secondary btn-sm" @click="$router.back()">
            ← Kembali
          </button>
        </div>
      </div>
      <div class="table-responsive card-body p-0">
        <table class="table table-vcenter">
          <thead>
            <tr>
              <th width="5">No</th>
              <th>Modul / Fitur</th>
              <th class="text-center">Akses</th>
              <th class="text-center">Create</th>
              <th class="text-center">Read</th>
              <th class="text-center">Update</th>
              <th class="text-center">Delete</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="permissions.length === 0 && !loading">
              <td colspan="7" class="text-center text-muted py-4">Tidak ada data</td>
            </tr>
            <tr v-for="(item, index) in permissions" :key="item.id">
              <td class="text-center">{{ index + 1 }}</td>
              <td>{{ item.modul_fitur }}</td>
              <td class="text-center">
                <IconCircleCheckFilled v-if="item.akses === 1" class="text-green" />
                <IconXboxXFilled v-else class="text-red" />
              </td>
              <td class="text-center">
                <IconCircleCheckFilled v-if="item.create === 1" class="text-green" />
                <IconXboxXFilled v-else class="text-red" />
              </td>
              <td class="text-center">
                <span class="badge" :class="item.read === 'All' ? 'bg-green-lt' : item.read === 'Own' ? 'bg-yellow-lt' : 'bg-red-lt'">
                  {{ item.read }}
                </span>
              </td>
              <td class="text-center">
                <span class="badge" :class="item.update === 'All' ? 'bg-green-lt' : item.update === 'Own' ? 'bg-yellow-lt' : 'bg-red-lt'">
                  {{ item.update }}
                </span>
              </td>
              <td class="text-center">
                <span class="badge" :class="item.delete === 'All' ? 'bg-green-lt' : item.delete === 'Own' ? 'bg-yellow-lt' : 'bg-red-lt'">
                  {{ item.delete }}
                </span>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</template>

<script setup>
definePageMeta({ title: "Hak Akses" });
useSeoMeta({ title: "Hak Akses" });

import { IconCircleCheckFilled, IconXboxXFilled } from "@tabler/icons-vue";

const { get } = useApi();
const route = useRoute();

const loading     = ref(true);
const role        = ref({});
const permissions = ref([]);

onMounted(async () => {
  const result = await get(`/role/${route.params.id}/permissions`);
  if (result?.ok && result.data.success) {
    role.value        = result.data.data.role;
    permissions.value = result.data.data.permissions;
  }
  loading.value = false;
});
</script>