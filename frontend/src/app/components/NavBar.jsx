"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { isAuthenticated, authAPI } from "../services/api";
import { useState, useEffect } from "react";

export default function NavBar() {
  const pathname = usePathname();
  const [mobileOpen, setMobileOpen] = useState(false);
  const [auth, setAuth] = useState(false);
  const [isClient, setIsClient] = useState(false);
  const [isLoading, setIsLoading] = useState(true);


  useEffect(() => {
    const initializeAuth = async () => {
      setIsClient(true);
      setIsLoading(true);


      await new Promise((resolve) => setTimeout(resolve, 100));

      setAuth(isAuthenticated());
      setIsLoading(false);
    };

    initializeAuth();


    const handleStorageChange = () => {
      setAuth(isAuthenticated());
    };

    window.addEventListener("storage", handleStorageChange);


    const handleAuthChange = () => {
      setAuth(isAuthenticated());
    };

    window.addEventListener("authChange", handleAuthChange);

    return () => {
      window.removeEventListener("storage", handleStorageChange);
      window.removeEventListener("authChange", handleAuthChange);
    };
  }, [pathname]);

  const mobileRow =
    "block w-full text-left px-4 py-3 text-base font-semibold border-t border-black min-h-12 flex items-center";

  const isActiveMobile = (href) =>
    pathname === href ? "text-black bg-[#f2f0ea]" : "text-neutral-600";

  const isActive = (href) =>
    pathname === href
      ? "text-black border-b-2 border-black"
      : "text-neutral-500 hover:text-black border-b-2 border-transparent";

  const handleLogout = () => {
    authAPI.logout();
    setAuth(false);

    window.location.href = "/";
  };

  return (
    <nav
      className="bg-white border-b border-black sticky top-0 z-50"
      style={{ fontFamily: 'var(--font-archivo), "Archivo", sans-serif' }}
    >
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex justify-between h-16">
          <div className="flex items-center">
            <Link
              href="/"
              className="text-2xl text-black flex items-center min-h-12 pr-2"
              style={{
                fontFamily: 'var(--font-archivo), "Archivo", sans-serif',
                fontWeight: 900,
                fontStretch: "62%",
                letterSpacing: "-0.01em",
              }}
            >
              AEye4Safety
            </Link>
          </div>

          <div className="hidden md:flex items-center space-x-8">
            <Link
              href="/"
              className={`px-1 py-3 min-h-12 flex items-center text-sm font-semibold transition-colors ${isActive(
                "/"
              )}`}
            >
              Scan
            </Link>
            <Link
              href="/profile"
              className={`px-1 py-3 min-h-12 flex items-center text-sm font-semibold transition-colors ${isActive(
                "/profile"
              )}`}
            >
              Profile
            </Link>
            {isClient && !isLoading && (
              <>
                {auth ? (
                  <button
                    onClick={handleLogout}
                    className="px-1 py-3 min-h-12 flex items-center text-sm font-semibold text-neutral-500 hover:text-black transition-colors"
                  >
                    Sign out
                  </button>
                ) : (
                  <>
                    <Link
                      href="/login"
                      className={`px-1 py-3 min-h-12 flex items-center text-sm font-semibold transition-colors ${isActive(
                        "/login"
                      )}`}
                    >
                      Sign in
                    </Link>
                    <Link
                      href="/register"
                      className={`px-1 py-3 min-h-12 flex items-center text-sm font-semibold transition-colors ${isActive(
                        "/register"
                      )}`}
                    >
                      Register
                    </Link>
                  </>
                )}
              </>
            )}
            {isLoading && (
              <div className="flex items-center space-x-4">
                <div className="animate-pulse bg-gray-200 h-8 w-16 rounded-md"></div>
                <div className="animate-pulse bg-gray-200 h-8 w-16 rounded-md"></div>
              </div>
            )}
          </div>

          <div className="md:hidden flex items-center">
            <button
              onClick={() => setMobileOpen(!mobileOpen)}
              className="inline-flex items-center justify-center p-3 -mr-2 min-h-12 min-w-12 text-black hover:bg-[#f2f0ea] focus:outline-none focus:ring-2 focus:ring-inset focus:ring-black transition-colors"
              aria-expanded={mobileOpen}
            >
              <span className="sr-only">Open main menu</span>
              <svg
                className={`${mobileOpen ? "hidden" : "block"} h-6 w-6`}
                xmlns="http://www.w3.org/2000/svg"
                fill="none"
                viewBox="0 0 24 24"
                stroke="currentColor"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M4 6h16M4 12h16M4 18h16"
                />
              </svg>
              <svg
                className={`${mobileOpen ? "block" : "hidden"} h-6 w-6`}
                xmlns="http://www.w3.org/2000/svg"
                fill="none"
                viewBox="0 0 24 24"
                stroke="currentColor"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M6 18L18 6M6 6l12 12"
                />
              </svg>
            </button>
          </div>
        </div>
      </div>

      <div
        className={`md:hidden transition-all duration-300 ease-in-out ${
          mobileOpen
            ? "max-h-96 opacity-100"
            : "max-h-0 opacity-0 overflow-hidden"
        }`}
      >
        <div className="bg-white border-t-4 border-black">
          <Link
            href="/"
            onClick={() => setMobileOpen(false)}
            className={`${mobileRow} ${isActiveMobile("/")}`}
          >
            Scan
          </Link>
          <Link
            href="/profile"
            onClick={() => setMobileOpen(false)}
            className={`${mobileRow} ${isActiveMobile("/profile")}`}
          >
            Profile
          </Link>
          {isClient && !isLoading && (
            <>
              {auth ? (
                <button
                  onClick={() => {
                    handleLogout();
                    setMobileOpen(false);
                  }}
                  className={`${mobileRow} text-neutral-600`}
                >
                  Sign out
                </button>
              ) : (
                <>
                  <Link
                    href="/login"
                    onClick={() => setMobileOpen(false)}
                    className={`${mobileRow} ${isActiveMobile("/login")}`}
                  >
                    Sign in
                  </Link>
                  <Link
                    href="/register"
                    onClick={() => setMobileOpen(false)}
                    className={`${mobileRow} ${isActiveMobile("/register")}`}
                  >
                    Register
                  </Link>
                </>
              )}
            </>
          )}
          {isLoading && (
            <div className="px-3 py-2">
              <div className="animate-pulse bg-gray-200 h-8 w-20 rounded-md"></div>
            </div>
          )}
        </div>
      </div>
    </nav>
  );
}
