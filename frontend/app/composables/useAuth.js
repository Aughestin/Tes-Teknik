export const useAuth = () => {
  const user  = useState('auth_user',  () => null);
  const token = useState('auth_token', () => null);

  const isLoggedIn   = computed(() => !!token.value);
  const isSuperadmin = computed(() => user.value?.id_role === 1);
  const isManagerHRD = computed(() => user.value?.id_role === 2);
  const isAdminHRD   = computed(() => user.value?.id_role === 3);

  const initAuth = () => {
    if (!process.client) return;
    const savedToken = localStorage.getItem('auth_token') || sessionStorage.getItem('auth_token');
    const savedUser  = localStorage.getItem('auth_user')  || sessionStorage.getItem('auth_user');
    if (savedToken) {
      token.value = savedToken;
      user.value  = savedUser ? JSON.parse(savedUser) : null;
    }
  };

  // Langsung init saat composable dipanggil (di client)
  if (process.client) {
    initAuth();
  }

  const setAuth = (tokenValue, userData, rememberMe = false) => {
    token.value = tokenValue;
    user.value  = userData;
    if (!process.client) return;
    const storage = rememberMe ? localStorage : sessionStorage;
    storage.setItem('auth_token', tokenValue);
    storage.setItem('auth_user',  JSON.stringify(userData));
  };

  const clearAuth = () => {
    token.value = null;
    user.value  = null;
    if (!process.client) return;
    localStorage.removeItem('auth_token');
    localStorage.removeItem('auth_user');
    sessionStorage.removeItem('auth_token');
    sessionStorage.removeItem('auth_user');
  };

  return {
    user, token,
    isLoggedIn, isSuperadmin, isManagerHRD, isAdminHRD,
    initAuth, setAuth, clearAuth,
  };
};