#!/usr/bin/env bash
# Regenerates every animated SVG in this folder, light and dark.
#
#   bash assets/build.sh
#
# Shared grid:  card width 900, corner radius 14, left padding PAD=40,
# eyebrow baseline y=34, all card body text starts at x=PAD.
set -euo pipefail
cd "$(dirname "$0")"
PAD=40
VER=r8   # bump on every rebuild: camo caches images by URL

emit () {  # emit <outfile-stem> <template-file>
  local stem="$1" tpl="$2"
  for theme in light dark; do
    if [ "$theme" = light ]; then
      # Salt and pepper. #767676 and #4a4a4a are derived steps: the four
      # palette values alone leave no readable secondary text on white and
      # no hairline on #2b2b2b that is not harsh.
      BG="#ffffff"; BG2="#ffffff"; FG="#2b2b2b"; MUTED="#767676"
      A1="#2b2b2b"; A2="#767676"; GRID="#d4d4d4"
    else
      BG="#2b2b2b"; BG2="#2b2b2b"; FG="#ffffff"; MUTED="#b3b3b3"
      A1="#ffffff"; A2="#b3b3b3"; GRID="#4a4a4a"
    fi
    sed -e "s|__BG__|$BG|g" -e "s|__BG2__|$BG2|g" -e "s|__FG__|$FG|g" \
        -e "s|__MUTED__|$MUTED|g" -e "s|__A1__|$A1|g" -e "s|__A2__|$A2|g" \
        -e "s|__GRID__|$GRID|g" -e "s|__PAD__|$PAD|g" "$tpl" > "$stem-$theme-$VER.svg"
  done
}

FONT="'Lato', 'Segoe UI', Roboto, Helvetica, Arial, sans-serif"
FONTQ="\"$FONT\""
MONO="ui-monospace, SFMono-Regular, Consolas, 'Liberation Mono', monospace"

# Playfair Display for headings. GitHub blocks external resources inside an SVG
# loaded as an image, so the font is embedded as a data URI, subsetted by Google
# Fonts to only the glyphs the headings use (4 KB). SIL Open Font License 1.1.
FONTHEAD="'Playfair Display', Georgia, 'Times New Roman', serif"
FACE=$(cat font/playfair-subset.b64)
FONTFACE="<style>@font-face{font-family:'Playfair Display';font-style:normal;font-weight:700;src:url(data:font/woff2;base64,$FACE) format('woff2');}</style>"

LATO4=$(cat font/lato-400.b64)
LATO7=$(cat font/lato-700.b64)
LATOFACE7="<style>@font-face{font-family:'Lato';font-style:normal;font-weight:700;src:url(data:font/woff2;base64,$LATO7) format('woff2');}</style>"
LATOFACE="<style>@font-face{font-family:'Lato';font-style:normal;font-weight:400;src:url(data:font/woff2;base64,$LATO4) format('woff2');}@font-face{font-family:'Lato';font-style:normal;font-weight:700;src:url(data:font/woff2;base64,$LATO7) format('woff2');}</style>"
TPL=$(mktemp -d)
trap 'rm -rf "$TPL"' EXIT

