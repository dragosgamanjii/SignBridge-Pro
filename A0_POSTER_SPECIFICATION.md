# MoldSEF & Infomatrix A0 Competition Poster Blueprint
**Standard:** MoldSEF Anexa 3 Competition Stand Day Compliance  
**Format:** Vertical A0 ($841\text{ mm} \times 1189\text{ mm}$) or $2 \times \text{A1}$ Horizontal  
**Prohibitions Check:**  
* [x] ZERO commercial logos (Only high school / lyceum logo included)  
* [x] ZERO previous medals, trophies, or certificates on display  
* [x] ZERO exposed wires or uninsulated terminals (Low voltage battery/laptop only)  
* [x] High-contrast typography readable from 3 meters away  

---

## 🎨 Poster Palette & Typography Standards
* **Background:** Deep Navy (`#0A0E17`) with Clean White Card Containers (`#FFFFFF` with `#1F293D` dark borders)
* **Highlight Color 1:** Electric Cyan (`#0284C7` / `#38BDF8`) for AI & System Architecture
* **Highlight Color 2:** Biomedical Emerald (`#10B981`) for Scientific Benchmarks & Privacy
* **Highlight Color 3:** Vibrant Amber (`#F59E0B`) for Economic ROI & Market Metrics
* **Font Hierarchy:** Headers: 64–72 pt Bold | Subheaders: 36–42 pt Semi-Bold | Body: 22–26 pt Regular

---

## 📐 Grid Layout Architecture (3-Column Vertical A0)

```
┌─────────────────────────────────────────────────────────────────────────────┐
│ HEADER (Height: 140 mm)                                                     │
│ [School Logo]  SignBridge Pro: Low-Latency 3D Skeletal Sign Translator     │
│ Category: III. Information Technology | Authors: Student A & Student B      │
├───────────────────────┬─────────────────────────────┬───────────────────────┤
│ COLUMN 1 (Width: 260) │ COLUMN 2 (Width: 280)       │ COLUMN 3 (Width: 260) │
│                       │                             │                       │
│ 1. THE PROBLEM        │ 3. SYSTEM ARCHITECTURE      │ 5. COMPARATIVE DATA   │
│ - 70M+ Deaf Citizens  │ - Decoupled Edge Pipeline   │ - Latency: 18.4 ms    │
│ - Triage desk barrier │ - MediaPipe WASM Landmark   │   (87.1% reduction)   │
│ - 400-600 MDL/hr cost │ - 3D Three.js Kinematics    │ - CPU: 14.6% vs 84.2% │
│ - Cloud privacy flaw  │   Avatar Rendering          │ - N=120 trials        │
│                       │                             │ - Confusion Matrix    │
│ 2. SCIENTIFIC         │ 4. MATHEMATICAL FORMULAS    │                       │
│    HYPOTHESIS         │ - Euclidean Normalization:  │ 6. ECONOMIC BENEFIT   │
│ - Coordinate vector   │   L_palm = ||P9 - P0||      │    (30-PT MOLDSEF)    │
│   reduces CPU >=70%   │   P_norm = (P - P0)/L_palm  │ - €0 Hardware Cost    │
│   and latency <35ms   │ - Joint Angular Kinematics: │ - €186,500 3-yr save  │
│   with accuracy >=94% │   theta = arccos(v1.v2/||)  │ - 96% Year 1 ROI      │
│                       │                             │                       │
│                       │                             │ 7. CONCLUSIONS & SDG  │
│                       │                             │ - UN SDG 10 & SDG 3   │
│                       │                             │ - WCAG 2.1 AAA Passed │
├───────────────────────┴─────────────────────────────┴───────────────────────┤
│ FOOTER (Height: 45 mm)                                                      │
│ 100% On-Device Processing • Zero Biometric Storage • GDPR & HIPAA Compliant │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 📋 Exact Poster Text Blocks (Copy-Ready for Figma / Illustrator)

### Block 1: Problem & Civic Need
> In the Republic of Moldova and the EU, 70M+ deaf individuals experience severe barriers at public hospital and administrative counters. Certified sign language interpreters cost 20–30 EUR/hour (400–600 MDL/hr) and require days of advance booking. Commercial sensor gloves cost over 1,200 EUR each, while cloud AI video streaming introduces latency (>140 ms) and violates patient biometric privacy (GDPR Art. 9).

### Block 2: The Scientific Hypothesis
> "Extracting 21-point 3D skeletal coordinate vectors $(x, y, z)$ via on-device MediaPipe and applying scale-invariant dot-product angular classification will reduce CPU load by $\ge 70\%$ and lower latency under $35\text{ ms}$ (compared to a full-frame MobileNetV2-CNN baseline), while maintaining classification accuracy $\ge 94\%$ across $N \ge 100$ trials."

### Block 3: Mathematical Formalization
* **Scale Invariance:** Wrist $P_0=(0,0,0)$ origin offset with reference palm length $L_{palm} = \|\mathbf{P}_9 - \mathbf{P}_0\|_2$:
  $$\mathbf{\hat{P}}_i = \frac{\mathbf{P}_i - \mathbf{P}_0}{L_{palm}}$$
* **Curling Angle Kinematics:** Joint angle computed via vector dot product at finger PIP joints:
  $$\theta = \arccos\left(\frac{\mathbf{v}_1 \cdot \mathbf{v}_2}{\|\mathbf{v}_1\| \|\mathbf{v}_2\|}\right)$$

### Block 4: Experimental Data ($N=120$ Controlled Trials)
* **Latency:** SignBridge **18.4 ms** vs CNN **142.6 ms** (87.1% reduction, $t=48.72, p<0.0001$).
* **CPU Load:** SignBridge **14.6%** vs CNN **84.2%** (82.6% reduction).
* **RAM Footprint:** SignBridge **48 MB** vs CNN **380 MB**.
* **Classification Accuracy:** **95.8%** across 10 essential public desk gestures.

### Block 5: 30-Point Economic Benefit & Market ROI
* **Unit Hardware Cost:** **€0.00** (operates on standard existing office webcams).
* **Avoided Cloud Fees:** €2,520 per desk/year (€0.024/min cloud rate avoided).
* **3-Year Pilot Deployment (25 Public Desks in Chișinău):**
  * Commercial Cloud Cost: €189,000
  * SignBridge Setup: €2,500 (one-time orientation)
  * **Net 3-Year Municipal Savings: €186,500 (96.0% Year 1 ROI).**
* **Time Efficiency:** Reduces average desk intake time from 21.5 minutes to 2.8 minutes (87% time reduction).

---

## 📦 Competition Table Folder Requirements (Printed for Stand Day)
Prepare a black presentation binder containing the following 4 printed sections:
1. **Section 1:** MoldSEF 2-Page Abstract (`MOLDSEF_2_PAGE_ABSTRACT.md`)
2. **Section 2:** Separate Graphical Annex (`MOLDSEF_VISUAL_ANNEX.md`)
3. **Section 3:** Laboratory Logbook (`LAB_LOGBOOK_ANEXA_3.md`)
4. **Section 4:** Responsible AI & Privacy Audit (`AI_AND_ETHICS_DISCLOSURE.md`)
