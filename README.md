<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/hero-dark-r2.svg">
  <img src="assets/hero-light-r2.svg" alt="Ebin Roby — machine learning, AI automation, vibe coder" width="100%">
</picture>

<p align="center">
  <a href="#vibe-coding"><b>Vibe coding &amp; AI automation</b></a> ·
  <a href="#projects">Projects</a> ·
  <a href="#skills">Skills</a> ·
  <a href="#beyond-code">Beyond code</a> ·
  <a href="#activity">Activity</a> ·
  <a href="#contact">Contact</a>
</p>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/marquee-dark-r2.svg">
  <img src="assets/marquee-light-r2.svg" alt="Python, scikit-learn, FastAPI, Django, React, Node.js, OpenAI, Anthropic, Gemini, Power BI, prompt engineering, workflow automation" width="100%">
</picture>

<h3 id="about"><picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/head-about-dark-r2.svg">
  <img src="assets/head-about-light-r2.svg" alt="About" width="100%">
</picture></h3>

**Vibe coder, AI automation builder, machine learning engineer.** Diploma in
Computer Software Engineering, focused on machine learning, backend development
and cybersecurity. I like problems where the work isn't finished until someone
can actually use the result — so my projects run the whole way from a dataset to
a deployed API to a working interface.

Outside the editor I've led a six-person AI/ML team, run Generative AI workshops
in six government schools, and served as a Cyber Security Ambassador under the
Superintendent of Police, Thrissur.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/metrics-dark-r2.svg">
  <img src="assets/metrics-light-r2.svg" alt="82.0 percent attrition model accuracy, 99.25 percent mushroom model accuracy, zero runtime dependencies in Orbit, 10 public projects" width="100%">
</picture>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/divider-dark-r2.svg">
  <img src="assets/divider-light-r2.svg" alt="" width="100%">
</picture>

<h3 id="vibe-coding"><picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/head-vibe-dark-r2.svg">
  <img src="assets/head-vibe-light-r2.svg" alt="Vibe coder, and an engineer about it" width="100%">
</picture></h3>

**I vibe-code — deliberately, and fast.** AI writes the first version; I read
every line, test it, and harden what survives. It is how I cover this much
ground: trained models, a Django platform, a React dashboard and a
zero-dependency Node server, all shipped and documented.

