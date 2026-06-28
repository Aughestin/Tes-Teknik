<template>
  <NuxtLayout name="default">
    <template #actions>
      <button class="btn btn-primary" @click="openTambah">
        <IconPlus stroke="2" size="20" /> Tambah
      </button>
    </template>

    <div class="card">
      <div class="card-header">
        <div class="d-flex gap-2 ms-auto">
          <select v-model="filterRole" class="form-select" style="width:180px">
            <option value="">Semua Role</option>
            <option v-for="r in roleList" :key="r.id" :value="r.id">{{ r.nama_role }}</option>
          </select>
          <div class="input-group" style="width:200px">
            <input v-model="search" type="text" class="form-control" placeholder="Cari nama / username..." />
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
              <th width="10">Aksi</th>
              <th>Nama Pengguna</th>
              <th>Username</th>
              <th>Role</th>
              <th>Status</th>
              <th>Login Terakhir</th>
            </tr>
          </thead>
          <tbody>
            <tr v-if="filteredList.length === 0">
              <td colspan="7" class="text-center text-muted py-4">Belum ada data user</td>
            </tr>
            <tr v-for="(item, index) in filteredList" :key="item.id">
              <td class="text-center">{{ index + 1 }}</td>
              <td class="text-nowrap">
                <div class="d-flex gap-1">
                  <a href="#" class="text-dark" @click.prevent="openEdit(item)" title="Edit">
                    <IconPencil stroke="1" size="20" />
                  </a>
                  <!-- Tidak bisa hapus diri sendiri -->
                  <a v-if="item.id !== currentUserId" href="#" class="text-danger"
                    @click.prevent="konfirmasiHapus(item)" title="Hapus">
                    <IconTrash stroke="1" size="20" />
                  </a>
                  <span v-else class="text-muted" title="Tidak bisa hapus akun sendiri">
                    <IconTrash stroke="1" size="20" style="opacity:0.3" />
                  </span>
                </div>
              </td>
              <td>{{ item.nama }}</td>
              <td>{{ item.username }}</td>
              <td><span class="badge bg-blue-lt">{{ item.nama_role }}</span></td>
              <td>
                <span class="badge" :class="item.disabled === 0 ? 'bg-success' : 'bg-secondary'">
                  {{ item.disabled === 0 ? 'Aktif' : 'Nonaktif' }}
                </span>
              </td>
              <td>{{ item.last_login ? formatTanggal(item.last_login) : '-' }}</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- Modal Tambah/Edit User -->
    <div v-if="showModal" class="modal modal-blur fade show d-block" tabindex="-1" style="background:rgba(0,0,0,0.5)">
      <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title">{{ isEdit ? 'Edit User' : 'Tambah User' }}</h5>
            <button type="button" class="btn-close" @click="showModal = false"></button>
          </div>
          <div class="modal-body">
            <div v-if="errorMsg" class="alert alert-danger">{{ errorMsg }}</div>

            <!-- Nama Pengguna (autocomplete dari pegawai) -->
            <div class="mb-3" v-if="!isEdit">
              <label class="form-label">Nama Pengguna <span class="text-danger">*</span></label>
              <input v-model="searchPegawai" type="text" class="form-control"
                placeholder="Ketik minimal 2 huruf..." @input="cariPegawai" />
              <div v-if="pegawaiSuggestions.length > 0" class="list-group mt-1" style="position:absolute;z-index:9999;width:350px;max-height:200px;overflow-y:auto;">                <button v-for="p in pegawaiSuggestions" :key="p.id" type="button"
                  class="list-group-item list-group-item-action" @click="pilihPegawai(p)">
                  {{ p.nama_pegawai }} ({{ p.nip }})
                </button>
              </div>
              <div v-if="form.id_pegawai" class="form-text text-success">
                ✓ {{ form.nama }} dipilih
              </div>
            </div>

            <!-- Username -->
            <div class="mb-3">
              <label class="form-label">Username <span class="text-danger">*</span></label>
              <input v-model="form.username" type="text" class="form-control"
                placeholder="huruf kecil dan angka, min 6 karakter" />
              <div class="form-text">Contoh: budisantoso01</div>
            </div>

            <!-- Role -->
            <div class="mb-3">
              <label class="form-label">Role <span class="text-danger">*</span></label>
              <select v-model="form.id_role" class="form-select">
                <option value="">Pilih role</option>
                <option v-for="r in roleList" :key="r.id" :value="r.id">{{ r.nama_role }}</option>
              </select>
            </div>

            <!-- Password (hanya saat tambah) -->
            <div class="mb-3" v-if="!isEdit">
              <label class="form-label">Password <span class="text-danger">*</span></label>
              <div class="input-group">
                <input v-model="form.password" :type="showPass ? 'text' : 'password'"
                  class="form-control" placeholder="Min 8 karakter" />
                <button type="button" class="btn btn-outline-secondary" @click="showPass = !showPass">
                  {{ showPass ? '🙈' : '👁️' }}
                </button>
                <button type="button" class="btn btn-primary" @click="generatePassword">
                  Generate
                </button>
              </div>
              <div class="form-text">Min 8 karakter, kombinasi huruf besar, kecil, angka, simbol</div>
            </div>

            <!-- Status -->
            <div>
              <label class="form-label">Status</label>
              <label class="form-check form-switch">
                <input v-model="form.aktif" class="form-check-input" type="checkbox" />
                <span class="form-check-label">{{ form.aktif ? 'Aktif' : 'Nonaktif' }}</span>
              </label>
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn" @click="showModal = false">Batal</button>
            <button type="button" class="btn btn-primary" @click="simpan" :disabled="loadingSimpan">
              <span v-if="loadingSimpan" class="spinner-border spinner-border-sm me-1"></span>
              Simpan
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal Hapus -->
    <div v-if="showModalHapus" class="modal modal-blur fade show d-block" tabindex="-1" style="background:rgba(0,0,0,0.5)">
      <div class="modal-dialog modal-sm modal-dialog-centered">
        <div class="modal-content">
          <button type="button" class="btn-close" @click="showModalHapus = false"></button>
          <div class="modal-status bg-danger"></div>
          <div class="modal-body text-center py-4">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="icon mb-2 text-danger icon-lg">
              <path d="M12 9v4"></path>
              <path d="M10.363 3.591l-8.106 13.534a1.914 1.914 0 0 0 1.636 2.871h16.214a1.914 1.914 0 0 0 1.636 -2.87l-8.106 -13.536a1.914 1.914 0 0 0 -3.274 0z"></path>
              <path d="M12 16h.01"></path>
            </svg>
            <h3 class="mb-1">Hapus User</h3>
            <div class="text-secondary">Hapus user <strong>{{ hapusItem?.username }}</strong>?</div>
          </div>
          <div class="modal-footer">
            <div class="w-100">
              <div class="row">
                <div class="col">
                  <button class="btn w-100" @click="showModalHapus = false">Batal</button>
                </div>
                <div class="col">
                  <button class="btn btn-danger w-100" @click="hapusUser">Hapus</button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </NuxtLayout>