# ─────────────────────────────── hero ───────────────────────────────
cat > "$TPL/hero.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 236" width="900" height="236" role="img" aria-label="Ebin Roby — machine learning, AI automation, vibe coder">
  <title>Ebin Roby — machine learning, AI automation, vibe coder</title>
  <defs>
    $LATOFACE
    $FONTFACE
    <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="__BG__"/><stop offset="1" stop-color="__BG2__"/>
    </linearGradient>
    <linearGradient id="accent" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="__A1__"/><stop offset="0.5" stop-color="__A2__"/><stop offset="1" stop-color="__A1__"/>
      <animate attributeName="x1" values="-1;1" dur="12s" repeatCount="indefinite"/>
      <animate attributeName="x2" values="0;2" dur="12s" repeatCount="indefinite"/>
    </linearGradient>
    <linearGradient id="glow" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="__A1__" stop-opacity="0.16"/><stop offset="1" stop-color="__A1__" stop-opacity="0"/>
    </linearGradient>
    <mask id="nameWipe">
      <rect x="__PAD__" y="44" width="0" height="62" fill="#fff">
        <animate attributeName="width" values="0;300;300;0" keyTimes="0;0.13;0.95;1" dur="14s"
                 calcMode="spline" keySplines="0.22 1 0.36 1;0 0 1 1;0.4 0 1 1" repeatCount="indefinite"/>
      </rect>
    </mask>
    <mask id="subWipe">
      <rect x="__PAD__" y="122" width="0" height="26" fill="#fff">
        <animate attributeName="width" values="0;0;470;470;0" keyTimes="0;0.15;0.42;0.95;1" dur="14s" repeatCount="indefinite"/>
      </rect>
    </mask>
    <style>
      .chip { opacity: 0; }
      .c1 { animation: pop1 14s ease-out infinite; }
      .c2 { animation: pop2 14s ease-out infinite; }
      .c3 { animation: pop3 14s ease-out infinite; }
      @keyframes pop1 { 0%,44% {opacity:0} 50%,92% {opacity:1} 97%,100% {opacity:0} }
      @keyframes pop2 { 0%,47% {opacity:0} 53%,92% {opacity:1} 97%,100% {opacity:0} }
      @keyframes pop3 { 0%,50% {opacity:0} 56%,92% {opacity:1} 97%,100% {opacity:0} }
      .caret { animation: blink 1.1s steps(1) infinite; }
      @keyframes blink { 0%,49% {opacity:1} 50%,100% {opacity:0} }
      .ring { transform-origin: 772px 118px; animation: spin 60s linear infinite; }
      @keyframes spin { to { transform: rotate(360deg); } }
    </style>
  </defs>

  <rect width="900" height="236" rx="14" fill="url(#bg)"/>
  <rect width="900" height="236" rx="14" fill="url(#glow)"/>
  <rect x="0.5" y="0.5" width="899" height="235" rx="14" fill="none" stroke="__GRID__"/>

  <g class="ring" opacity="0.45">
    <circle cx="772" cy="118" r="70" fill="none" stroke="__GRID__" stroke-dasharray="3 7"/>
    <circle cx="772" cy="48" r="5" fill="__A1__"/>
    <circle cx="842" cy="118" r="4" fill="__A2__"/>
    <circle cx="772" cy="188" r="3.5" fill="__A1__"/>
  </g>
  <circle cx="772" cy="118" r="13" fill="url(#accent)"/>

  <g mask="url(#nameWipe)">
    <text x="__PAD__" y="94" font-family="$FONTHEAD" font-size="54" font-weight="700" fill="__FG__" textLength="255" lengthAdjust="spacing">Ebin Roby</text>
  </g>
  <rect x="__PAD__" y="104" width="0" height="4" rx="2" fill="url(#accent)">
    <animate attributeName="width" values="0;252;252;0" keyTimes="0;0.16;0.95;1" dur="14s"
             calcMode="spline" keySplines="0.22 1 0.36 1;0 0 1 1;0.4 0 1 1" repeatCount="indefinite"/>
  </rect>

  <g mask="url(#subWipe)">
    <text x="__PAD__" y="141" font-family="$FONT" font-size="19" fill="__MUTED__" textLength="462" lengthAdjust="spacing">Machine learning · full-stack · AI automation</text>
  </g>
  <rect class="caret" x="__PAD__" y="124" width="2" height="21" fill="__A1__">
    <animate attributeName="x" values="40;40;512;512;40" keyTimes="0;0.15;0.42;0.95;1" dur="14s" repeatCount="indefinite"/>
  </rect>

  <g font-family="$FONT" font-size="13" font-weight="600">
    <g class="chip c1">
      <rect x="__PAD__" y="174" width="140" height="30" rx="15" fill="__A1__" fill-opacity="0.12" stroke="__A1__" stroke-opacity="0.35"/>
      <text x="110" y="194" fill="__A1__" text-anchor="middle">machine learning</text>
    </g>
    <g class="chip c2">
      <rect x="190" y="174" width="124" height="30" rx="15" fill="__A2__" fill-opacity="0.12" stroke="__A2__" stroke-opacity="0.35"/>
      <text x="252" y="194" fill="__A2__" text-anchor="middle">AI automation</text>
    </g>
    <g class="chip c3">
      <rect x="324" y="174" width="104" height="30" rx="15" fill="__A1__" fill-opacity="0.12" stroke="__A1__" stroke-opacity="0.35"/>
      <text x="376" y="194" fill="__A1__" text-anchor="middle">vibe coder</text>
    </g>
  </g>
</svg>
EOF
emit hero "$TPL/hero.svg"