The skill is not prompting. It is knowing which parts of generated code need
rewriting by hand — in [Orbit](https://github.com/ebinrobycode/orbit-ai-workspace)
the streaming parser and the credential handling are hand-written and tested
precisely because that is where generated code quietly gets things wrong.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/pipeline-dark-r2.svg">
  <img src="assets/pipeline-light-r2.svg" alt="How I build: dataset, trained model, REST API, interface" width="100%">
</picture>

**Building AI into products.** Multi-provider LLM integration (OpenAI, Anthropic,
Gemini, OpenRouter) behind a single interface, streaming responses over SSE with
real cancellation, and keys that never reach the browser — see
[Orbit](https://github.com/ebinrobycode/orbit-ai-workspace) and
[AI Service Hub](https://github.com/ebinrobycode/ai-service-hub).

**Automation.** Report pipelines that regenerate themselves from saved metrics
([mushroom-classification](https://github.com/ebinrobycode/mushroom-classification)
rebuilds its PDF and every chart from one command), scripted data and build
workflows, and prompt plumbing designed so a model's output is validated before
anything downstream trusts it.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/divider-dark-r2.svg">
  <img src="assets/divider-light-r2.svg" alt="" width="100%">
</picture>

<h3 id="projects"><picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/head-projects-dark-r2.svg">
  <img src="assets/head-projects-light-r2.svg" alt="Projects" width="100%">
</picture></h3>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/cat-ml-dark-r2.svg">
  <img src="assets/cat-ml-light-r2.svg" alt="Machine learning" width="100%">
</picture>

**[Employee Attrition Prediction](https://github.com/ebinrobycode/employee-attrition-prediction)**
Scores employee turnover risk as Low / Moderate / High and explains the drivers behind each prediction. Random Forest at **82.0% test accuracy**, macro ROC-AUC 0.943, selected over Decision Tree and KNN with 5-fold stratified cross-validation. Leakage-safe pipeline and domain feature engineering.
`scikit-learn` `FastAPI` `pandas`

**[Mushroom Classification](https://github.com/ebinrobycode/mushroom-classification)**
Edible vs. poisonous prediction from physical characteristics. Bernoulli Naive Bayes at **99.25% test accuracy**, ROC-AUC 0.9998, benchmarked against Multinomial NB, Gaussian NB and a Decision Tree. Regenerates its own PDF report and charts.
`scikit-learn` `FastAPI` `ReportLab`

**[Face Finder](https://github.com/ebinrobycode/face-detection)**
Face detection on uploaded photos using OpenCV's YuNet ONNX detector, with confidence-labelled boxes and tuneable thresholds. Detection logic kept out of the UI layer and unit-tested.
`OpenCV` `Streamlit` `ONNX`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/cat-stack-dark-r2.svg">
  <img src="assets/cat-stack-light-r2.svg" alt="Full-stack and AI" width="100%">
</picture>

**[Orbit — local AI workspace](https://github.com/ebinrobycode/orbit-ai-workspace)**
A **zero-dependency** Node.js server unifying chat, image and video generation across five AI providers. Hand-written streaming SSE parser that survives chunk-split frames, CRLF and UTF-8 characters split mid-byte; three provider wire formats normalised behind one interface; CSP, Host/Origin checks, session-token CSRF protection, atomic `0600` credential storage and real upstream cancellation.
`Node.js 22` `no packages`

**[AI Service Hub](https://github.com/ebinrobycode/ai-service-hub)**
Service-centre booking platform — two account types on a custom Django user model, a two-sided booking workflow, profile management with image upload, and an OpenAI-backed assistant. Built as the lead of a six-person team.
`Django` `OpenAI API` `SQLite`

**[Student Performance Analyser](https://github.com/ebinrobycode/student-performance-analyser)**
Multi-role academic dashboard: Student, Teacher, Tutor and HOD each get their own view of marks, attendance, at-risk flags and department pass rates. Recharts visualisations, CSV import, Express API.
`React` `Express` `Recharts`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/cat-data-dark-r2.svg">
  <img src="assets/cat-data-light-r2.svg" alt="Front-end and data" width="100%">
</picture>

**[ElectroVista Power BI pack](https://github.com/ebinrobycode/electrovista-powerbi-analytics)**
A complete retail analytics build pack — cleaned datasets, a 17-measure DAX library covering inventory valuation, margin and growth, a report theme, and a visual-by-visual build guide.
`Power BI` `DAX`

**[Vitamin AI](https://github.com/ebinrobycode/vitamin-ai)**
Nutrition-screening UI prototype: a four-scan flow that composes one wellness report with a derived health score. *The analysis layer is simulated — this is a UI/UX and state-management piece, not a diagnostic tool.*
`React 19` `Tailwind v4` `Framer Motion`

**[LawDost](https://github.com/ebinrobycode/law-advisor)**
Indian legal-help assistant: a keyword-routed guidance engine that answers in numbered procedures citing the relevant provision, e.g. the right to a free FIR copy under §154 CrPC. *Rule-based by design — a hallucinated legal procedure is worse than no answer.*
`React 19` `Framer Motion`

**[Dino Jump](https://github.com/ebinrobycode/dino-jump)**
The Chrome dino game rebuilt from scratch on an HTML5 canvas — hand-written game loop with delta timing, sprites rasterised from ASCII maps, particle effects and a local leaderboard. No frameworks, no image assets.
`Vanilla JS` `Canvas`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/divider-dark-r2.svg">
  <img src="assets/divider-light-r2.svg" alt="" width="100%">
</picture>

<h3 id="skills"><picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/head-skills-dark-r2.svg">
  <img src="assets/head-skills-light-r2.svg" alt="Skills" width="100%">
</picture></h3>

**Languages** — Python · JavaScript (ES6+) · Java · C · C++ · PHP · SQL · DAX · HTML/CSS

**ML &amp; data** — scikit-learn · pandas · NumPy · Matplotlib · Seaborn · OpenCV · cross-validation, ROC-AUC and confusion-matrix evaluation · feature engineering · leakage-safe pipelines

**AI &amp; automation** — vibe coding (AI-assisted development, reviewed and tested) · OpenAI, Anthropic and Gemini APIs · multi-provider adapters · streaming (SSE) responses and cancellation · prompt engineering · scripted report and build pipelines

**Backend** — FastAPI · Django · Express · Node.js standard library · REST and OpenAPI design · authentication and role-based access

**Frontend** — React 19 · React Router · Vite · Tailwind CSS · Framer Motion · Recharts · HTML5 Canvas · animated SVG

**Data &amp; BI** — Power BI · DAX measure design · data modelling · report design

**Security** — Google Cybersecurity Certificate · ethical hacking fundamentals · secure-by-default web server design (CSP, CSRF, DNS-rebinding protection)

**Tools** — Git · GitHub · VS Code · Streamlit · SQLite · MS Office · Google Workspace

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/divider-dark-r2.svg">
  <img src="assets/divider-light-r2.svg" alt="" width="100%">
</picture>

<h3 id="beyond-code"><picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/head-beyond-dark-r2.svg">
  <img src="assets/head-beyond-light-r2.svg" alt="Beyond code" width="100%">
</picture></h3>

**Leadership &amp; outreach**
- Cyber Security Ambassador under the Superintendent of Police, Thrissur
- Conducted Generative AI workshops at six government schools in the Thrissur region
- Career Ambassador for KKMMPTC; led the six-person team that built the college website
- Voice of Stakeholder (VOS) training, Young Innovators Program (YIP)
- Volunteer, Kerala District Skill Fair at Government Engineering College, Thrissur

**Credentials**
- Google Cybersecurity Certification Program
- Ethical Hacking 2023 — Technovalley Software
- Core Java internship — Techmindz / Ndimensionz, Kochi
- Published manuscript — *International Journal of Advance Research and Innovative Ideas in Education*
- AWS Cloud Computing, Python, Cyber Security, HTML Advanced — Programming Hub
- EnglishScore CEFR B2

**Athletics** — CBSE National Meet 2019–20, U-19 5000 m (3rd) · CBSE Cluster X, U-19 javelin (2nd) and 5000 m (3rd) · Red Bull Neymar Jr's Five 2022 semi-finalist

**Languages** — English · Malayalam · Hindi

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/divider-dark-r2.svg">
  <img src="assets/divider-light-r2.svg" alt="" width="100%">
</picture>

<h3 id="activity"><picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/head-activity-dark-r2.svg">
  <img src="assets/head-activity-light-r2.svg" alt="Activity" width="100%">
</picture></h3>

<p align="center">
  <a href="https://github.com/ebinrobycode?tab=repositories">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://github-readme-stats.vercel.app/api?username=ebinrobycode&show_icons=true&hide_border=true&include_all_commits=true&count_private=true&theme=github_dark&bg_color=00000000&title_color=58a6ff&icon_color=3fb950&text_color=8b949e">
      <img src="https://github-readme-stats.vercel.app/api?username=ebinrobycode&show_icons=true&hide_border=true&include_all_commits=true&count_private=true&bg_color=00000000&title_color=0969da&icon_color=1a7f37&text_color=656d76" alt="GitHub statistics for ebinrobycode" height="165">
    </picture>
  </a>
  <a href="https://github.com/ebinrobycode?tab=repositories">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://github-readme-stats.vercel.app/api/top-langs/?username=ebinrobycode&layout=compact&langs_count=8&hide_border=true&theme=github_dark&bg_color=00000000&title_color=58a6ff&text_color=8b949e">
      <img src="https://github-readme-stats.vercel.app/api/top-langs/?username=ebinrobycode&layout=compact&langs_count=8&hide_border=true&bg_color=00000000&title_color=0969da&text_color=656d76" alt="Most used languages across ebinrobycode's repositories" height="165">
    </picture>
  </a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://streak-stats.demolab.com?user=ebinrobycode&hide_border=true&background=00000000&ring=58a6ff&fire=3fb950&currStreakLabel=8b949e&sideLabels=8b949e&dates=8b949e&stroke=30363d">
    <img src="https://streak-stats.demolab.com?user=ebinrobycode&hide_border=true&background=00000000&ring=0969da&fire=1a7f37&currStreakLabel=656d76&sideLabels=656d76&dates=656d76&stroke=d0d7de" alt="Contribution streak for ebinrobycode" height="165">
  </picture>
</p>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/ebinrobycode/ebinrobycode/output/snake-dark.svg">
  <img src="https://raw.githubusercontent.com/ebinrobycode/ebinrobycode/output/snake.svg" alt="A snake eating the contribution graph of ebinrobycode" width="100%">
</picture>

<sub>The cards above are rendered live by [github-readme-stats](https://github.com/anuraghazra/github-readme-stats) and [streak-stats](https://github.com/DenverCoder1/github-readme-streak-stats); the contribution snake is regenerated every six hours by a GitHub Action in this repository.</sub>

<h3 id="contact"><picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/head-contact-dark-r2.svg">
  <img src="assets/head-contact-light-r2.svg" alt="Contact" width="100%">
</picture></h3>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/footer-dark-r2.svg">
  <img src="assets/footer-light-r2.svg" alt="Open to opportunities in machine learning, backend, full-stack and AI automation — Kodakara, Thrissur, Kerala" width="100%">
</picture>

<p align="center">
  <a href="mailto:ebin.official@gmail.com">
    <img src="https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white" alt="Email">
  </a>
  <a href="https://www.linkedin.com/in/ebin-roby/">
    <img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn">
  </a>
  <a href="https://github.com/ebinrobycode">
    <img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub">
  </a>
</p>

<p align="center"><sub>Vibe coder — AI writes the draft, I ship the product.</sub></p>