</template>

<script setup>
definePageMeta({ title: "Manajemen User", layout: false });
useSeoMeta({ title: "Manajemen User" });

import { IconPencil, IconPlus, IconSearch, IconTrash } from "@tabler/icons-vue";

const { get, post, put, del } = useApi();

// ID user yang sedang login (tidak bisa hapus diri sendiri)
const currentUserId = computed(() => {
  const raw = sessionStorage.getItem('auth_user') || localStorage.getItem('auth_user');
  return raw ? JSON.parse(raw).id : null;
});

const userList   = ref([]);
const roleList   = ref([]);
const loading    = ref(true);
const search     = ref('');
const filterRole = ref('');

// Modal state
const showModal      = ref(false);
const showModalHapus = ref(false);
const isEdit         = ref(false);
const hapusItem      = ref(null);
const errorMsg       = ref('');
const loadingSimpan  = ref(false);
const showPass       = ref(false);

// Form
const form = reactive({
  id_pegawai: '',
  nama: '',
  username: '',
  id_role: '',
  password: '',
  aktif: true,
});

// Autocomplete pegawai
const searchPegawai      = ref('');
const pegawaiSuggestions = ref([]);

let debounce;
const cariPegawai = () => {
  clearTimeout(debounce);
  debounce = setTimeout(async () => {
    if (searchPegawai.value.length < 2) {
      pegawaiSuggestions.value = [];
      return;
    }
    const result = await get('/user/cari-pegawai', { nama: searchPegawai.value });
    if (result?.ok) pegawaiSuggestions.value = result.data.data;
  }, 400);
};