# ─────────────────────────────── divider ───────────────────────────────
cat > "$TPL/divider.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 8" width="900" height="8" role="presentation" aria-hidden="true">
  <defs>
    <linearGradient id="sweep" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="__A1__" stop-opacity="0"/>
      <stop offset="0.4" stop-color="__A1__" stop-opacity="0.75"/>
      <stop offset="0.5" stop-color="__A2__" stop-opacity="0.9"/>
      <stop offset="0.6" stop-color="__A1__" stop-opacity="0.75"/>
      <stop offset="1" stop-color="__A1__" stop-opacity="0"/>
      <animate attributeName="x1" values="-0.6;1" dur="11s" repeatCount="indefinite"/>
      <animate attributeName="x2" values="0;1.6" dur="11s" repeatCount="indefinite"/>
    </linearGradient>
  </defs>
  <rect x="0" y="3" width="900" height="2" rx="1" fill="__GRID__"/>
  <rect x="0" y="3" width="900" height="2" rx="1" fill="url(#sweep)"/>
</svg>
EOF
emit divider "$TPL/divider.svg"

# ─────────────────────────────── section headers ───────────────────────────────
# mkhead <stem> <title> <textLength>
mkhead () {
  local stem="$1" title="$2" tl="$3"
  cat > "$TPL/h.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 58" width="900" height="58" role="img" aria-label="$title">
  <title>$title</title>
  <defs>
    $FONTFACE
    <linearGradient id="hl" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="__A1__"/><stop offset="1" stop-color="__A2__"/>
    </linearGradient>
  </defs>
  <rect x="2" y="18" width="4" height="22" rx="2" fill="url(#hl)"/>
  <text x="22" y="38" font-family="$FONTHEAD" font-size="26" font-weight="700" fill="__FG__"
        textLength="$tl" lengthAdjust="spacing">$title</text>
  <rect x="22" y="47" width="0" height="3" rx="1.5" fill="url(#hl)">
    <animate attributeName="width" values="0;$tl;$tl;0" keyTimes="0;0.14;0.93;1" dur="13s"
             calcMode="spline" keySplines="0.22 1 0.36 1;0 0 1 1;0.4 0 1 1" repeatCount="indefinite"/>
  </rect>
</svg>
EOF
  emit "$stem" "$TPL/h.svg"
}
mkhead head-about    "About"                                 72
mkhead head-vibe     "Vibe coder, and an engineer about it"  429
mkhead head-projects "Projects"                              96
mkhead head-skills   "Skills"                                65
mkhead head-beyond   "Beyond code"                          152
mkhead head-activity "Activity"                              91
mkhead head-contact  "Contact"                               94

# ─────────────────────────────── category banners ───────────────────────────────
# mkcat <stem> <title> <textLength> <icon-path-d>
mkcat () {
  local stem="$1" title="$2" tl="$3" icon="$4" ix="$5"
  cat > "$TPL/c.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 46" width="100%" height="46" preserveAspectRatio="xMidYMid meet" role="img" aria-label="$title">
  <title>$title</title>
  <defs>
    $LATOFACE7
    <linearGradient id="cl" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="__A1__" stop-opacity="0.85"/>
      <stop offset="1" stop-color="__A1__" stop-opacity="0"/>
    </linearGradient>
    <style>
      .narrow { display: none }
      @media (max-width: 560px) { .wide { display: none } .narrow { display: block } }
    </style>
  </defs>
  <g class="wide">
    <g transform="translate($ix,11)" fill="none" stroke="__A1__" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
      $icon
    </g>
    <text x="38" y="30" font-family="$FONT" font-size="17" font-weight="600" fill="__FG__"
          textLength="$tl" lengthAdjust="spacing">$title</text>
    <rect x="$((58 + tl))" y="22" width="0" height="2" rx="1" fill="url(#cl)">
      <animate attributeName="width" values="0;$((798 - tl));$((798 - tl));0" keyTimes="0;0.18;0.92;1" dur="13s"
               calcMode="spline" keySplines="0.22 1 0.36 1;0 0 1 1;0.4 0 1 1" repeatCount="indefinite"/>
    </rect>
  </g>
  <g class="narrow">
    <g transform="translate($ix,4) scale(1.5)" fill="none" stroke="__A1__" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
      $icon
    </g>
    <text x="58" y="34" font-family="$FONT" font-size="27" font-weight="600" fill="__FG__">$title</text>
  </g>
</svg>
EOF
  emit "$stem" "$TPL/c.svg"
}
mkcat cat-ml    "Machine learning" 136 '<circle cx="11" cy="12" r="3.2"/><circle cx="23" cy="5" r="2.6"/><circle cx="23" cy="19" r="2.6"/><path d="M13.8 10.4 20.4 6.4M13.8 13.6 20.4 17.6"/>' -6
mkcat cat-stack "Full-stack and AI" 146 '<rect x="5" y="4" width="22" height="6" rx="2"/><rect x="5" y="14" width="22" height="6" rx="2"/><path d="M9 7h.01M9 17h.01"/>' -3
mkcat cat-data  "Front-end and data" 156 '<rect x="5" y="5" width="22" height="16" rx="2.5"/><path d="M10 16v-4M16 16v-7M22 16v-2"/>' -3

