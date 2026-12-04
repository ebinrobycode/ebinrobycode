<h1 align="center">Ebin Roby</h1>

<p align="center">
  Computer engineer building end-to-end systems — trained models, the APIs around them,<br>
  and interfaces people can actually use.
</p>

<p align="center">
  <a href="#projects">Projects</a> ·
  <a href="#skills">Skills</a> ·
  <a href="#beyond-code">Beyond code</a> ·
  <a href="#contact">Contact</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python">
  <img src="https://img.shields.io/badge/scikit--learn-F7931E?style=flat-square&logo=scikitlearn&logoColor=white" alt="scikit-learn">
  <img src="https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white" alt="FastAPI">
  <img src="https://img.shields.io/badge/Django-092E20?style=flat-square&logo=django&logoColor=white" alt="Django">
  <img src="https://img.shields.io/badge/React-61DAFB?style=flat-square&logo=react&logoColor=black" alt="React">
  <img src="https://img.shields.io/badge/Node.js-5FA04E?style=flat-square&logo=nodedotjs&logoColor=white" alt="Node.js">
  <img src="https://img.shields.io/badge/Power%20BI-F2C811?style=flat-square&logo=powerbi&logoColor=black" alt="Power BI">
</p>

---

### About

Diploma in Computer Software Engineering, with a focus on machine learning,
backend development and cybersecurity. I like problems where the work isn't
finished until someone can actually use the result — so most of my projects go
all the way from a dataset to a deployed API to a working interface.

Outside the editor I've led a six-person AI/ML team, run Generative AI workshops
in six government schools, and served as a Cyber Security Ambassador under the
Superintendent of Police, Thrissur.

---

<h3 id="projects">Projects</h3>

#### 🤖 Machine learning

**[Employee Attrition Prediction](https://github.com/ebinrobycode/employee-attrition-prediction)**
Scores employee turnover risk as Low / Moderate / High and explains the drivers behind each prediction. Random Forest at **82.0% test accuracy**, macro ROC-AUC 0.943, selected over Decision Tree and KNN with 5-fold stratified cross-validation. Leakage-safe pipeline and domain feature engineering.
`scikit-learn` `FastAPI` `pandas`

**[Mushroom Classification](https://github.com/ebinrobycode/mushroom-classification)**
Edible vs. poisonous prediction from physical characteristics. Bernoulli Naive Bayes at **99.25% test accuracy**, ROC-AUC 0.9998, benchmarked against Multinomial NB, Gaussian NB and a Decision Tree. Generates its own PDF report and charts.
`scikit-learn` `FastAPI` `ReportLab`

**[Face Finder](https://github.com/ebinrobycode/face-detection)**
Face detection on uploaded photos using OpenCV's YuNet ONNX detector, with confidence-labelled boxes and tuneable thresholds. Detection logic kept out of the UI layer and unit-tested.
`OpenCV` `Streamlit` `ONNX`

#### 🧩 Full-stack

**[Orbit — local AI workspace](https://github.com/ebinrobycode/orbit-ai-workspace)**
A **zero-dependency** Node.js server unifying chat, image and video generation across five AI providers. Hand-written streaming SSE parser that survives chunk-split frames, CRLF and UTF-8 characters split mid-byte; three provider wire formats normalised behind one interface; CSP, Host/Origin checks, session-token CSRF protection, atomic `0600` credential storage and real upstream cancellation.
`Node.js 22` `no packages`

**[AI Service Hub](https://github.com/ebinrobycode/ai-service-hub)**
Service-centre booking platform — two account types on a custom Django user model, a two-sided booking workflow, profile management with image upload, and an OpenAI-backed assistant. Built as the lead of a six-person team.
`Django` `OpenAI API` `SQLite`

**[Student Performance Analyser](https://github.com/ebinrobycode/student-performance-analyser)**
Multi-role academic dashboard: Student, Teacher, Tutor and HOD each get their own view of marks, attendance, at-risk flags and department pass rates. Recharts visualisations, CSV import, Express API.
`React` `Express` `Recharts`

#### 📊 Front-end & data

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

---

<h3 id="skills">Skills</h3>

**Languages** — Python · JavaScript (ES6+) · Java · C · C++ · PHP · SQL · DAX · HTML/CSS

**ML & data** — scikit-learn · pandas · NumPy · Matplotlib · Seaborn · OpenCV · cross-validation, ROC-AUC and confusion-matrix evaluation · feature engineering · leakage-safe pipelines

**Backend** — FastAPI · Django · Express · Node.js standard library · REST and OpenAPI design · server-sent events · authentication and role-based access

**Frontend** — React 19 · React Router · Vite · Tailwind CSS · Framer Motion · Recharts · HTML5 Canvas

**AI integration** — OpenAI, Anthropic and Gemini APIs · streaming responses · multi-provider adapters

**Data & BI** — Power BI · DAX measure design · data modelling · report design

**Security** — Google Cybersecurity Certificate · ethical hacking fundamentals · secure-by-default web server design (CSP, CSRF, DNS-rebinding protection)

**Tools** — Git · GitHub · VS Code · Streamlit · SQLite · SQL · MS Office · Google Workspace

---

<h3 id="beyond-code">Beyond code</h3>

**Leadership & outreach**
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

---

<h3 id="contact">Contact</h3>

<p align="center">
  <a href="mailto:ebin.official@gmail.com">
    <img src="https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white" alt="Email">
  </a>
  <a href="https://github.com/ebinrobycode">
    <img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub">
  </a>
</p>

<p align="center"><sub>Kodakara, Thrissur, Kerala · open to opportunities in ML, backend and full-stack development</sub></p>