const pilihPegawai = (p) => {
  form.id_pegawai = p.id;
  form.nama = p.nama_pegawai;
  searchPegawai.value = p.nama_pegawai;
  pegawaiSuggestions.value = [];
};

// Generate password
const generatePassword = async () => {
  const result = await get('/user/generate-password');
  if (result?.ok && result.data.success) {
    form.password = result.data.password;
    showPass.value = true;
  }
};

const formatTanggal = (tgl) => {
  if (!tgl) return '-';
  return new Date(tgl).toLocaleDateString('id-ID', {
    day: 'numeric', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit'
  });
};

const filteredList = computed(() => {
  return userList.value.filter(u => {
    const matchSearch = !search.value ||
      u.nama.toLowerCase().includes(search.value.toLowerCase()) ||
      u.username.toLowerCase().includes(search.value.toLowerCase());
    const matchRole = !filterRole.value || u.id_role === filterRole.value;
    return matchSearch && matchRole;
  });
});

const fetchData = async () => {
  loading.value = true;
  const [users, roles] = await Promise.all([
    get('/user'),
    get('/role'),
  ]);
  if (users?.ok) userList.value = users.data.data;
  if (roles?.ok) roleList.value = roles.data.data;
  loading.value = false;
};

onMounted(fetchData);

const resetForm = () => {
  form.id_pegawai = '';
  form.nama = '';
  form.username = '';
  form.id_role = '';
  form.password = '';
  form.aktif = true;
  searchPegawai.value = '';
  pegawaiSuggestions.value = [];
  errorMsg.value = '';
  showPass.value = false;
};

const openTambah = () => {
  resetForm();
  isEdit.value = false;
  showModal.value = true;
};

const openEdit = (item) => {
  resetForm();
  isEdit.value = true;
  form.username = item.username;
  form.id_role  = item.id_role;
  form.aktif    = item.disabled === 0;
  form.id_pegawai = item.id;
  showModal.value = true;
};

const konfirmasiHapus = (item) => {
  hapusItem.value = item;
  showModalHapus.value = true;
};

const simpan = async () => {
  errorMsg.value = '';
  loadingSimpan.value = true;

  let result;
  if (isEdit.value) {
    result = await put(`/user/${form.id_pegawai}`, {
      username: form.username,
      id_role: form.id_role,
      disabled: form.aktif ? 0 : 1,
    });
  } else {
    if (!form.id_pegawai) {
      errorMsg.value = 'Pilih nama pegawai terlebih dahulu.';
      loadingSimpan.value = false;
      return;
    }
    result = await post('/user', {
      id_pegawai: form.id_pegawai,
      username:   form.username,
      id_role:    form.id_role,
      password:   form.password,
      disabled:   form.aktif ? 0 : 1,
    });
  }

  if (result?.ok && result.data.success) {
    showModal.value = false;
    fetchData();
  } else {
    errorMsg.value = result?.data?.message || 'Gagal menyimpan data.';
  }
  loadingSimpan.value = false;
};

const hapusUser = async () => {
  const result = await del(`/user/${hapusItem.value.id}`);
  if (result?.ok && result.data.success) {
    showModalHapus.value = false;
    fetchData();
  }
};
</script>