# ─────────────────────────────── marquee ───────────────────────────────
ROW="&#160;&#160;Python  ·  scikit-learn  ·  FastAPI  ·  Django  ·  React  ·  Node.js  ·  PostgreSQL  ·  Docker  ·  OpenAI  ·  Anthropic  ·  Gemini  ·  Power BI  ·  prompt engineering  ·  workflow automation  ·  "
cat > "$TPL/marquee.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 72" width="100%" height="72" preserveAspectRatio="xMidYMid meet" role="img" aria-label="Python, scikit-learn, FastAPI, Django, React, Node.js, PostgreSQL, Docker, OpenAI, Anthropic, Gemini, Power BI, prompt engineering, workflow automation">
  <title>Toolchain</title>
  <defs>
    <linearGradient id="fade" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="#000"/><stop offset="0.07" stop-color="#fff"/>
      <stop offset="0.93" stop-color="#fff"/><stop offset="1" stop-color="#000"/>
    </linearGradient>
    <mask id="edges"><rect width="900" height="72" fill="url(#fade)"/></mask>
  </defs>
  <rect x="0.5" y="0.5" width="899" height="71" rx="12" fill="__BG2__" stroke="__GRID__"/>
  <g mask="url(#edges)">
    <g font-family="$MONO" font-size="21" fill="__MUTED__">
      <g>
        <animateTransform attributeName="transform" type="translate" from="0 0" to="-1400 0" dur="44s" repeatCount="indefinite"/>
        <text x="0" y="45" textLength="1400" lengthAdjust="spacing">$ROW</text>
        <text x="1400" y="45" textLength="1400" lengthAdjust="spacing">$ROW</text>
      </g>
    </g>
  </g>
</svg>
EOF
emit marquee "$TPL/marquee.svg"

