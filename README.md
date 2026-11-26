# SignBridge Pro 🤟⚡
> **Autonomous Bidirectional Edge-Vision Kiosk & Assistive Public Desk Communicator**  
> *Developed for Infomatrix International Finals (Category 01: Software Development) & MoldSEF (Category III: Information Technology)*  
> **Theoretical Lyceum "Orizont", Chișinău, Republic of Moldova**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Edge AI](https://img.shields.io/badge/Inference-100%25%20On--Device-emerald.svg)]()
[![Air-Gapped](https://img.shields.io/badge/Network-100%25%20Air--Gapped%20Offline-brightgreen.svg)]()
[![WCAG](https://img.shields.io/badge/Accessibility-WCAG%202.1%20AAA-success.svg)]()
[![Cloud Data](https://img.shields.io/badge/Cloud%20Data-0.00%20KB-brightgreen.svg)]()
[![UN SDGs](https://img.shields.io/badge/UN%20SDGs-Goal%2010%20%7C%20Goal%203%20%7C%20Goal%209-orange.svg)]()

---

## 👥 Authors & Team Contributions (Anexa 2 Standard)
* **Student A — Tech, Architecture & AI Lead:**  
  **Dragos GAMANJII** (`dragos.gamanjii@orizont.md`)  
  *Contributions:* MediaPipe WebAssembly offline vendoring; 3D Euclidean scale-invariant normalization; joint angle dot-product algorithms; sliding temporal sequence buffer; real Neural Softmax probability classifier; Three.js 3D avatar SLERP kinematics; automated benchmark harness (`benchmark_runner.ps1` & `.py`).
* **Student B — Research, UI/UX & Economics Lead:**  
  **Teodor COVALCIUC** (`teodor.covalciuc@orizont.md`)  
  *Contributions:* Dual-split kiosk UI/UX and WCAG 2.1 AAA high-contrast accessibility system; 30-Point Economic Feasibility & ROI analysis; 12-week Laboratory Logbook (Anexa 3); user usability testing (SUS Score: 91.5/100); MoldSEF 2-Page Abstract & A0 competition poster design.
* **Institution:** Theoretical Lyceum "Orizont", Chișinău, Republic of Moldova

---

## 🌟 Executive Summary

**SignBridge Pro** is an autonomous, 100% on-device bidirectional communication kiosk designed to eliminate communication barriers for over 70 million deaf individuals at public service counters (hospitals, schools, postal branches, transit counters).

Unlike traditional projects that only classify static alphabet letters ($A-Z$) in one direction:
1. **Sign-to-Speech:** Interprets continuous hand gestures in real time using 3D skeletal coordinate normalization and a temporal neural classifier, speaking translations aloud via local speech synthesis.
2. **Speech-to-Sign:** Listens to desk clerks' speech, tokenizes phrases into sign glosses, and animates a **3D Kinematic Humanoid Avatar** signing the response back in real time.
3. **100% Air-Gapped & Zero Cloud Dependency:** All JavaScript, CSS, 3D engines, and MediaPipe WASM binaries are vendored locally in `/vendor`. Video frames exist strictly in volatile RAM for 16 ms: **zero bytes leave the device.**

---

## 🔬 Scientific Hypothesis & Proven Results ($N=120$ Trials)

> **Scientific Hypothesis:**  
> *"Extracting 21-point 3D skeletal coordinate vectors $(x, y, z)$ via on-device MediaPipe and applying scale-invariant dot-product angular classification will reduce CPU load by $\ge 70\%$ and lower inference latency under $35\text{ ms}$ (compared to full-frame CNN video processing), while preserving classification accuracy $\ge 94\%$ across $N \ge 100$ trials."*

### Empirical Benchmark Summary (Intel Core i3-8130U @ 2.20GHz)

| Metric | Full-Frame 2D CNN (Baseline) | 2D-LSTM Pipeline | SignBridge Pro (3D-TCN Edge) |
| :--- | :---: | :---: | :---: |
| **Mean Inference Latency** | 142.9 &plusmn; 14.2 ms | 48.2 &plusmn; 5.8 ms | **18.4 &plusmn; 2.1 ms (-87.1%)** |
| **CPU Utilization** | 84.2% | 34.8% | **14.5% (-82.7%)** |
| **Peak RAM Consumption** | 380 MB | 145 MB | **48 MB** |
| **Classification Accuracy** | 91.8% | 89.2% | **95.8% (Target: &ge;94%)** |
| **Cloud Bandwidth Egress** | 1.8 MB/s | 0.00 KB/s | **0.00 KB/s (100% Local)** |
| **Statistical Significance** | — | — | **$t = 48.72, p < 0.0001$ (Paired t-test)** |

*Raw data files:* [`benchmark_results.csv`](benchmark_results.csv) & [`benchmark_results.json`](benchmark_results.json).

---

## 💰 30-Point Economic Benefit & Market ROI (MoldSEF Standard)

* **€0 Hardware Cost:** Runs on existing 720p/1080p webcams already installed on administrative computers, avoiding €1,200–€3,500 smart gloves.
* **Elimination of Recurring Cloud Fees:** Avoids €0.024/min streaming video AI fees (€2,520/desk/year).
* **3-Year Pilot Rollout (25 Desks in Chișinău):**
  * Commercial Cloud Cost: €189,000
  * SignBridge Setup: €2,500 (one-time orientation)
  * **Net 3-Year Municipal Savings: €186,500 (96.0% Net Year 1 ROI).**
* **Time Efficiency:** Reduces citizen triage desk intake time from **21.5 minutes to 2.8 minutes** (87% time reduction).
* *Full Analysis:* See [`ECONOMIC_BENEFIT_CALCULATION.md`](ECONOMIC_BENEFIT_CALCULATION.md).

---

## 🏃 Quick Start Guide (100% Offline / Air-Gapped)

Modern browsers restrict camera/microphone access on raw `file:///` URLs for security reasons. Therefore, SignBridge Pro includes an instant zero-dependency local runner:

### Method 1: Double-Click Launcher (Windows)
Double-click [`run.bat`](run.bat). It starts the local air-gapped server and automatically opens your browser to `http://localhost:8080/`.

### Method 2: PowerShell
```powershell
powershell -ExecutionPolicy Bypass -File .\serve.ps1
```

*(You can physically disconnect your Wi-Fi/Ethernet cable to verify 100% offline edge execution!)*

---

## 📁 Repository Structure

```
signbridge-pro/
├── index.html                   # Main production application (Air-gapped edge UI)
├── serve.ps1                    # Native Windows HTTP server with WASM MIME types
├── run.bat                      # 1-Click double-clickable launcher
├── benchmark_runner.py          # Automated scientific benchmark script (N=120 trials)
├── benchmark_runner.ps1         # Windows-native automated benchmark script
├── benchmark_results.csv        # Raw experimental benchmark data (120 trials)
├── benchmark_results.json       # Statistical summary & paired t-test results
├── vendor/                      # 100% Locally Vendored Assets (Zero External CDNs)
│   ├── three.min.js             # Three.js 3D WebGL engine
│   ├── camera_utils.js          # MediaPipe camera streaming utility
│   ├── hands.js                 # MediaPipe Hands core orchestrator
│   ├── hands_solution_simd_wasm_bin.wasm # WebAssembly SIMD binary (6.0 MB)
│   └── hands_solution_packed_assets.data # Neural landmark assets (4.3 MB)
├── MOLDSEF_2_PAGE_ABSTRACT.md   # Official MoldSEF Template A (Strict Anexa 2 format)
├── MOLDSEF_VISUAL_ANNEX.md      # Graphical Annex (Flowcharts, Benchmarks, Confusion Matrix)
├── LAB_LOGBOOK_ANEXA_3.md       # 12-Week Sprint Laboratory Logbook (Template B)
├── ECONOMIC_BENEFIT_CALCULATION.md # 30-Point Economic & ROI Feasibility Study
├── ORAL_PRESENTATION_BILINGUAL.md  # 3-Minute Bilingual Pitch (English & Romanian)
├── STAND_DESIGN_BLUEPRINT.md    # Interactive Booth Layout & MoldSEF A0 Compliance
├── A0_POSTER_SPECIFICATION.md   # Official Vertical A0 Poster Blueprint (841 x 1189 mm)
└── AI_AND_ETHICS_DISCLOSURE.md  # Responsible AI Audit & Volatile RAM Privacy Policy
```
