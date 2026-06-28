<template>
  <div class="card">
    <div class="table-responsive card-body p-0">
      <div v-if="loading" class="text-center py-5">
        <div class="spinner-border text-primary"></div>
      </div>
      <table v-else class="table table-vcenter">
        <thead>
          <tr>
            <th width="5">No</th>
            <th>Nama Role</th>
            <th class="text-center">Aksi</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="(item, index) in roleList" :key="item.id">
            <td class="text-center">{{ index + 1 }}</td>
            <td>{{ item.nama_role }}</td>
            <td class="text-center">
              <NuxtLink :to="`/user/role/${item.id}`" class="btn btn-sm btn-primary">
                Lihat Hak Akses
              </NuxtLink>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup>
definePageMeta({ title: "Manajemen Role" });
useSeoMeta({ title: "Manajemen Role" });

const { get } = useApi();
const loading  = ref(true);
const roleList = ref([]);

onMounted(async () => {
  const result = await get('/role');
  if (result?.ok && result.data.success) {
    roleList.value = result.data.data;
  }
  loading.value = false;
});
</script>