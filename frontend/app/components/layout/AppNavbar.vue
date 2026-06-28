<template>
  <div class="sticky-top" id="navbar">
    <header class="navbar navbar-expand-md d-none d-lg-flex d-print-none">
      <div class="container-xl">
        <button class="navbar-toggler sidebar-toggler" type="button" @click="toggleSidebar" aria-label="Toggle sidebar">
          <span class="navbar-toggler-icon"></span>
        </button>

        <div class="navbar-nav flex-row order-md-last align-items-center">

          <!-- Countdown Timer -->
          <div v-if="countdown > 0" class="nav-item me-3">
            <span class="badge fs-6 px-2 py-1" :class="countdown <= 60 ? 'bg-danger' : 'bg-warning text-dark'">
              ⏱ {{ formatCountdown }}
            </span>
          </div>

          <!-- Dark Mode Toggle -->
          <div class="nav-item d-none d-md-flex me-3">
            <button class="btn btn-toggle-theme btn-icon" @click="toggleTheme">
              <i v-if="isDark" class="ti ti-sun"></i>
              <i v-else class="ti ti-moon"></i>
            </button>
          </div>

          <!-- Notifikasi -->
          <div class="nav-item dropdown me-2">
            <a href="#" class="nav-link px-0" data-bs-toggle="dropdown" tabindex="-1">
              <i class="ti ti-bell icon"></i>
            </a>
            <div class="dropdown-menu dropdown-menu-arrow dropdown-menu-end dropdown-menu-card">
              <div class="card">
                <div class="card-header">
                  <h3 class="card-title">Notifikasi</h3>
                </div>
                <div class="list-group list-group-flush">
                  <div class="list-group-item">
                    <p class="text-body d-block mb-0">Belum ada notifikasi.</p>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- User Profile -->
          <div class="nav-item dropdown">
            <a href="#" class="nav-link d-flex lh-1 text-reset p-0 align-items-center" data-bs-toggle="dropdown">
              <span class="avatar avatar-sm bg-primary text-white d-flex align-items-center justify-content-center"
                style="font-size:1rem;font-weight:600;width:32px;height:32px;border-radius:50%;">
                {{ userData.initials }}
              </span>
              <div class="d-none d-xl-block ps-2">
                <div>{{ userData.nama }}</div>
                <div class="mt-1 small text-secondary">{{ userData.role }}</div>
              </div>
            </a>
            <div class="dropdown-menu dropdown-menu-end dropdown-menu-arrow">
              <div class="dropdown-item" style="cursor:default;">
                <div class="fw-semibold">{{ userData.nama }}</div>
                <div class="small text-muted">{{ userData.username }}</div>
              </div>
              <div class="dropdown-divider"></div>
              <a href="#" class="dropdown-item text-danger" @click.prevent="handleLogout">
                <i class="ti ti-logout me-2"></i>Keluar
              </a>
            </div>
          </div>

        </div>
      </div>
    </header>
  </div>
</template>

<script setup>
import { useSidebar } from "@/composables/useSidebar";

const { isDark, toggleTheme } = useTheme();
const { toggleSidebar } = useSidebar();
const { post } = useApi();
const router = useRouter();

// Ambil data user langsung dari storage — computed supaya selalu fresh
const userData = computed(() => {
  if (!process.client) return { nama: '', username: '', role: '', initials: 'U' };
  const raw = sessionStorage.getItem('auth_user') || localStorage.getItem('auth_user');
  if (!raw) return { nama: '', username: '', role: '', initials: 'U' };
  const u = JSON.parse(raw);
  const roles = { 1: 'Superadmin', 2: 'Manager HRD', 3: 'Admin HRD' };
  const nama = u.nama || '';
  return {
    nama,
    username: u.username || '',
    role: roles[u.id_role] || '',
    initials: nama.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || 'U',
  };
});

// ===== COUNTDOWN =====
const countdown = ref(0);
let countdownInterval = null;

const formatCountdown = computed(() => {
  const m = Math.floor(countdown.value / 60);
  const s = countdown.value % 60;
  return `${m}:${s.toString().padStart(2, '0')}`;
});

const startCountdown = (detik) => {
  countdown.value = detik;
  clearInterval(countdownInterval);
  countdownInterval = setInterval(() => {
    countdown.value--;
    if (countdown.value <= 0) {
      clearInterval(countdownInterval);
      handleLogout();
    }
  }, 1000);
};

onMounted(() => {
  window.__startSessionCountdown = startCountdown;
});

onUnmounted(() => {
  clearInterval(countdownInterval);
});

// ===== LOGOUT =====
const handleLogout = async () => {
  clearInterval(countdownInterval);
  countdown.value = 0;
  const { clearAuth } = useAuth();
  await post('/auth/logout', {});
  clearAuth();
  router.push('/login');
};
</script>