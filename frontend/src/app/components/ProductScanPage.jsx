"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import { scanAPI } from "../services/api";
import {
  readScan,
  parseAnalysis,
  parseWarnings,
  markIngredients,
  verdict,
} from "./labelData";
import "./label-panel.css";

const Rule = ({ weight = "hair", tone }) => (
  <div
    className={`lbl-rule lbl-rule--${weight}${tone ? ` lbl-rule--${tone}` : ""}`}
    aria-hidden="true"
  />
);

function IngredientLine({ items }) {
  return (
    <p className="lbl-list">
      {items.map((it, i) => (
        <span key={`${it.name}-${i}`}>
          {it.mark ? (
            <span className={it.mark === "flag" ? "lbl-mark" : "lbl-mark lbl-mark--risk"}>
              {it.name.toLowerCase()}
            </span>
          ) : (
            it.name.toLowerCase()
          )}
          {i < items.length - 1 ? ", " : ""}
        </span>
      ))}
    </p>
  );
}

function Verdict({ scan, photo }) {
  const rows = useMemo(() => parseWarnings(scan.warnings, scan.detected), [scan]);
  const items = useMemo(
    () => markIngredients(scan.detected, scan.matched, rows),
    [scan, rows]
  );
  const v = useMemo(() => verdict(scan, rows), [scan, rows]);
  const { assessment, recommendations } = useMemo(
    () => parseAnalysis(scan.analysis),
    [scan]
  );

  return (
    <article className="lbl-panel lbl-settled">
      <header className="lbl-head">
        {photo ? (
          <img className="lbl-shot" src={photo} alt="The label you photographed" />
        ) : (
          <div className="lbl-shot" aria-hidden="true" />
        )}
        <div>
          <h1 className="lbl-name">{scan.productName || "Unnamed product"}</h1>
          {scan.scanId != null && <p className="lbl-sub">Scan {scan.scanId}</p>}
        </div>
      </header>

      <Rule weight="heavy" tone={v.tone === "clear" ? "clear" : undefined} />

      <div className="lbl-verdict">
        <h2
          className={`lbl-verdict-word${
            v.tone === "clear" ? " lbl-verdict-word--clear" : ""
          }`}
          style={{ whiteSpace: "pre-line" }}
        >
          {v.word}
        </h2>
      </div>

      <Rule weight="mid" tone={v.tone === "clear" ? "clear" : undefined} />
      <p className="lbl-reason">{v.reason}</p>

      {items.length > 0 && (
        <>
          <Rule weight="hair" />
          <section className="lbl-section">
            <div className="lbl-term">
              <span className="lbl-term-name">Ingredients</span>
              <span className="lbl-term-note">read from your photo</span>
            </div>
            <IngredientLine items={items} />
          </section>
        </>
      )}

      {rows.length > 0 && (
        <>
          <Rule weight="mid" />
          <section>
            <div className="lbl-section" style={{ paddingBottom: 0 }}>
              <div className="lbl-term" style={{ marginBottom: "0.625rem" }}>
                <span className="lbl-term-name">
                  {rows.length === 1 ? "1 ingredient flagged" : `${rows.length} ingredients flagged`}
                </span>
              </div>
            </div>
            <div className="lbl-conflicts">
              {rows.map((r) => (
                <div className="lbl-conflict" key={r.name}>
                  <span className="lbl-conflict-name">{r.name.toLowerCase()}</span>
                  <span
                    className={`lbl-conflict-why${
                      r.kind === "allergy" ? "" : " lbl-conflict-why--risk"
                    }`}
                  >
                    {r.why}
                  </span>
                  {r.detail && <span className="lbl-conflict-detail">{r.detail}</span>}
                </div>
              ))}
            </div>
          </section>
        </>
      )}

      {assessment.length > 0 && (
        <>
          <Rule weight="hair" />
          <section className="lbl-section">
            <div className="lbl-term">
              <span className="lbl-term-name">Why</span>
            </div>
            <ul className="lbl-points">
              {assessment.map((a, i) => (
                <li key={i}>{a}</li>
              ))}
            </ul>
          </section>
        </>
      )}

      {recommendations.length > 0 && (
        <>
          <Rule weight="hair" />
          <section className="lbl-section">
            <div className="lbl-term">
              <span className="lbl-term-name">What to do</span>
            </div>
            <ul className="lbl-points">
              {recommendations.map((r, i) => (
                <li key={i}>{r}</li>
              ))}
            </ul>
          </section>
        </>
      )}

      <Rule weight="mid" />
      <div className="lbl-foot">
        {scan.score != null && (
          <div className="lbl-foot-row">
            <span className="lbl-foot-name">Safety score</span>
            <span className="lbl-foot-value lbl-foot-value--big">
              {scan.score}
              <span className="lbl-foot-name" style={{ fontSize: "0.8125rem" }}>
                /100
              </span>
            </span>
          </div>
        )}
        <div className="lbl-foot-row">
          <span className="lbl-foot-name">Ingredients read</span>
          <span className="lbl-foot-value">{scan.detected.length}</span>
        </div>
        {!scan.personalized && (
          <p className="lbl-small">
            This scan was not checked against a health profile. Sign in and fill
            in your allergies, conditions and medications to have every scan
            judged against them.
          </p>
        )}
        {scan.model && (
          <p className="lbl-small">
            Label read by {scan.model}
            {scan.seconds != null ? ` in ${Number(scan.seconds).toFixed(1)} seconds` : ""}.
          </p>
        )}
      </div>
    </article>
  );
}

