"use client";

import { useState } from "react";
import Link from "next/link";
import "./label-panel.css";

export default function LoginPage({ onLogin, onSwitchToRegister }) {
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");

  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!username || !password) return;
    setLoading(true);
    setError("");
    try {
      await onLogin(username, password);
    } catch (err) {
      const raw = err?.message || "";
      setError(
        /failed to fetch|networkerror|load failed/i.test(raw)
          ? "The app couldn't reach the server. Check your connection and try again."
          : raw || "Those details weren't recognised. Check them and try again."
      );
      setLoading(false);
    }
  };

  return (
    <div className="lbl-board lbl-board--narrow lbl-board--center">
      <article className="lbl-panel">
        <div className="lbl-rule lbl-rule--heavy" aria-hidden="true" />

        <div className="lbl-section" style={{ paddingTop: "1.5rem", paddingBottom: "1.25rem" }}>
          <h1 className="lbl-title">Sign in</h1>
          <p className="lbl-lede">
            Your allergies, conditions and medications are what every scan is
            checked against.
          </p>
        </div>

        {error && (
          <>
            <div className="lbl-rule lbl-rule--mid lbl-rule--flag" aria-hidden="true" />
            <p className="lbl-note lbl-note--bad" role="alert">
              {error}
            </p>
          </>
        )}

        <div className="lbl-rule lbl-rule--mid" aria-hidden="true" />

        <form onSubmit={handleSubmit} noValidate>
          <div className="lbl-section">
            <div className="lbl-field">
              <label className="lbl-label" htmlFor="username">
                Username or email
              </label>
              <input
                id="username"
                name="username"
                className="lbl-input"
                type="text"
                autoComplete="username"
                autoCapitalize="none"
                autoCorrect="off"
                required
                value={username}
                onChange={(e) => setUsername(e.target.value)}
                disabled={loading}
              />
            </div>

            <div className="lbl-field">
              <label className="lbl-label" htmlFor="password">
                Password
              </label>
              <input
                id="password"
                name="password"
                className="lbl-input"
                type="password"
                autoComplete="current-password"
                required
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                disabled={loading}
              />
            </div>
          </div>

          {loading && <div className="lbl-wait" aria-hidden="true" />}

          <div className="lbl-rule lbl-rule--mid" aria-hidden="true" />
          <div className="lbl-actions">
            <button type="submit" className="lbl-btn lbl-btn--block" disabled={loading}>
              {loading ? "Signing in" : "Sign in"}
            </button>
          </div>
        </form>

        <div className="lbl-rule lbl-rule--hair" aria-hidden="true" />
        <p className="lbl-small" style={{ padding: "0.875rem var(--gut) 1.125rem", margin: 0 }}>
          No account yet?{" "}
          <Link
            href="/register"
            onClick={onSwitchToRegister}
            style={{ color: "var(--ink)", fontWeight: 700 }}
          >
            Create one
          </Link>
          . You can scan without an account, but nothing will be checked against
          your own health profile.
        </p>
      </article>
    </div>
  );
}