# ─────────────────────────────── pipeline ───────────────────────────────
cat > "$TPL/pipeline.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 196" width="900" height="196" role="img" aria-label="How I build: dataset, trained model, REST API, interface">
  <title>Every project runs the whole way: dataset to model to API to interface</title>
  <defs>
    $LATOFACE
    <linearGradient id="flow" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="__A1__"/><stop offset="1" stop-color="__A2__"/>
    </linearGradient>
    <style>
      .narrow { display: none; }
      @media (max-width: 560px) { .wide { display: none; } .narrow { display: block; } }
      .halo { opacity: 0; animation: halo 14s ease-in-out infinite; }
      .h2 { animation-delay: 1s } .h3 { animation-delay: 2s } .h4 { animation-delay: 3s }
      @keyframes halo { 0%,6%,30%,100% {opacity:0} 12%,24% {opacity:.5} }
    </style>
  </defs>
  <rect width="900" height="196" rx="14" fill="__BG2__" stroke="__GRID__"/>
  <text x="__PAD__" y="34" font-family="$FONT" font-size="12.5" font-weight="600" fill="__MUTED__" letter-spacing="1.6">HOW I BUILD</text>

  <g class="wide" font-family="$FONT">
    <g stroke="__GRID__" stroke-width="2">
      <line x1="238" y1="96" x2="262" y2="96"/><line x1="444" y1="96" x2="468" y2="96"/><line x1="650" y1="96" x2="674" y2="96"/>
    </g>
    <g fill="url(#flow)">
      <circle cx="238" cy="96" r="4"><animate attributeName="cx" values="238;262" dur="14s" begin="1.2s" repeatCount="indefinite"/><animate attributeName="opacity" values="0;1;1;0;0" keyTimes="0;0.02;0.05;0.07;1" dur="14s" begin="1.2s" repeatCount="indefinite"/></circle>
      <circle cx="444" cy="96" r="4"><animate attributeName="cx" values="444;468" dur="14s" begin="2.2s" repeatCount="indefinite"/><animate attributeName="opacity" values="0;1;1;0;0" keyTimes="0;0.02;0.05;0.07;1" dur="14s" begin="2.2s" repeatCount="indefinite"/></circle>
      <circle cx="650" cy="96" r="4"><animate attributeName="cx" values="650;674" dur="14s" begin="3.2s" repeatCount="indefinite"/><animate attributeName="opacity" values="0;1;1;0;0" keyTimes="0;0.02;0.05;0.07;1" dur="14s" begin="3.2s" repeatCount="indefinite"/></circle>
    </g>

    <rect class="halo h1" x="38" y="60" width="192" height="72" rx="12" fill="none" stroke="__A1__" stroke-width="3"/>
    <rect x="__PAD__" y="62" width="188" height="68" rx="11" fill="__BG__" stroke="__GRID__"/>
    <circle cx="66" cy="89" r="4" fill="__A1__"/><circle cx="66" cy="103" r="4" fill="__A1__" fill-opacity=".5"/>
    <text x="86" y="93" font-size="15" font-weight="600" fill="__FG__">dataset</text>
    <text x="86" y="110" font-size="11.5" fill="__MUTED__">pandas · cleaning</text>

    <rect class="halo h2" x="244" y="60" width="192" height="72" rx="12" fill="none" stroke="__A2__" stroke-width="3"/>
    <rect x="246" y="62" width="188" height="68" rx="11" fill="__BG__" stroke="__GRID__"/>
    <circle cx="272" cy="96" r="7" fill="none" stroke="__A2__" stroke-width="2"/><circle cx="272" cy="96" r="2.5" fill="__A2__"/>
    <text x="292" y="93" font-size="15" font-weight="600" fill="__FG__">trained model</text>
    <text x="292" y="110" font-size="11.5" fill="__MUTED__">scikit-learn · CV</text>

    <rect class="halo h3" x="450" y="60" width="192" height="72" rx="12" fill="none" stroke="__A1__" stroke-width="3"/>
    <rect x="452" y="62" width="188" height="68" rx="11" fill="__BG__" stroke="__GRID__"/>
    <path d="M478 89 l-8 7 8 7 M490 89 l8 7 -8 7" fill="none" stroke="__A1__" stroke-width="2" stroke-linecap="round"/>
    <text x="506" y="93" font-size="15" font-weight="600" fill="__FG__">REST API</text>
    <text x="506" y="110" font-size="11.5" fill="__MUTED__">FastAPI · Django</text>

    <rect class="halo h4" x="656" y="60" width="206" height="72" rx="12" fill="none" stroke="__A2__" stroke-width="3"/>
    <rect x="658" y="62" width="202" height="68" rx="11" fill="__BG__" stroke="__GRID__"/>
    <rect x="684" y="88" width="18" height="15" rx="2.5" fill="none" stroke="__A2__" stroke-width="2"/>
    <text x="712" y="93" font-size="15" font-weight="600" fill="__FG__">interface</text>
    <text x="712" y="110" font-size="11.5" fill="__MUTED__">React · Streamlit</text>

    <text x="__PAD__" y="168" font-size="13" fill="__MUTED__">Not finished until someone can use it — every project runs the whole way.</text>
  </g>

  <g class="narrow" font-family="$FONT">
    <rect class="halo h1" x="36" y="54" width="394" height="60" rx="13" fill="none" stroke="__A1__" stroke-width="5"/>
    <rect x="__PAD__" y="58" width="386" height="52" rx="11" fill="__BG__" stroke="__GRID__" stroke-width="2"/>
    <circle cx="68" cy="84" r="7" fill="__A1__"/>
    <text x="94" y="92" font-size="26" font-weight="600" fill="__FG__">dataset</text>

    <rect class="halo h2" x="466" y="54" width="398" height="60" rx="13" fill="none" stroke="__A2__" stroke-width="5"/>
    <rect x="470" y="58" width="390" height="52" rx="11" fill="__BG__" stroke="__GRID__" stroke-width="2"/>
    <circle cx="498" cy="84" r="8" fill="none" stroke="__A2__" stroke-width="3"/>
    <text x="524" y="92" font-size="26" font-weight="600" fill="__FG__">model</text>

    <rect class="halo h3" x="36" y="124" width="394" height="60" rx="13" fill="none" stroke="__A1__" stroke-width="5"/>
    <rect x="__PAD__" y="128" width="386" height="52" rx="11" fill="__BG__" stroke="__GRID__" stroke-width="2"/>
    <path d="M64 146 l-10 8 10 8 M80 146 l10 8 -10 8" fill="none" stroke="__A1__" stroke-width="3" stroke-linecap="round"/>
    <text x="104" y="162" font-size="26" font-weight="600" fill="__FG__">REST API</text>

    <rect class="halo h4" x="466" y="124" width="398" height="60" rx="13" fill="none" stroke="__A2__" stroke-width="5"/>
    <rect x="470" y="128" width="390" height="52" rx="11" fill="__BG__" stroke="__GRID__" stroke-width="2"/>
    <rect x="496" y="146" width="20" height="16" rx="3" fill="none" stroke="__A2__" stroke-width="3"/>
    <text x="530" y="162" font-size="26" font-weight="600" fill="__FG__">interface</text>
  </g>
