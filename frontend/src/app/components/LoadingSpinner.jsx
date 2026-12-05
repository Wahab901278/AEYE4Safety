"use client";

import "./label-panel.css";
export default function LoadingSpinner({ message = "Loading", size = "large" }) {
  const tall = size === "xlarge" || size === "large";

  return (
    <div
      className="lbl-board"
      style={{ minHeight: tall ? "100dvh" : "16rem", alignItems: "flex-start" }}
    >
      <article className="lbl-panel" style={{ maxWidth: "27rem" }}>
        <div className="lbl-rule lbl-rule--heavy" aria-hidden="true" />
        <div className="lbl-wait" aria-hidden="true" />
        {message && (
          <p className="lbl-reason" role="status">
            {message}
          </p>
        )}
      </article>
    </div>
  );
}
