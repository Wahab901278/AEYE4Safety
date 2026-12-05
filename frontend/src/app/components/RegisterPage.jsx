"use client";

import { useState } from "react";
import Link from "next/link";
import "./label-panel.css";

const FIELDS = [
  {
    id: "username",
    label: "Username",
    type: "text",
    autoComplete: "username",
    help: "What you'll sign in with.",
  },
  { id: "email", label: "Email", type: "email", autoComplete: "email" },
  {
    id: "password",
    label: "Password",
    type: "password",
    autoComplete: "new-password",
  },
  {
    id: "confirmPassword",
    label: "Password again",
    type: "password",
    autoComplete: "new-password",
  },
];

export default function RegisterPage({ onRegister, onSwitchToLogin }) {
  const [values, setValues] = useState({
    username: "",
    email: "",
    password: "",
    confirmPassword: "",
  });
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");

  const set = (id) => (e) =>
    setValues((v) => ({ ...v, [id]: e.target.value }));

  const handleSubmit = async (e) => {
    e.preventDefault();
    const { username, email, password, confirmPassword } = values;

    if (!username || !email || !password || !confirmPassword) {
      setError("Fill in every field to create your account.");
      return;
    }
    if (password !== confirmPassword) {
      setError("The two passwords don't match. Retype them.");
      return;
    }

    setLoading(true);
    setError("");
    try {
      await onRegister(username, email, password);
    } catch (err) {
      const raw = err?.message || "";
      setError(
        /failed to fetch|networkerror|load failed/i.test(raw)
          ? "The app couldn't reach the server. Check your connection and try again."
          : raw || "The account couldn't be created. Try again."
      );
      setLoading(false);
    }
  };

  return (
    <div className="lbl-board lbl-board--narrow lbl-board--center">
      <article className="lbl-panel">
        <div className="lbl-rule lbl-rule--heavy" aria-hidden="true" />

        <div className="lbl-section" style={{ paddingTop: "1.5rem", paddingBottom: "1.25rem" }}>
          <h1 className="lbl-title">Create an account</h1>
          <p className="lbl-lede">
            Next you'll declare your allergies, conditions and medications.
            Every label you scan gets checked against them.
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
            {FIELDS.map((f) => (
              <div className="lbl-field" key={f.id}>
                <label className="lbl-label" htmlFor={f.id}>
                  {f.label}
                </label>
                <input
                  id={f.id}
                  name={f.id}
                  className="lbl-input"
                  type={f.type}
                  autoComplete={f.autoComplete}
                  autoCapitalize="none"
                  autoCorrect="off"
                  required
                  value={values[f.id]}
                  onChange={set(f.id)}
                  disabled={loading}
                />
                {f.help && <p className="lbl-help">{f.help}</p>}
              </div>
            ))}
          </div>

          {loading && <div className="lbl-wait" aria-hidden="true" />}

          <div className="lbl-rule lbl-rule--mid" aria-hidden="true" />
          <div className="lbl-actions">
            <button type="submit" className="lbl-btn lbl-btn--block" disabled={loading}>
              {loading ? "Creating your account" : "Create account"}
            </button>
          </div>
        </form>

        <div className="lbl-rule lbl-rule--hair" aria-hidden="true" />
        <p className="lbl-small" style={{ padding: "0.875rem var(--gut) 1.125rem", margin: 0 }}>
          Already have an account?{" "}
          <Link
            href="/login"
            onClick={onSwitchToLogin}
            style={{ color: "var(--ink)", fontWeight: 700 }}
          >
            Sign in
          </Link>
          .
        </p>
      </article>
    </div>
  );
}
