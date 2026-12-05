"use client"

import { useState, useEffect } from 'react'
import { useRouter } from 'next/navigation'
import ProfilePage from '../components/ProfilePage'
import LoadingSpinner from '../components/LoadingSpinner'
import { authAPI, isAuthenticated } from '../services/api'

export default function ProfileRoute() {
  const router = useRouter()
  const [user, setUser] = useState(null)
  const [loading, setLoading] = useState(true)
  const [refreshKey, setRefreshKey] = useState(0)

  useEffect(() => {
    const checkAuth = async () => {
      setLoading(true)
      setUser(null)
      
      if (isAuthenticated()) {
        try {
          const userData = await authAPI.getCurrentUser()
          setUser(userData)
        } catch (error) {
          authAPI.logout()
          setUser(null)
        }
      }
      setLoading(false)
    }

    checkAuth()
  }, [])

  useEffect(() => {
    const handleFocus = () => {
      if (isAuthenticated() && user) {
        setRefreshKey(prev => prev + 1)
      }
    }

    window.addEventListener('focus', handleFocus)
    return () => window.removeEventListener('focus', handleFocus)
  }, [user])

  const handleLogout = () => {
    authAPI.logout()
    setUser(null)
    router.push('/')
  }

  if (loading) {
    return <LoadingSpinner message="Loading your declaration" />
  }

  return (
    <ProfilePage
      key={refreshKey}
      user={user}
      onLogout={handleLogout}
      onNavigateToLogin={() => router.push('/login')}
      onNavigateToRegister={() => router.push('/register')}
    />
  )
}
