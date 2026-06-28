<template>
  <div class="card">
    <div class="card-header">
      <h3 class="card-title">Setting Tunjangan Transport</h3>
    </div>
    <div class="card-body">
      <div v-if="errorMsg" class="alert alert-danger">{{ errorMsg }}</div>
      <div v-if="successMsg" class="alert alert-success">{{ successMsg }}</div>

      <div class="row g-3">
        <!-- Tarif -->
        <div class="col-md-6">
          <label class="form-label">Tarif per KM (Rp) <span class="text-danger">*</span></label>
          <input
            v-model="displayTarif"
            type="text"
            class="form-control text-end"
            placeholder="Rp 0"
            @input="formatTarif"
            :class="{'is-invalid': errors.base_fare}"
          />
          <div class="invalid-feedback">{{ errors.base_fare }}</div>
          <div class="form-hint">Contoh: ketik 5000 → Rp 5.000</div>
        </div>

        <!-- Berlaku Mulai -->
        <div class="col-md-6">
          <label class="form-label">Berlaku Mulai <span class="text-danger">*</span></label>
          <input
            v-model="form.berlaku_mulai"
            type="date"
            class="form-control"
            :class="{'is-invalid': errors.berlaku_mulai}"
          />
          <div class="invalid-feedback">{{ errors.berlaku_mulai }}</div>
        </div>

        <!-- Minimum KM -->
        <div class="col-md-6">
          <label class="form-label">Minimum Kilometer <span class="text-danger">*</span></label>
          <div class="input-group">
            <input
              v-model="form.min_km"
              type="number"
              min="0"
              class="form-control"
              :class="{'is-invalid': errors.min_km}"
            />
            <span class="input-group-text">km</span>
          </div>
          <div class="form-hint text-danger" v-if="errors.min_km">{{ errors.min_km }}</div>
          <div class="form-hint" v-else>Pegawai dengan jarak ≤ min km tidak dapat tunjangan</div>
        </div>

        <!-- Maksimum KM -->
        <div class="col-md-6">
          <label class="form-label">Maksimum Kilometer <span class="text-danger">*</span></label>
          <div class="input-group">
            <input
              v-model="form.max_km"
              type="number"
              min="1"
              class="form-control"
              :class="{'is-invalid': errors.max_km}"
            />
            <span class="input-group-text">km</span>
          </div>
          <div class="form-hint text-danger" v-if="errors.max_km">{{ errors.max_km }}</div>
          <div class="form-hint" v-else>Jarak lebih dari max km tetap dihitung max km</div>
        </div>

        <!-- Preview Rumus -->
        <div class="col-12" v-if="form.base_fare && form.min_km && form.max_km">
          <div class="alert alert-info mb-0">
            <strong>Preview Rumus:</strong><br/>
            Tunjangan = Rp {{ formatRupiah(form.base_fare) }} × km × hari masuk<br/>
            <span class="text-muted small">
              Syarat: jarak > {{ form.min_km }} km, maks {{ form.max_km }} km, minimal 19 hari masuk
            </span>
          </div>
        </div>
      </div>
    </div>
    <div class="card-footer">
      <div class="d-flex gap-2">
        <button class="btn btn-primary" @click="simpan" :disabled="loading">
          <span v-if="loading" class="spinner-border spinner-border-sm me-1"></span>
          Simpan
        </button>
        <button class="btn btn-outline-primary" @click="$router.back()">Kembali</button>
      </div>
    </div>
  </div>

  <!-- Riwayat Setting -->
  <div class="card mt-3">
    <div class="card-header">
      <h3 class="card-title">Riwayat Setting</h3>
    </div>
    <div class="table-responsive">
      <table class="table table-vcenter">
        <thead>
          <tr>
            <th>Berlaku Mulai</th>
            <th class="text-end">Tarif/km</th>
            <th class="text-center">Min km</th>
            <th class="text-center">Max km</th>
          </tr>
        </thead>
        <tbody>
          <tr v-if="riwayat.length === 0">
            <td colspan="4" class="text-center text-muted py-3">Belum ada setting</td>
          </tr>
          <tr v-for="item in riwayat" :key="item.id">
            <td>{{ formatTanggal(item.berlaku_mulai) }}</td>
            <td class="text-end">Rp {{ formatRupiah(item.base_fare) }}</td>
            <td class="text-center">{{ item.min_km }} km</td>
            <td class="text-center">{{ item.max_km }} km</td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup>
const { get, post } = useApi();
const router = useRouter();

const form = reactive({
  base_fare: '',
  berlaku_mulai: '',
  min_km: 5,
  max_km: 25,
});

const errors     = reactive({});
const errorMsg   = ref('');
const successMsg = ref('');
const loading    = ref(false);
const riwayat    = ref([]);

// Format input tarif → otomatis format rupiah saat mengetik
const displayTarif = ref('');

const formatTarif = () => {
  // Ambil angka saja dari input
  const angka = displayTarif.value.replace(/[^0-9]/g, '');
  form.base_fare = angka;
  // Tampilkan dengan format rupiah
  if (angka) {
    displayTarif.value = 'Rp ' + Number(angka).toLocaleString('id-ID');
  } else {
    displayTarif.value = '';
  }
};

const formatRupiah = (angka) => {
  return Number(angka).toLocaleString('id-ID');
};

const formatTanggal = (tgl) => {
  if (!tgl) return '-';
  return new Date(tgl).toLocaleDateString('id-ID', {
    day: 'numeric', month: 'long', year: 'numeric'
  });
};

// Load riwayat setting
const fetchRiwayat = async () => {
  const result = await get('/tunjangan/setting');
  if (result?.ok && result.data.success) {
    riwayat.value = result.data.data;
  }
};

onMounted(() => {
  fetchRiwayat();
  // Set default berlaku mulai = hari ini
  form.berlaku_mulai = new Date().toISOString().split('T')[0];
});

// Simpan setting
const simpan = async () => {
  errorMsg.value  = '';
  successMsg.value = '';
  Object.keys(errors).forEach(k => delete errors[k]);

  if (!form.base_fare)     errors.base_fare = 'Tarif wajib diisi.';
  if (!form.berlaku_mulai) errors.berlaku_mulai = 'Tanggal berlaku wajib diisi.';
  if (!form.min_km)        errors.min_km = 'Minimum km wajib diisi.';
  if (!form.max_km)        errors.max_km = 'Maksimum km wajib diisi.';
  if (parseInt(form.min_km) >= parseInt(form.max_km)) {
    errors.min_km = 'Min km harus lebih kecil dari max km.';
  }

  if (Object.keys(errors).length > 0) return;

  loading.value = true;
  try {
    const result = await post('/tunjangan/setting', {
      base_fare:     form.base_fare,
      berlaku_mulai: form.berlaku_mulai,
      min_km:        form.min_km,
      max_km:        form.max_km,
    });

    if (result?.ok && result.data.success) {
      successMsg.value = 'Setting tunjangan berhasil disimpan!';
      displayTarif.value = '';
      form.base_fare = '';
      form.berlaku_mulai = new Date().toISOString().split('T')[0];
      form.min_km = 5;
      form.max_km = 25;
      fetchRiwayat();
    } else {
      errorMsg.value = result?.data?.message || 'Gagal menyimpan setting.';
    }
  } catch (e) {
    errorMsg.value = 'Terjadi kesalahan. Coba lagi.';
  } finally {
    loading.value = false;
  }
};
</script>