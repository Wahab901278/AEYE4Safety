"use client"

import { useRouter } from 'next/navigation'
import LoginPage from '../components/LoginPage'
import { authAPI } from '../services/api'

export default function LoginRoute() {
  const router = useRouter()

  const handleLogin = async (username, password) => {
    try {
      await authAPI.login(username, password)
      window.dispatchEvent(new Event('authChange'))
      
      router.push('/')
    } catch (error) {
      throw error
    }
  }

  const handleSwitchToRegister = () => {
    router.push('/register')
  }

  return <LoginPage onLogin={handleLogin} onSwitchToRegister={handleSwitchToRegister} />
}
