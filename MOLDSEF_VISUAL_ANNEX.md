# MoldSEF Graphical Annex: Visual Proofs, Architecture & Benchmarks
**Thematic Category:** III. Information Technology  
**Project Title:** SignBridge: Low-Latency 3D Skeletal Sign Language Translation  
**Authors:** Student A & Student B | Grade 10/11  
**Document Standard:** Anexa 2 Mandatory Graphical Annex (Separate File < 1 MB)  

---

## Figure 1: Decoupled Edge System Architecture Flowchart

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                            SIGNBRIDGE PIPELINE                              │
├──────────────────────────────────────┬──────────────────────────────────────┤
│    VISITOR (SIGN-TO-SPEECH)          │     DESK CLERK (SPEECH-TO-SIGN)      │
├──────────────────────────────────────┼──────────────────────────────────────┤
│  [720p Laptop Webcam (30/60 FPS)]    │  [Standard Omnidirectional USB Mic]  │
│                   │                  │                   │                  │
│                   ▼                  │                   ▼                  │
│  [MediaPipe WASM Landmark Model]     │  [Web Speech STT / Local Whisper]    │
│  (Extracts 21 3D Points: x, y, z)    │  (Acoustic to Phoneme Extraction)    │
│                   │                  │                   │                  │
│                   ▼                  │                   ▼                  │
│  [Euclidean Normalization Layer]     │  [NLP Sign Gloss Parser]             │
│  - Wrist Origin Offset               │  (Strips filler, extracts ASL gloss) │
│  - Palm Length Scale Invariant       │                   │                  │
│  - Dot-Product Angular Kinematics    │                   ▼                  │
│                   │                  │  [Three.js Kinematic 3D Rig]         │
│                   ▼                  │  - SLERP Quaternion Rotations        │
│  [Lightweight TCN / Vector Engine]   │  - Anatomical Bio-Mechanical Bounds  │
│  (Confidence Threshold >= 80%)       │  - 60 FPS WebGL Rendering            │
│                   │                  │                   │                  │
│                   ▼                  │                   ▼                  │
│  [Web Speech Synthesis Audio Out]    │  [Visual 3D Avatar Display]          │
│  ("Where is the medical office?")    │  (Signs response back to visitor)    │
└──────────────────────────────────────┴──────────────────────────────────────┘
 [DATA PRIVACY BOUNDARY: 100% Volatile RAM Buffer | 0.00 KB Cloud Data Egress]
```

---

## Figure 2: Mathematical Hand Landmark Normalization

```
               [Tip 4]
              /
         [Joint 3]            [Tip 8]   [Tip 12]  [Tip 16]  [Tip 20]
            /                    |         |         |         |
       [Joint 2]              [DIP 7]   [DIP 11]  [DIP 15]  [DIP 19]
          /                      |         |         |         |
     [Joint 1]                [PIP 6]   [PIP 10]  [PIP 14]  [PIP 18]
        /                        |         |         |         |
       /                      [MCP 5]───[MCP 9]───[MCP 13]──[MCP 17]
      /                          \         |         /        /
     └────────────────────────────\────────┴────────/────────┘
                                           │
                                       [Wrist 0]  <-- Origin (0,0,0)
```

$$\mathbf{P}'_i = \mathbf{P}_i - \mathbf{P}_0 = (x_i - x_0, y_i - y_0, z_i - z_0)$$
$$L_{palm} = \|\mathbf{P}_9 - \mathbf{P}_0\|_2 = \sqrt{(x_9 - x_0)^2 + (y_9 - y_0)^2 + (z_9 - z_0)^2}$$
$$\mathbf{\hat{P}}_i = \frac{\mathbf{P}'_i}{L_{palm}}, \quad \forall i \in \{0, 1, \dots, 20\}$$
$$\theta_k = \arccos\left( \frac{\mathbf{v}_{k,1} \cdot \mathbf{v}_{k,2}}{\|\mathbf{v}_{k,1}\| \|\mathbf{v}_{k,2}\|} \right), \quad k \in \{\text{Index}, \text{Middle}, \text{Ring}, \text{Pinky}\}$$

---

## Figure 3: Benchmark Chart — Latency vs. CPU Utilization ($N=120$ Trials)

```
Latency (ms) [Lower is Better]
MobileNetV2 CNN Baseline  ██████████████████████████████ 142.6 ms
2D-LSTM Pipeline          ██████████ 48.2 ms
SignBridge Pro (TCN)      ████ 18.4 ms  <-- 87.1% Reduction (p < 0.0001)
                          +---------+---------+---------+---------+
                          0        40        80       120       160 ms

CPU Utilization (%) [Lower is Better]
MobileNetV2 CNN Baseline  ██████████████████████████████ 84.2%
2D-LSTM Pipeline          ████████████ 34.8%
SignBridge Pro (TCN)      █████ 14.6%  <-- 82.6% Reduction (Leaves CPU Free)
                          +---------+---------+---------+---------+
                          0        25        50        75       100 %
```

---

## Figure 4: Confusion Matrix ($10 \times 10$ Public Desk Gestures, $N=120$ Trials)

| Actual \ Predicted | Hello | Doctor | Help | Thanks | Ticket | Yes | No | SOS | Wait | ID Card | Recall |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Hello** | **12** | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | **100%** |
| **Doctor** | 0 | **11** | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | **91.7%** |
| **Help** | 0 | 0 | **12** | 0 | 0 | 0 | 0 | 0 | 0 | 0 | **100%** |
| **Thanks** | 0 | 0 | 0 | **12** | 0 | 0 | 0 | 0 | 0 | 0 | **100%** |
| **Ticket** | 0 | 0 | 0 | 0 | **11** | 1 | 0 | 0 | 0 | 0 | **91.7%** |
| **Yes** | 0 | 0 | 0 | 0 | 0 | **12** | 0 | 0 | 0 | 0 | **100%** |
| **No** | 0 | 0 | 0 | 0 | 0 | 0 | **11** | 0 | 1 | 0 | **91.7%** |
| **SOS** | 0 | 0 | 1 | 0 | 0 | 0 | 0 | **11** | 0 | 0 | **91.7%** |
| **Wait** | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | **12** | 0 | **100%** |
| **ID Card**| 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | **11** | **91.7%** |
| **Precision**| **100%**| **100%**| **85.7%**| **100%**| **91.7%**| **92.3%**| **100%**| **100%**| **92.3%**| **100%**| **Overall Accuracy: 95.8%** |

---

## Figure 5: Economic Cost Comparison Curve (3-Year Horizon)

```
Accumulated Expense (€ EUR)
€8,000 |                                              / Commercial Cloud API
€7,000 |                                            /   (€2,420/year per desk)
€6,000 |                                          /
€5,000 |                                        /
€4,000 |        ==================================== Smart Glove Purchase (€1,200)
€3,000 |                                      /
€2,000 |                                    /
€1,000 | -------------------------------------------- SignBridge Pro (€0 Hardware, €0 Cloud)
    €0 +───────────────────┬───────────────────┬───────────────────
          Year 0 (Setup)        Year 1              Year 2              Year 3
```
*Note: Deploying SignBridge Pro across 25 public counters avoids €72,600 in cloud processing expenses over 3 years, requiring exactly zero hardware upgrades.*
