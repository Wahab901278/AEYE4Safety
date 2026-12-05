"use client"

import { useRouter } from 'next/navigation'
import RegisterPage from '../components/RegisterPage'
import { authAPI } from '../services/api'

export default function RegisterRoute() {
  const router = useRouter()

  const handleRegister = async (username, email, password) => {
    try {
      await authAPI.register(username, email, password)
      window.dispatchEvent(new Event('authChange'))
      
      router.push('/')
    } catch (error) {
      throw error
    }
  }

  const handleSwitchToLogin = () => {
    router.push('/login')
  }

  return <RegisterPage onRegister={handleRegister} onSwitchToLogin={handleSwitchToLogin} />
}
