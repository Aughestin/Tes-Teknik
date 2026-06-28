<template>
  <form @submit.prevent="handleLogin">

    <!-- Alert error -->
    <div v-if="errorMsg" class="alert alert-danger py-2 mb-3">
      {{ errorMsg }}
    </div>

    <!-- Username / Email / No HP -->
    <div class="mb-2">
      <input
        v-model="form.identifier"
        type="text"
        class="form-control py-3 border-0 bg-light text-dark"
        :class="{ 'is-invalid': errors.identifier }"
        placeholder="Username / Email / No. HP"
        autocomplete="username"
      />
      <div class="invalid-feedback">{{ errors.identifier }}</div>
    </div>

    <!-- Password -->
    <div class="mb-2">
      <div class="input-group">
        <input
          v-model="form.password"
          :type="showPassword ? 'text' : 'password'"
          class="form-control py-3 border-0 bg-light text-dark"
          :class="{ 'is-invalid': errors.password }"
          placeholder="Password"
          autocomplete="current-password"
        />
        <button
          type="button"
          class="btn btn-outline-secondary"
          @click="showPassword = !showPassword"
        >
          {{ showPassword ? '🙈' : '👁️' }}
        </button>
        <div class="invalid-feedback">{{ errors.password }}</div>
      </div>
    </div>

    <!-- Remember Me -->
    <div class="mb-3">
      <label class="form-check">
        <input v-model="form.rememberMe" type="checkbox" class="form-check-input" />
        <span class="form-check-label">
          Remember Me
          <span class="text-muted small">(jika tidak dicentang, sesi habis 3 menit)</span>
        </span>
      </label>
    </div>

    <!-- Captcha -->
    <div class="mb-3">
      <label class="form-label fw-semibold">Kode Keamanan (Captcha)</label>

      <!-- Kotak tampilan captcha -->
      <div class="d-flex align-items-center gap-2 mb-2">
        <div
          class="px-4 py-2 rounded text-white fw-bold fs-4 user-select-none"
          style="background:#1a1a2e; letter-spacing: 10px; font-family: monospace; min-width: 160px; text-align:center;"
        >
          {{ captchaText }}
        </div>
        <button
          type="button"
          class="btn btn-sm btn-outline-secondary"
          @click="refreshCaptcha"
          title="Refresh captcha"
          :disabled="loadingCaptcha"
        >
          🔄
        </button>
      </div>

      <input
        v-model="form.captcha"
        type="text"
        class="form-control py-3 border-0 bg-light text-dark"
        :class="{ 'is-invalid': errors.captcha }"
        placeholder="Ketik kode di atas"
        maxlength="5"
        style="text-transform: uppercase; letter-spacing: 4px;"
      />
      <div class="invalid-feedback">{{ errors.captcha }}</div>
    </div>

    <!-- Tombol Login -->
    <div class="d-grid mt-4">
      <button
        class="btn btn-primary text-uppercase shadow py-3"
        type="submit"
        :disabled="loading || loadingCaptcha"
      >
        <span v-if="loading" class="spinner-border spinner-border-sm me-2"></span>
        {{ loading ? 'Memproses...' : 'Masuk' }}
      </button>
    </div>

  </form>
</template>

<script setup>
const { post } = useApi()
const { setAuth } = useAuth()
const router = useRouter()

// State form
const form = reactive({
  identifier: '',
  password: '',
  captcha: '',
  rememberMe: false,
})

const errors      = reactive({})
const errorMsg    = ref('')
const loading     = ref(false)
const showPassword = ref(false)

// ===== CAPTCHA =====
const captchaText    = ref('')
const loadingCaptcha = ref(false)

// Ambil captcha baru dari backend
const refreshCaptcha = async () => {
  loadingCaptcha.value = true
  form.captcha = ''
  try {
    const result = await post('/auth/captcha', {})
    if (result?.data?.success) {
      captchaText.value = result.data.captcha
    }
  } catch (e) {
    console.error('Gagal ambil captcha:', e)
  } finally {
    loadingCaptcha.value = false
  }
}

// Ambil captcha saat komponen pertama kali dimuat
onMounted(() => {
  refreshCaptcha()
})

// ===== VALIDASI =====
const validate = () => {
  // Bersihkan error lama
  Object.keys(errors).forEach(k => delete errors[k])

  if (!form.identifier.trim()) {
    errors.identifier = 'Username / Email / No. HP wajib diisi.'
  }
  if (!form.password) {
    errors.password = 'Password wajib diisi.'
  }
  if (!form.captcha.trim()) {
    errors.captcha = 'Kode captcha wajib diisi.'
  }

  return Object.keys(errors).length === 0
}

// ===== HANDLE LOGIN =====
const handleLogin = async () => {
  errorMsg.value = ''
  if (!validate()) return

  loading.value = true
  try {
    const result = await post('/auth/login', {
      identifier: form.identifier.trim(),
      password:   form.password,
      captcha:    form.captcha.toUpperCase().trim(),
      captchaToken: captchaText.value, // token asli dari backend untuk diverifikasi
      rememberMe: form.rememberMe,
    })

if (result?.ok && result.data.success) {
  // Simpan token & data user
  setAuth(result.data.token, result.data.user, form.rememberMe)

  // Reload navbar supaya nama & role langsung muncul
  await nextTick();
  if (window.__reloadNavbar) window.__reloadNavbar();

  // Kalau tidak remember me → pasang countdown 3 menit auto logout
  if (!form.rememberMe) {
    startSessionTimer(result.data.expiresIn || 180)
  }
  
      // Redirect ke dashboard
      router.push('/')
    } else {
      errorMsg.value = result?.data?.message || 'Login gagal. Periksa kembali data Anda.'
      refreshCaptcha()
    }
  } catch (err) {
    errorMsg.value = 'Terjadi kesalahan. Pastikan server backend menyala.'
    refreshCaptcha()
  } finally {
    loading.value = false
  }
}

// ===== SESSION TIMER =====
// Auto logout setelah N detik jika tidak centang remember me
const startSessionTimer = (detik) => {
  setTimeout(() => {
    if (window.__startSessionCountdown) {
      window.__startSessionCountdown(detik);
    }
  }, 100);
};
</script>