export default function ProductScanPage() {
  const [file, setFile] = useState(null);
  const [photo, setPhoto] = useState(null);
  const [state, setState] = useState("idle");
  const [scan, setScan] = useState(null);
  const [error, setError] = useState("");
  const [over, setOver] = useState(false);
  const inputRef = useRef(null);

  useEffect(() => {
    if (!file) return setPhoto(null);
    const url = URL.createObjectURL(file);
    setPhoto(url);
    return () => URL.revokeObjectURL(url);
  }, [file]);

  const take = (f) => {
    if (!f) return;
    setFile(f);
    setScan(null);
    setError("");
    setState("idle");
  };

  const read = async () => {
    if (!file) return;
    setState("pressing");
    setError("");
    try {
      const payload = await scanAPI.scanProduct(file);
      setScan(readScan(payload));
      setState("done");
    } catch (e) {
      const raw = e?.message || "";
      const network = /failed to fetch|networkerror|load failed/i.test(raw);
      setError(
        network
          ? "The app couldn't reach the server. Check your connection and try again."
          : raw || "The label could not be read."
      );
      setState("error");
    }
  };

  const startOver = () => {
    setFile(null);
    setScan(null);
    setError("");
    setState("idle");
    if (inputRef.current) inputRef.current.value = "";
  };

  const short = state !== "done";

  return (
    <div className={`lbl-board${short ? " lbl-board--center" : ""}`}>
      {state === "done" && scan ? (
        <div className="lbl-spread">
          <div>
            <Verdict scan={scan} photo={photo} />
            <div className="lbl-actions" style={{ paddingLeft: 0, paddingRight: 0 }}>
              <button type="button" className="lbl-btn" onClick={startOver}>
                Scan another label
              </button>
            </div>
          </div>

          {scan.extractedText && (
            <aside className="lbl-spread-aside">
              <article className="lbl-panel">
                <div className="lbl-rule lbl-rule--heavy" aria-hidden="true" />
                <div className="lbl-section" style={{ paddingTop: "1.25rem" }}>
                  <div className="lbl-term">
                    <span className="lbl-term-name">What the reader saw</span>
                    <span className="lbl-term-note">
                      {scan.method === "nemotron_vl" ? "from the photo" : scan.method}
                    </span>
                  </div>
                  <p className="lbl-raw">{scan.extractedText}</p>
                  <p className="lbl-help">
                    If this doesn't match the packet, the photo was misread.
                    Retake it with the ingredient list filling the frame.
                  </p>
                </div>
              </article>
            </aside>
          )}
        </div>
      ) : state === "pressing" ? (
        <article className="lbl-panel lbl-pressing" aria-busy="true">
          <Rule weight="heavy" />
          <div className="lbl-verdict">
            <h2 className="lbl-verdict-word" style={{ whiteSpace: "pre-line" }}>
              {"Reading\nthe label"}
            </h2>
          </div>
          <Rule weight="mid" />
          <section className="lbl-section" aria-hidden="true">
            <div className="lbl-bar" style={{ width: "92%" }} />
            <div className="lbl-bar" style={{ width: "78%" }} />
            <div className="lbl-bar" style={{ width: "54%" }} />
          </section>
          <Rule weight="hair" />
          <p className="lbl-reason" aria-live="polite">
            Every ingredient is being matched against the knowledge base and your
            health profile.
          </p>
        </article>
      ) : (
        <article className="lbl-panel">
          <Rule weight="heavy" />

          {state === "error" && (
            <>
              <div className="lbl-error">
                <h2 className="lbl-error-word">
                  {/login|sign in/i.test(error) ? "Sign in to scan" : "That photo didn't read"}
                </h2>
                <p className="lbl-error-note">{error}</p>
              </div>
              <Rule weight="mid" tone="flag" />
            </>
          )}

          <input
            ref={inputRef}
            id="lbl-photo"
            className="lbl-file"
            type="file"
            accept="image/*"
            capture="environment"
            onChange={(e) => take(e.target.files?.[0])}
          />

          {file ? (
            <>
              {photo && (
                <img
                  className="lbl-preview"
                  src={photo}
                  alt="The photo you are about to have read"
                />
              )}
              <Rule weight="hair" />
              <div className="lbl-section" style={{ paddingTop: "0.75rem", paddingBottom: "0.75rem" }}>
                <p className="lbl-name">{file.name}</p>
                <p className="lbl-sub">
                  Check the ingredient list is sharp and fully in frame.
                </p>
              </div>
            </>
          ) : (
            <label
              className="lbl-capture lbl-capture--empty"
              htmlFor="lbl-photo"
              data-over={over}
              onDragOver={(e) => {
                e.preventDefault();
                setOver(true);
              }}
              onDragLeave={() => setOver(false)}
              onDrop={(e) => {
                e.preventDefault();
                setOver(false);
                take(e.dataTransfer.files?.[0]);
              }}
            >
              <span className="lbl-capture-word" style={{ display: "block" }}>
                Photograph the ingredients
              </span>
              <span className="lbl-capture-note" style={{ display: "block" }}>
                Fill the frame with the ingredients panel on the back of the
                packet, and keep the text in focus.
              </span>
            </label>
          )}

          <Rule weight="mid" />
          <div className="lbl-actions">
            {file ? (
              <>
                <button type="button" className="lbl-btn" onClick={read}>
                  Read this label
                </button>
                <button
                  type="button"
                  className="lbl-btn lbl-btn--quiet"
                  onClick={() => inputRef.current?.click()}
                >
                  Choose a different photo
                </button>
              </>
            ) : (
              <button
                type="button"
                className="lbl-btn"
                onClick={() => inputRef.current?.click()}
              >
                Take a photo
              </button>
            )}
          </div>
          {!file && (
            <>
              <Rule weight="hair" />
              <p className="lbl-small" style={{ padding: "0.875rem var(--gut) 1.125rem", margin: 0 }}>
                Signed in, every ingredient is checked against the allergies,
                conditions and medications on your health profile. Signed out,
                it is checked against the knowledge base only.
              </p>
            </>
          )}
        </article>
      )}
    </div>
  );
}