</svg>
EOF
emit pipeline "$TPL/pipeline.svg"

# ─────────────────────────────── metrics ───────────────────────────────
# Four rings on a 900x196 card. Centres at 142/354/566/778, cy 104, r 38
# (circumference 238.8). Dash target = percentage of that circumference.
mkring () {  # mkring <cx> <dash> <big> <small> <cls> <delay>
  cat >> "$TPL/metrics.svg" <<EOF
    <g transform="translate($1,104)">
      <circle r="38" fill="none" stroke="__GRID__" stroke-width="9" opacity="0.45"/>
      <circle r="38" fill="none" stroke="url(#ring)" stroke-width="9" stroke-linecap="round"
              transform="rotate(-90)" stroke-dasharray="0 238.8">
        <animate attributeName="stroke-dasharray" values="0 238.8;$2 238.8;$2 238.8;0 238.8"
                 keyTimes="0;0.22;0.9;1" dur="14s" begin="$6" calcMode="spline"
                 keySplines="0.22 1 0.36 1;0 0 1 1;0.4 0 1 1" repeatCount="indefinite"/>
      </circle>
      <text class="val $5" y="$([ -n "$4" ] && echo 1 || echo 8)" font-size="$([ -n "$4" ] && echo 20 || echo 28)" font-weight="700" fill="__FG__">$3</text>
      <text class="val $5" y="19" font-size="10.5" fill="__MUTED__">$4</text>
      <text y="63" font-size="12.5" fill="__MUTED__">$7</text>
    </g>
EOF
}
cat > "$TPL/metrics.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 196" width="100%" height="196" preserveAspectRatio="xMidYMid meet" role="img" aria-label="82.0 percent attrition model accuracy, 99.25 percent mushroom model accuracy, zero runtime dependencies in Orbit, 12 public projects">
  <title>By the numbers</title>
  <defs>
    $LATOFACE
    <linearGradient id="ring" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="__A1__"/><stop offset="1" stop-color="__A2__"/>
    </linearGradient>
    <style>
      .val { opacity: 0; animation: fadein 1.6s ease-out 1 forwards; }
      .d2 { animation-delay: 0.4s } .d3 { animation-delay: 0.8s } .d4 { animation-delay: 1.2s }
      @keyframes fadein { from {opacity:0} to {opacity:1} }
      .narrow { display: none }
      @media (max-width: 560px) { .wide { display: none } .narrow { display: block } }
    </style>
  </defs>
  <rect x="0.5" y="0.5" width="899" height="195" rx="14" fill="__BG2__" stroke="__GRID__"/>
  <text x="__PAD__" y="34" font-family=$FONTQ font-size="12.5" font-weight="600" fill="__MUTED__" letter-spacing="1.6">BY THE NUMBERS</text>
  <g class="wide" font-family=$FONTQ text-anchor="middle">
EOF
mkring 142 195.8 "82.0%" "accuracy" ""   0s   "attrition model"
mkring 354 237.0 "99.25%" "accuracy" d2  0.4s "mushroom model"
mkring 566 238.8 "0" ""  d3 0.8s "deps in Orbit"
mkring 778 238.8 "12" "" d4 1.2s "public projects"
cat >> "$TPL/metrics.svg" <<EOF
  </g>
  <g class="narrow" font-family=$FONTQ>
    <rect x="__PAD__" y="52" width="386" height="60" rx="12" fill="__BG__" stroke="__GRID__" stroke-width="2"/>
    <text class="val" x="62" y="91" font-size="30" font-weight="700" fill="__FG__">82.0%</text>
    <text x="188" y="92" font-size="18" fill="__MUTED__">attrition</text>
    <rect x="474" y="52" width="386" height="60" rx="12" fill="__BG__" stroke="__GRID__" stroke-width="2"/>
    <text class="val d2" x="496" y="91" font-size="30" font-weight="700" fill="__FG__">99.25%</text>
    <text x="656" y="92" font-size="18" fill="__MUTED__">mushroom</text>
    <rect x="__PAD__" y="124" width="386" height="60" rx="12" fill="__BG__" stroke="__GRID__" stroke-width="2"/>
    <text class="val d3" x="62" y="163" font-size="30" font-weight="700" fill="__FG__">0</text>
    <text x="96" y="164" font-size="18" fill="__MUTED__">deps in Orbit</text>
    <rect x="474" y="124" width="386" height="60" rx="12" fill="__BG__" stroke="__GRID__" stroke-width="2"/>
    <text class="val d4" x="496" y="163" font-size="30" font-weight="700" fill="__FG__">10</text>
    <text x="550" y="164" font-size="18" fill="__MUTED__">public projects</text>
  </g>
