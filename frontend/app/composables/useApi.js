// app/composables/useApi.js
// Helper untuk panggil API backend
// Otomatis sertakan JWT token di setiap request

export const useApi = () => {
  const config = useRuntimeConfig()
  const baseURL = config.public.apiBase

  const getToken = () => {
    if (process.client) {
      return localStorage.getItem('auth_token') || sessionStorage.getItem('auth_token')
    }
    return null
  }

  // Fungsi utama fetch ke API
  const api = async (endpoint, options = {}) => {
    const token = getToken()

    const headers = {
      'Content-Type': 'application/json',
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
      ...options.headers,
    }

    try {
      const response = await fetch(`${baseURL}${endpoint}`, {
        ...options,
        headers,
        body: options.body ? JSON.stringify(options.body) : undefined,
      })

      const data = await response.json()

      // Token expired → auto logout & redirect ke login
      if (response.status === 401 && data.expired) {
        if (process.client) {
          localStorage.removeItem('auth_token')
          localStorage.removeItem('auth_user')
          sessionStorage.removeItem('auth_token')
          sessionStorage.removeItem('auth_user')
        }
        navigateTo('/login')
        return null
      }

      return { ok: response.ok, status: response.status, data }
    } catch (error) {
      console.error(`API error [${endpoint}]:`, error)
      return {
        ok: false,
        status: 500,
        data: { success: false, message: 'Koneksi ke server gagal. Pastikan server backend menyala.' }
      }
    }
  }

  // Shorthand methods
  const get = (endpoint, params = {}) => {
    const qs = new URLSearchParams(params).toString()
    return api(`${endpoint}${qs ? '?' + qs : ''}`, { method: 'GET' })
  }

  const post = (endpoint, body) => api(endpoint, { method: 'POST', body })
  const put  = (endpoint, body) => api(endpoint, { method: 'PUT',  body })
  const patch = (endpoint, body) => api(endpoint, { method: 'PATCH', body })
  const del  = (endpoint, body) => api(endpoint, { method: 'DELETE', body })

  return { get, post, put, patch, del }
}
