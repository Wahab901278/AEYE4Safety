const API_BASE_URL = process.env.NEXT_PUBLIC_API_URL || "http://localhost:8081/api"

const getToken = () => {
  if (typeof window !== "undefined") {
    return localStorage.getItem("access_token")
  }
  return null
}

const setTokens = accessToken => {
  if (typeof window !== "undefined" && accessToken) {
    localStorage.setItem("access_token", accessToken)
  }
}

const setUserData = userData => {
  if (typeof window !== "undefined") {
    localStorage.setItem("user_data", JSON.stringify(userData))
  }
}

const getUserData = () => {
  if (typeof window === "undefined") return null

  const stored = localStorage.getItem("user_data")
  if (!stored) return null

  try {
    return JSON.parse(stored)
  } catch {
    localStorage.removeItem("user_data")
    return null
  }
}

const clearTokens = () => {
  if (typeof window !== "undefined") {
    localStorage.removeItem("access_token")
    localStorage.removeItem("user_data")
  }
}

const readError = async (response, fallback) => {
  const data = await response.json().catch(() => ({}))
  return new Error(data.error || data.msg || fallback)
}

export const authAPI = {
  login: async (username, password) => {
    const response = await fetch(`${API_BASE_URL}/auth/login`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ username, password }),
    })

    if (!response.ok) throw await readError(response, "Login failed")

    const data = await response.json()
    setTokens(data.access_token || data.token)
    if (data.user) setUserData(data.user)
    return data
  },

  register: async (username, email, password) => {
    const response = await fetch(`${API_BASE_URL}/auth/register`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ username, email, password }),
    })

    if (!response.ok) throw await readError(response, "Registration failed")

    const data = await response.json()
    setTokens(data.access_token || data.token)
    if (data.user) setUserData(data.user)
    return data
  },

  getCurrentUser: async () => {
    const token = getToken()
    const response = await fetch(`${API_BASE_URL}/auth/profile`, {
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${token}`,
      },
    })

    if (!response.ok) throw await readError(response, "Failed to get user data")

    const data = await response.json()
    const user = data.user || data
    setUserData(user)
    return user
  },

  logout: () => {
    clearTokens()
  },
}

export const profileAPI = {
  getProfile: async () => {
    const token = getToken()
    const response = await fetch(`${API_BASE_URL}/auth/profile`, {
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${token}`,
      },
    })

    if (!response.ok) throw await readError(response, "Failed to get profile")

    const data = await response.json()
    return data.user || data
  },

  updateProfile: async profileData => {
    const token = getToken()
    const response = await fetch(`${API_BASE_URL}/auth/profile`, {
      method: "PUT",
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${token}`,
      },
      body: JSON.stringify(profileData),
    })

    if (!response.ok) throw await readError(response, "Failed to update profile")

    const data = await response.json()
    const user = data.user || data
    setUserData(user)
    return user
  },

  deleteProfile: async () => {
    clearTokens()
    return {}
  },
}

export const scanAPI = {
  scanProduct: async imageFile => {
    const token = getToken()
    const formData = new FormData()
    formData.append("image", imageFile)

    const headers = {}
    if (token) headers.Authorization = `Bearer ${token}`

    const response = await fetch(`${API_BASE_URL}/inference/analyze-image`, {
      method: "POST",
      headers,
      body: formData,
    })

    if (!response.ok) {
      const data = await response.json().catch(() => ({}))
      if (response.status === 401) {
        throw new Error("Please sign in before scanning.")
      }
      if (data.error?.includes("timeout")) {
        throw new Error("Analysis timed out. Try again with a clearer image.")
      }
      throw new Error(data.error || data.msg || "Failed to scan product")
    }

    return response.json()
  },
}

export const isAuthenticated = () => !!getToken()
export const getCachedUserData = getUserData
export const setCachedUserData = setUserData
export const clearUserData = clearTokens