</svg>
EOF
emit metrics "$TPL/metrics.svg"

# ─────────────────────────────── footer ───────────────────────────────
cat > "$TPL/footer.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 96" width="100%" height="96" preserveAspectRatio="xMidYMid meet" role="img" aria-label="Open to opportunities: machine learning, backend, full-stack and AI automation. Kodakara, Thrissur, Kerala.">
  <title>Open to opportunities</title>
  <defs>
    $LATOFACE
    <linearGradient id="fbg" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="__BG2__"/><stop offset="1" stop-color="__BG__"/>
    </linearGradient>
    <linearGradient id="fline" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="__A1__"/><stop offset="0.5" stop-color="__A2__"/><stop offset="1" stop-color="__A1__"/>
      <animate attributeName="x1" values="-1;1" dur="14s" repeatCount="indefinite"/>
      <animate attributeName="x2" values="0;2" dur="14s" repeatCount="indefinite"/>
    </linearGradient>
    <style>
      .ping { animation: ping 4s ease-out infinite; transform-box: fill-box; transform-origin: center }
      @keyframes ping { 0% {transform:scale(1);opacity:.55} 70%,100% {transform:scale(2.8);opacity:0} }
      .narrow { display: none }
      @media (max-width: 560px) { .wide { display: none } .narrow { display: block } }
    </style>
  </defs>
  <rect x="0.5" y="0.5" width="899" height="95" rx="14" fill="url(#fbg)" stroke="__GRID__"/>
  <rect x="14" y="0" width="872" height="3" rx="1.5" fill="url(#fline)"/>
  <circle class="ping" cx="__PAD__" cy="40" r="5" fill="__A2__"/>
  <circle cx="__PAD__" cy="40" r="5" fill="__A2__"/>
  <g font-family=$FONTQ>
    <text class="wide" x="62" y="45" font-size="17" font-weight="600" fill="__FG__">Open to opportunities</text>
    <text class="wide" x="62" y="68" font-size="13.5" fill="__MUTED__">Machine learning · backend · full-stack · AI automation — Kodakara, Thrissur, Kerala</text>
    <text class="narrow" x="68" y="44" font-size="26" font-weight="600" fill="__FG__">Open to opportunities</text>
    <text class="narrow" x="68" y="76" font-size="20" fill="__MUTED__">ML · backend · full-stack · automation</text>
  </g>
</svg>
EOF
emit footer "$TPL/footer.svg"
echo "built: $(ls *-$VER.svg | wc -l) files"

# ───────────────────────── contact icon tiles ─────────────────────────
# Square bordered tiles, one SVG each so every tile can carry its own link.
mkicon () {  # mkicon <stem> <label> <brand-colour> <icon-markup>
  local stem="$1" label="$2" brand="$3" icon="$4"
  cat > "$TPL/i.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100" role="img" aria-label="$label">
  <title>$label</title>
  <rect x="1.5" y="1.5" width="97" height="97" rx="10" fill="__BG2__" stroke="__GRID__" stroke-width="1.5"/>
  <rect x="1.5" y="1.5" width="97" height="97" rx="10" fill="none" stroke="$brand" stroke-width="1.5"
        stroke-dasharray="388" stroke-dashoffset="388" opacity="0.9">
    <animate attributeName="stroke-dashoffset" values="388;0;0;388" keyTimes="0;0.25;0.9;1"
             dur="9s" calcMode="spline" keySplines="0.22 1 0.36 1;0 0 1 1;0.4 0 1 1" repeatCount="indefinite"/>
  </rect>
  <g transform="translate(26,26)" opacity="0">
    $icon
    <animate attributeName="opacity" values="0;1;1;1" keyTimes="0;0.18;0.95;1" dur="9s" repeatCount="indefinite"/>
  </g>
</svg>
EOF
  emit "$stem" "$TPL/i.svg"
}
mkicon icon-email "Email" "#d14836" \
  '<g fill="none" stroke="#d14836" stroke-width="3.4" stroke-linejoin="round"><rect x="1" y="6" width="46" height="36" rx="4"/><path d="M3 10 24 26 45 10"/></g>'
