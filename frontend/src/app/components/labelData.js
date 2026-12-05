const pick = (obj, ...keys) => {
  for (const k of keys) {
    if (obj && obj[k] !== undefined && obj[k] !== null) return obj[k];
  }
  return undefined;
};

export function readScan(payload) {
  const r = pick(payload, "scan_result", "scanResult") || payload || {};
  return {
    scanId: pick(r, "scan_id", "scanId") ?? null,
    productName: pick(r, "product_name", "productName") || "",
    analysis: pick(r, "analysis") || "",
    status: String(pick(r, "safety_status", "safetyStatus") || "UNKNOWN").toUpperCase(),
    score: pick(r, "safety_score", "safetyScore") ?? null,
    warnings: pick(r, "warnings") || [],
    detected: pick(r, "detected_ingredients", "detectedIngredients") || [],
    matched: pick(r, "matched_ingredients", "matchedIngredients") || [],
    extractedText: pick(r, "extracted_text", "extractedText") || "",
    method: pick(r, "ocr_method", "ocrMethod") || "",
    model: pick(r, "model_used", "modelUsed") || "",
    personalized: Boolean(pick(r, "personalized")),
    seconds: pick(r, "processing_time", "processingTime") ?? null,
  };
}

export function parseAnalysis(text) {
  if (!text) return { assessment: [], recommendations: [] };

  const section = (name, next) => {
    const re = new RegExp(
      `${name}\\s*:?\\s*\\n([\\s\\S]*?)(?=\\n\\s*(?:${next})\\s*:|$)`,
      "i"
    );
    const m = text.match(re);
    if (!m) return [];
    return m[1]
      .split("\n")
      .map((l) => l.replace(/^\s*[•\-*•]\s*/, "").trim())
      .filter((l) => l.length > 1 && !/^safety status/i.test(l));
  };

  return {
    assessment: section("SAFETY ASSESSMENT", "RECOMMENDATIONS").slice(0, 4),
    recommendations: section("RECOMMENDATIONS", "SAFETY ASSESSMENT").slice(0, 4),
  };
}

const titleish = (s) =>
  String(s || "")
    .replace(/\s+/g, " ")
    .trim();

const looseMatch = (a, b) => {
  const x = String(a).toLowerCase();
  const y = String(b).toLowerCase();
  return x === y || (x.length > 3 && y.includes(x)) || (y.length > 3 && x.includes(y));
};

export function parseWarnings(warnings, detected = []) {
  const rows = [];
  for (const raw of warnings || []) {
    const w = titleish(raw);
    let m;
    if ((m = w.match(/^ALLERGY:\s*(?:matches your allergy\s*)?(.+)$/i))) {
      rows.push({ kind: "allergy", name: titleish(m[1]), why: "on your allergy list", detail: "" });
    } else if ((m = w.match(/^HIGH RISK:\s*([^-]+?)(?:\s+-\s+(.*))?$/i))) {
      rows.push({ kind: "risk", name: titleish(m[1]), why: "high risk", detail: titleish(m[2]) });
    } else if ((m = w.match(/^Common allergen:\s*(.+)$/i))) {
      rows.push({ kind: "allergen", name: titleish(m[1]), why: "common allergen", detail: "" });
    } else if (w) {
      rows.push({ kind: "risk", name: w, why: "", detail: "" });
    }
  }
  for (const row of rows) {
    const hit = (detected || []).map(titleish).find((d) => d && looseMatch(row.name, d));
    if (hit) row.name = hit;
  }

  const rank = { allergy: 0, risk: 1, allergen: 2 };
  const byName = new Map();
  for (const row of rows) {
    const key = row.name.toLowerCase();
    const seen = byName.get(key);
    if (!seen || rank[row.kind] < rank[seen.kind]) byName.set(key, row);
  }
  return [...byName.values()].sort((a, b) => rank[a.kind] - rank[b.kind]);
}

export function markIngredients(detected, matched, rows) {
  const personal = rows.filter((r) => r.kind === "allergy").map((r) => r.name);
  const generic = rows.filter((r) => r.kind !== "allergy").map((r) => r.name);
  const highRisk = (matched || [])
    .filter((m) => String(pick(m, "risk_level", "riskLevel") || "").toUpperCase() === "HIGH")
    .map((m) => m.name || "");

  return (detected || [])
    .map(titleish)
    .filter(Boolean)
    .map((name) => {
      if (personal.some((p) => looseMatch(p, name))) return { name, mark: "flag" };
      if (generic.some((g) => looseMatch(g, name)) || highRisk.some((h) => looseMatch(h, name)))
        return { name, mark: "risk" };
      return { name, mark: null };
    });
}

const sentence = (s) => (s ? s.charAt(0).toUpperCase() + s.slice(1) : s);

export function verdict(scan, rows) {
  const names = rows.slice(0, 2).map((r) => r.name.toLowerCase());
  const list =
    names.length === 2 ? `${names[0]} and ${names[1]}` : names[0] || "something here";
  const more = rows.length > 2 ? ` ${rows.length - 2} more are flagged below.` : "";

  if (scan.status === "UNSAFE") {
    const mine = rows.some((r) => r.kind === "allergy");
    return {
      word: "Don't eat\nthis one",
      tone: "flag",
      reason: sentence(
        mine
          ? `${list} ${names.length === 2 ? "are" : "is"} on your allergy list.${more}`
          : `${list} ${names.length === 2 ? "carry" : "carries"} a high risk.${more}`
      ),
    };
  }

  if (scan.status === "SAFE") {
    return {
      word: scan.personalized ? "Safe\nfor you" : "Nothing\nflagged",
      tone: "clear",
      reason: scan.personalized
        ? "Nothing here conflicts with your allergies, conditions or medications."
        : "No high-risk ingredients or common allergens turned up. Sign in and fill in your health profile to have this checked against your own allergies.",
    };
  }

  return {
    word: "Can't tell",
    tone: "flag",
    reason: scan.detected.length
      ? "The ingredients read off this photo aren't in the knowledge base yet, so there's nothing to check them against."
      : "No ingredient list came off this photo. Fill the frame with the ingredients panel and keep it in focus.",
  };
}
