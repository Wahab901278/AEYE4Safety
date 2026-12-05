"use client";

import { useEffect, useMemo, useState } from "react";
import Link from "next/link";
import { profileAPI } from "../services/api";
import "./label-panel.css";


const FIELDS = [
  {
    id: "allergies",
    label: "Allergies",
    help: "Separate each one with a comma. Anything matching these is marked on the label and drops the safety score the furthest.",
    placeholder: "Peanuts, milk, shellfish",
    marked: true,
  },
  {
    id: "medicalConditions",
    label: "Medical conditions",
    help: "Coeliac disease, diabetes, high blood pressure, and so on.",
    placeholder: "Asthma, coeliac disease",
  },
  {
    id: "medications",
    label: "Medications",
    help: "Used to spot ingredients that interact with what you take.",
    placeholder: "Warfarin, metformin",
  },
  {
    id: "dietaryRestrictions",
    label: "Dietary restrictions",
    help: "Choices as well as needs — both are taken into account.",
    placeholder: "Vegetarian, halal, low sodium",
  },
];

const EMPTY = {
  allergies: "",
  medicalConditions: "",
  medications: "",
  dietaryRestrictions: "",
  age: "",
};

const toText = (v) => (Array.isArray(v) ? v.join(", ") : v || "");
const toList = (s) =>
  String(s || "")
    .split(",")
    .map((x) => x.trim())
    .filter(Boolean);