mkicon icon-linkedin "LinkedIn" "#0a66c2" \
  '<g fill="#0a66c2"><rect x="1" y="1" width="46" height="46" rx="7"/></g><g fill="#ffffff"><circle cx="13" cy="14" r="4"/><rect x="9.5" y="20" width="7" height="19"/><path d="M22 20h6.7v2.7h.1c.9-1.6 3.2-3.3 6.6-3.3 7 0 8.3 4.4 8.3 10.2V39h-7v-8.3c0-2 0-4.6-2.9-4.6s-3.4 2.2-3.4 4.4V39h-7z"/></g>'
mkicon icon-github "GitHub" "__FG__" \
  '<path fill="__FG__" d="M24 1C11.3 1 1 11.3 1 24c0 10.2 6.6 18.8 15.7 21.8 1.2.2 1.6-.5 1.6-1.1v-4c-6.4 1.4-7.7-3.1-7.7-3.1-1-2.7-2.5-3.4-2.5-3.4-2.1-1.4.2-1.4.2-1.4 2.3.2 3.5 2.4 3.5 2.4 2.1 3.5 5.4 2.5 6.7 1.9.2-1.5.8-2.5 1.5-3.1-5.1-.6-10.5-2.6-10.5-11.4 0-2.5.9-4.6 2.4-6.2-.2-.6-1-3 .2-6.2 0 0 1.9-.6 6.3 2.4 1.8-.5 3.8-.8 5.7-.8s3.9.3 5.7.8c4.4-3 6.3-2.4 6.3-2.4 1.2 3.2.5 5.6.2 6.2 1.5 1.6 2.4 3.7 2.4 6.2 0 8.8-5.4 10.8-10.5 11.4.8.7 1.6 2.1 1.6 4.3v6.4c0 .6.4 1.3 1.6 1.1C40.4 42.8 47 34.2 47 24 47 11.3 36.7 1 24 1z"/>'

# ───────────────────────────── nav buttons ─────────────────────────────
# One SVG per button so each keeps its own anchor link.
mknav () {  # mknav <stem> <label> <width> <textLength> <primary 0|1> <delay>
  local stem="$1" label="$2" w="$3" tl="$4" primary="$5" delay="$6"
  local fill stroke tcolor
  if [ "$primary" = 1 ]; then
    fill="__A1__"; stroke="__A1__"; tcolor="__BG__"
  else
    fill="__BG2__"; stroke="__GRID__"; tcolor="__FG__"
  fi
  cat > "$TPL/n.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 $w 40" width="$w" height="40" role="img" aria-label="$label">
  <title>$label</title>
  <defs>$LATOFACE7</defs>
  <rect x="1" y="1" width="$((w - 2))" height="38" rx="10" fill="$fill" stroke="$stroke" stroke-width="1.5"/>
  <rect x="1" y="1" width="$((w - 2))" height="38" rx="10" fill="none" stroke="__A2__" stroke-width="1.5"
        stroke-dasharray="$((w * 2 + 76))" stroke-dashoffset="$((w * 2 + 76))" opacity="0.85">
    <animate attributeName="stroke-dashoffset" values="$((w * 2 + 76));0;0;$((w * 2 + 76))"
             keyTimes="0;0.3;0.85;1" dur="12s" begin="$delay" calcMode="spline"
             keySplines="0.22 1 0.36 1;0 0 1 1;0.4 0 1 1" repeatCount="indefinite"/>
  </rect>
  <text x="$((w / 2))" y="25" font-family="$FONT" font-size="15" font-weight="600" fill="$tcolor"
        text-anchor="middle" textLength="$tl" lengthAdjust="spacing">$label</text>
</svg>
EOF
  emit "$stem" "$TPL/n.svg"
}
mknav nav-vibe     "Vibe coding &amp; AI automation" 250 208 1 0s
mknav nav-projects "Projects"                        104  64 0 0.3s
mknav nav-skills   "Skills"                           88  48 0 0.6s
mknav nav-beyond   "Beyond code"                     130  90 0 0.9s
mknav nav-activity "Activity"                        104  64 0 1.2s
mknav nav-contact  "Contact"                         100  60 0 1.5s
