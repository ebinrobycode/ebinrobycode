// Builds assets/gh-stats-{light,dark}-rN.svg from the GitHub REST API.
//
//   GITHUB_TOKEN=... node assets/gh-stats.mjs <username> <version-suffix>
//
// Self-hosted on purpose: the public github-readme-stats instance returns 503
// under load, and a broken image on a profile README is worse than no image.
import { writeFileSync, readFileSync } from "node:fs";

const user = process.argv[2] || "ebinrobycode";
const ver = process.argv[3] || "r3";
const token = process.env.GITHUB_TOKEN;

const api = async (path) => {
  const res = await fetch(`https://api.github.com${path}`, {
    headers: {
      accept: "application/vnd.github+json",
      "user-agent": "profile-stats-builder",
      ...(token ? { authorization: `Bearer ${token}` } : {}),
    },
  });
  if (!res.ok) throw new Error(`${path} -> ${res.status} ${res.statusText}`);
  return res.json();
};

const profile = await api(`/users/${user}`);
const repos = [];
for (let page = 1; page <= 5; page++) {
  const batch = await api(`/users/${user}/repos?per_page=100&page=${page}&type=owner&sort=pushed`);
  repos.push(...batch);
  if (batch.length < 100) break;
}
const own = repos.filter((r) => !r.fork);
const stars = own.reduce((n, r) => n + r.stargazers_count, 0);

const bytes = {};
for (const r of own) {
  try {
    const langs = await api(`/repos/${user}/${r.name}/languages`);
    for (const [name, n] of Object.entries(langs)) bytes[name] = (bytes[name] || 0) + n;
  } catch { /* a repo may disappear mid-run; its languages simply don't count */ }
}
const total = Object.values(bytes).reduce((a, b) => a + b, 0) || 1;

// Ranked by how many projects a language leads, not by bytes: byte counts are
// dominated by vendored and generated front-end assets, which misrepresents
// what the work is actually about.
const byProject = {};
for (const r of own) if (r.language) byProject[r.language] = (byProject[r.language] || 0) + 1;
const projects = Object.values(byProject).reduce((a, b) => a + b, 0) || 1;
const top = Object.entries(byProject).sort((a, b) => b[1] - a[1]).slice(0, 6)
  .map(([name, n]) => ({ name, n, pct: (n / projects) * 100 }));

// Salt and pepper. #767676 and #4a4a4a are derived steps: the four palette
// values alone leave no readable secondary text on white, and no hairline on
// #2b2b2b that is not harsh.
const PALETTE = {
  light: { BG2: "#ffffff", FG: "#2b2b2b", MUTED: "#767676", A1: "#2b2b2b", A2: "#767676", GRID: "#d4d4d4" },
  dark:  { BG2: "#2b2b2b", FG: "#ffffff", MUTED: "#b3b3b3", A1: "#ffffff", A2: "#b3b3b3", GRID: "#4a4a4a" },
};
const FONT = "'Lato', 'Segoe UI', Roboto, Helvetica, Arial, sans-serif";

// GitHub blocks external resources inside an SVG loaded as an image, so Lato
// rides along as a data URI, subsetted to the glyphs this card can print.
const b64 = (w) => readFileSync(new URL("./font/lato-" + w + ".b64", import.meta.url), "utf8").trim();
const FONTFACE =
  "<style>" +
  "@font-face{font-family:'Lato';font-style:normal;font-weight:400;src:url(data:font/woff2;base64," + b64(400) + ") format('woff2');}" +
  "@font-face{font-family:'Lato';font-style:normal;font-weight:700;src:url(data:font/woff2;base64," + b64(700) + ") format('woff2');}" +
  "</style>";
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");

const mb = total / 1048576;
const lastPush = own.map((r) => r.pushed_at).sort().pop();
const stats = [
  ["Public repositories", own.length],
  ["Code published", mb >= 1 ? mb.toFixed(1) + " MB" : Math.round(total / 1024) + " KB"],
  ["Languages in use", Object.keys(bytes).length],
  ["Last push", lastPush ? lastPush.slice(0, 10) : "-"],
];

const card = (t) => {
  const c = PALETTE[t];
  const rows = stats.map(([label, value], i) => `
    <text x="40" y="${96 + i * 34}" font-size="14" fill="${c.MUTED}">${esc(label)}</text>
    <text x="330" y="${96 + i * 34}" font-size="18" font-weight="700" fill="${c.FG}" text-anchor="end"
          opacity="0">${value}<animate attributeName="opacity" from="0" to="1" dur="0.7s"
          begin="${0.15 * i}s" fill="freeze"/></text>`).join("");

  const bars = top.map((l, i) => {
    const w = Math.max(2, Math.round((l.pct / 100) * 380));
    return `
    <text x="450" y="${92 + i * 29}" font-size="13" fill="${c.FG}">${esc(l.name)}</text>
    <text x="860" y="${92 + i * 29}" font-size="12.5" fill="${c.MUTED}" text-anchor="end">${l.n} project${l.n === 1 ? "" : "s"}</text>
    <rect x="450" y="${98 + i * 29}" width="410" height="6" rx="3" fill="${c.GRID}" opacity="0.55"/>
    <rect x="450" y="${98 + i * 29}" width="0" height="6" rx="3" fill="url(#bar)">
      <animate attributeName="width" from="0" to="${w}" dur="1.1s" begin="${0.1 * i}s"
               calcMode="spline" keySplines="0.22 1 0.36 1" fill="freeze"/>
    </rect>`;
  }).join("");

  const h = Math.max(96 + stats.length * 34, 92 + top.length * 29) + 24;
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 ${h}" width="100%" height="${h}" preserveAspectRatio="xMidYMid meet" role="img" aria-label="${own.length} public repositories, ${mb.toFixed(1)} MB of code published, ${Object.keys(bytes).length} languages in use">
  <title>GitHub at a glance</title>
  <defs>
    ${FONTFACE}
    <linearGradient id="bar" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="${c.A1}"/><stop offset="1" stop-color="${c.A2}"/>
    </linearGradient>
  </defs>
  <rect x="0.5" y="0.5" width="899" height="${h - 1}" rx="14" fill="${c.BG2}" stroke="${c.GRID}"/>
  <g font-family="${FONT}">
    <text x="40" y="34" font-size="12.5" font-weight="600" fill="${c.MUTED}" letter-spacing="1.6">GITHUB AT A GLANCE</text>
    <text x="450" y="34" font-size="12.5" font-weight="600" fill="${c.MUTED}" letter-spacing="1.6">PROJECTS BY LANGUAGE</text>
    ${rows}${bars}
    <text x="40" y="${h - 14}" font-size="11.5" fill="${c.MUTED}">Rebuilt daily from the GitHub API · last run ${new Date().toISOString().slice(0, 10)}</text>
  </g>
</svg>
`;
};

for (const theme of ["light", "dark"]) {
  writeFileSync(new URL(`./gh-stats-${theme}-${ver}.svg`, import.meta.url), card(theme));
}
console.log(`gh-stats: ${own.length} repos, ${stars} stars, ${top.length} languages`);
