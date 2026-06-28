export default defineNuxtRouteMiddleware((to) => {
  if (process.server) return;

  const { isLoggedIn, initAuth } = useAuth();
  initAuth();

  const publicPages = ['/login', '/register'];
  const isPublicPage = publicPages.some(p => to.path.startsWith(p));

  if (!isLoggedIn.value && !isPublicPage) {
    return navigateTo('/login');
  }

  if (isLoggedIn.value && isPublicPage) {
    return navigateTo('/');
  }
});