export default function ProfilePage({ user }) {
  const [values, setValues] = useState(EMPTY);
  const [saved, setSaved] = useState(EMPTY);
  const [loading, setLoading] = useState(Boolean(user?.id));
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");
  const [note, setNote] = useState("");

  useEffect(() => {
    if (!user?.id) {
      setLoading(false);
      return;
    }
    let live = true;
    (async () => {
      setLoading(true);
      setError("");
      try {
        const p = await profileAPI.getProfile();
        if (!live) return;
        const next = {
          allergies: toText(p.allergies),
          medicalConditions: toText(p.medical_conditions ?? p.medicalConditions),
          medications: toText(p.medications),
          dietaryRestrictions: toText(
            p.dietary_restrictions ?? p.dietaryRestrictions
          ),
          age: p.age ? String(p.age) : "",
        };
        setValues(next);
        setSaved(next);
      } catch (e) {
        if (!live) return;
        const raw = e?.message || "";
        setError(
          /401|authentication|token/i.test(raw)
            ? "Your session has expired. Sign in again to see your declaration."
            : `Your declaration couldn't be loaded. ${raw}`
        );
      } finally {
        if (live) setLoading(false);
      }
    })();
    return () => {
      live = false;
    };
  }, [user?.id]);

  const dirty = useMemo(
    () => JSON.stringify(values) !== JSON.stringify(saved),
    [values, saved]
  );

  const marked = useMemo(() => toList(values.allergies), [values.allergies]);
  const other = useMemo(
    () => [
      ...toList(values.medicalConditions),
      ...toList(values.medications),
      ...toList(values.dietaryRestrictions),
    ],
    [values]
  );

  const set = (id) => (e) => {
    setValues((v) => ({ ...v, [id]: e.target.value }));
    setNote("");
  };

  const save = async (e) => {
    e.preventDefault();
    setSaving(true);
    setError("");
    setNote("");
    try {
      await profileAPI.updateProfile({
        age: values.age ? Number.parseInt(values.age, 10) : null,
        allergies: toList(values.allergies),
        medical_conditions: toList(values.medicalConditions),
        medications: toList(values.medications),
        dietary_restrictions: toList(values.dietaryRestrictions),
      });
      setSaved(values);
      setNote("Declaration saved. Your next scan is checked against it.");
    } catch (err) {
      const raw = err?.message || "";
      setError(
        /failed to fetch|networkerror|load failed/i.test(raw)
          ? "The app couldn't reach the server, so nothing was saved. Try again."
          : raw || "Nothing was saved. Try again."
      );
    } finally {
      setSaving(false);
    }
  };

  
  if (!user?.id) {
    return (
      <div className="lbl-board lbl-board--narrow lbl-board--center">
        <article className="lbl-panel">
          <div className="lbl-rule lbl-rule--heavy" aria-hidden="true" />
          <div className="lbl-section" style={{ paddingTop: "1.5rem" }}>
            <h1 className="lbl-title">Sign in to declare</h1>
            <p className="lbl-lede">
              Your allergies, conditions and medications live here. Without
              them, a scan can only check the knowledge base.
            </p>
          </div>
          <div className="lbl-rule lbl-rule--mid" aria-hidden="true" />
          <div className="lbl-actions">
            <Link href="/login" className="lbl-btn">
              Sign in
            </Link>
            <Link href="/register" className="lbl-btn lbl-btn--quiet">
              Create an account
            </Link>
          </div>
        </article>
      </div>
    );
  }

  return (
    <div className="lbl-board">
      <div className="lbl-spread">
        <article className="lbl-panel">
          <header className="lbl-head">
            <div>
              <h1 className="lbl-name">{user.username}</h1>
              {user.email && <p className="lbl-sub">{user.email}</p>}
            </div>
          </header>

          <div className="lbl-rule lbl-rule--heavy" aria-hidden="true" />

          <div className="lbl-section" style={{ paddingTop: "1.375rem" }}>
            <h2 className="lbl-title">Your declaration</h2>
            <p className="lbl-lede">
              Every label you scan is read against this.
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
          {note && (
            <>
              <div className="lbl-rule lbl-rule--mid lbl-rule--clear" aria-hidden="true" />
              <p className="lbl-note lbl-note--good" role="status">
                {note}
              </p>
            </>
          )}

          <div className="lbl-rule lbl-rule--mid" aria-hidden="true" />

          {loading ? (
            <>
              <div className="lbl-wait" aria-hidden="true" />
              <p className="lbl-reason">Loading your declaration.</p>
            </>
          ) : (
            <form onSubmit={save} noValidate>
              <div className="lbl-section">
                {FIELDS.map((f) => (
                  <div className="lbl-field" key={f.id}>
                    <label className="lbl-label" htmlFor={f.id}>
                      {f.label}
                    </label>
                    <textarea
                      id={f.id}
                      name={f.id}
                      className="lbl-textarea"
                      rows={2}
                      placeholder={f.placeholder}
                      value={values[f.id]}
                      onChange={set(f.id)}
                      disabled={saving}
                    />
                    <p className="lbl-help">{f.help}</p>
                  </div>
                ))}

                <div className="lbl-field">
                  <label className="lbl-label" htmlFor="age">
                    Age
                  </label>
                  <input
                    id="age"
                    name="age"
                    className="lbl-input"
                    type="number"
                    inputMode="numeric"
                    min="0"
                    max="130"
                    style={{ maxWidth: "8rem" }}
                    value={values.age}
                    onChange={set("age")}
                    disabled={saving}
                  />
                </div>
              </div>

              {saving && <div className="lbl-wait" aria-hidden="true" />}

              <div className="lbl-rule lbl-rule--mid" aria-hidden="true" />
              {dirty || saving ? (
                <div className="lbl-actions">
                  <button type="submit" className="lbl-btn" disabled={saving}>
                    {saving ? "Saving" : "Save declaration"}
                  </button>
                  {!saving && (
                    <button
                      type="button"
                      className="lbl-btn lbl-btn--quiet"
                      onClick={() => {
                        setValues(saved);
                        setNote("");
                      }}
                    >
                      Undo changes
                    </button>
                  )}
                </div>
              ) : (
                <p
                  className="lbl-small"
                  style={{ padding: "0.875rem var(--gut) 1.125rem", margin: 0 }}
                >
                  Everything here is saved. Edit any field to save again.
                </p>
              )}
            </form>
          )}

        </article>

        <aside className="lbl-spread-aside">
          <article className="lbl-panel">
            <div className="lbl-rule lbl-rule--heavy" aria-hidden="true" />
            <div className="lbl-section" style={{ paddingTop: "1.25rem" }}>
              <div className="lbl-term">
                <span className="lbl-term-name">On every label you scan</span>
              </div>

              {marked.length > 0 ? (
                <>
                  <ul className="lbl-terms">
                    {marked.map((t) => (
                      <li key={t}>{t.toLowerCase()}</li>
                    ))}
                  </ul>
                  <p className="lbl-help">
                    Found in an ingredient list, each of these is marked like
                    this and the scan comes back unsafe.
                  </p>
                </>
              ) : (
                <p className="lbl-empty">
                  Nothing declared yet. Add your allergies above and they will
                  show here, exactly as they appear on a scanned label.
                </p>
              )}
            </div>

            {other.length > 0 && (
              <>
                <div className="lbl-rule lbl-rule--hair" aria-hidden="true" />
                <div className="lbl-section">
                  <div className="lbl-term">
                    <span className="lbl-term-name">Also weighed up</span>
                  </div>
                  <ul className="lbl-terms lbl-terms--quiet">
                    {other.map((t, i) => (
                      <li key={`${t}-${i}`}>{t.toLowerCase()}</li>
                    ))}
                  </ul>
                  <p className="lbl-help">
                    These shape the written assessment and what it suggests
                    instead.
                  </p>
                </div>
              </>
            )}

            <div className="lbl-rule lbl-rule--mid" aria-hidden="true" />
            <div className="lbl-actions">
              <Link href="/" className="lbl-btn">
                Scan a label
              </Link>
            </div>
          </article>
        </aside>
      </div>
    </div>
  );
}
