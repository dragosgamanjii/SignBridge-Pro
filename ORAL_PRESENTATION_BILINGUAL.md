# MoldSEF & Infomatrix Bilingual Pitch Script & Defense
**Presentation Timebox:** Strictly 3 Minutes (Pitch) + 7 Minutes (Jury Q&A)  
**Dual-Language Preparedness:** English (Infomatrix) & Romanian (MoldSEF)  
**Institution:** Theoretical Lyceum "Orizont", Chișinău, Republic of Moldova  
**Team Structure:**  
* **Student A (Tech, Architecture & AI Lead):** Dragos GAMANJII  
* **Student B (Research, UI/UX & Economics Lead):** Teodor COVALCIUC  

---

# 🇬🇧 ENGLISH VERSION (For Infomatrix Bucharest)

### [0:00 - 0:45] The Silent Hook & Problem Statement (Teodor Covalciuc)
*(Action: Maintain complete silence. Step up to webcam. Perform open palm wave.)*
**System Audio (Speaking Aloud):** *"Hello, welcome to our desk."*
**Teodor Covalciuc:**
> "Respected members of the jury, over 70 million deaf individuals worldwide face an invisible barrier every time they enter a hospital triage room, municipal office, or transit counter. In Moldova and across Europe, certified sign language interpreters cost 25 euros an hour and require booking 48 hours in advance. 
> 
> My name is Teodor Covalciuc, Research and Economics Lead, and together with Dragos Gamanjii, Tech and AI Lead from Theoretical Lyceum 'Orizont' in Chișinău, we built **SignBridge Pro**: an autonomous, 100% on-device bidirectional kiosk translating sign to speech and speech back to an animated 3D signing avatar in real time."

### [0:45 - 1:45] Scientific Hypothesis & Technical Architecture (Dragos Gamanjii)
**Dragos Gamanjii:**
> "Existing commercial solutions make two critical mistakes: they rely on 1,200-euro sensor gloves that break easily, or they stream video to cloud GPUs, violating patient data privacy laws like GDPR Article 9.
> 
> We formulated a clear scientific hypothesis: extracting 21-point 3D skeletal coordinates via MediaPipe and processing them through geometric dot-product vectorization would reduce CPU load by over 70% and lower inference latency under 35 milliseconds compared to full-frame CNNs.
> 
> We benchmarked this across 120 controlled trials on budget office PCs. Our results were decisive: SignBridge achieved a mean latency of **18.4 milliseconds**—an 87% improvement—while dropping CPU utilization from 84% down to **14.5%** ($p < 0.0001$). Furthermore, raw video frames exist strictly in volatile RAM for 16 milliseconds and are immediately overwritten: zero bytes leave the local device."

### [1:45 - 2:30] Live Demonstration & Bidirectional Feedback (Both)
**Teodor Covalciuc:**
> "Let's see our bidirectional loop live. As Dragos signs 'Doctor / Medical' to our webcam..."
*(Action: Dragos performs V-gesture near chest. System speaks: 'Where is the medical office?')*
**Teodor Covalciuc:**
> "Now, as the desk clerk, I click 'Start Mic' and reply: *'Welcome, please take a seat.'* 
> 
> Look at the right panel: our NLP tokenizer immediately parses the gloss, and our WebGL 3D avatar executes the sign response using kinematic bone rotations at 60 frames per second. For low-vision or deaf users, our WCAG 2.1 AAA high-contrast mode and green visual bell provide instant visual confirmation."

### [2:30 - 3:00] Economic Benefit & 30-Point ROI (Teodor Covalciuc)
**Teodor Covalciuc:**
> "From an economic perspective, SignBridge costs **0 euros in extra hardware**, running on existing office webcams. Compared to commercial cloud APIs that cost 2,520 euros per desk per year, deploying SignBridge across 25 public counters in Chișinău saves **186,500 euros over 3 years**, delivering a **96% Net ROI in Year 1** and cutting citizen desk intake time from 21 minutes down to under 3 minutes.
> 
> SignBridge Pro bridges silence and sound—ethically, affordably, and instantly. Thank you, and we invite your questions!"

---

# 🇷🇴 VERSIUNEA ÎN LIMBA ROMÂNĂ (Pentru MoldSEF Chișinău)

### [0:00 - 0:45] Introducerea și Problema Reală (Teodor Covalciuc)
*(Acțiune: Liniște completă. Pas în fața camerei. Gestul palmei deschise.)*
**Sistemul Audio (Vocalizează):** *"Bună ziua, bine ați venit la ghișeul nostru."*
**Teodor Covalciuc:**
> "Stimați membri ai juriului, peste 70 de milioane de persoane cu deficiențe de auz din întreaga lume se lovesc zilnic de o barieră de comunicare la ghișeele de triaj medical, în oficii poștale și primării. În Republica Moldova, angajarea unui interpret autorizat de limbaj mimico-gestual costă între 400 și 600 de lei pe oră și necesită programare cu zile în avans.
> 
> Numele meu este Teodor Covalciuc, Responsabil Cercetare și Economie, și împreună cu Dragoș Gamanjii, Responsabil Tehnologie și AI de la Liceul Teoretic 'Orizont' din Chișinău, am dezvoltat **SignBridge Pro**: un chioșc bidirecțional complet autonom, care traduce limbajul semnelor în voce și vocea funcționarului înapoi într-un avatar 3D animat în timp real."

### [0:45 - 1:45] Ipoteza Științifică și Arhitectura Tehnică (Dragos Gamanjii)
**Dragos Gamanjii:**
> "Soluțiile comerciale existente comit două erori fundamentale: folosesc mănuși cu senzori de peste 1.200 de euro care se defectează rapid, sau transmit fluxul video în servere Cloud externe, încălcând confidențialitatea datelor medicale (GDPR Art. 9).
> 
> Am formulat o ipoteză științifică clară: extragerea vectorilor de coordonate 3D pentru 21 de puncte scheletice și clasificarea lor geometrică unghiulară va reduce utilizarea procesorului cu peste 70% și va coborî latența sub 35 de milisecunde comparativ cu rețelele neuronale convoluționale standard (CNN).
> 
> Am validat această ipoteză în 120 de teste riguroase pe calculatoare obișnuite de birou. Rezultatele sunt certe: SignBridge a obținut o latență medie de **18,4 milisecunde** (o reducere de 87%) și a scăzut încărcarea CPU de la 84% la doar **14,5%** ($p < 0,0001$). În plus, toate modulele sunt instalate local în folderul vendor, iar cadrele video sunt procesate strict în memoria volatilă RAM și șterse imediat: zero date părăsesc dispozitivul local."

### [1:45 - 2:30] Demonstrația Practică și Bucla Bidirecțională (Ambii)
**Teodor Covalciuc:**
> "Să urmărim sistemul în acțiune. Colegul meu arată camerei gestul pentru 'Doctor / Urgență'..."
*(Acțiune: Dragoș face gestul V la piept. Sistemul vocalizează: 'Unde se află cabinetul medical?')*
**Teodor Covalciuc:**
> "Acum, în calitate de funcționar, activez microfonul și răspund: *'Bună ziua, vă rog să luați loc.'*
> 
> Priviți ecranul din dreapta: modulul nostru NLP preia mesajul, iar avatarul 3D randează imediat semnele corespunzătoare la 60 de cadre pe secundă. Pentru accesibilitate maximă conform standardului WCAG 2.1 AAA, sistemul include modul cu contrast ridicat (21:1) și confirmare vizuală prin semnal luminos verde."

### [2:30 - 3:00] Beneficiul Economic și Rentabilitatea (Teodor Covalciuc)
**Teodor Covalciuc:**
> "Sub aspect economic, SignBridge are un cost de hardware de **0 euro**, funcționând pe camerele web existente. Comparativ cu serviciile Cloud care costă peste 2.500 de euro per ghișeu anual, implementarea SignBridge la 25 de ghișee publice din Chișinău economisește **186.500 de euro în 3 ani**, generând un **ROI de 96% din primul an** și scurtând timpul de deservire de la 21 de minute la sub 3 minute.
> 
> SignBridge Pro unește liniștea și vocea — etic, economic și instantaneu. Vă mulțumim și așteptăm cu plăcere întrebările dumneavoastră!"

---

## 🛡️ Top 5 MoldSEF Romanian Defense Questions & Answers

### Q1 (RO): *"Cum garantați că nu se stochează datele biometrice ale pacienților?"*
> **Răspuns (Dragoș Gamanjii):** *"Arhitectura noastră folosește conceptul de Privacy-by-Design conform Articolului 25 GDPR. Fluxul camerei web este procesat exclusiv ca un tablou de pixeli în memoria tampon volatilă a plăcii video timp de 16 milisecunde pentru extragerea coordonatelor x, y, z. După calcularea unghiurilor, imaginea este complet suprascrisă. Nu există baze de date locale, fișiere salvate pe disc și niciun apel către servere externe (0,00 KB transfer de rețea)."*

### Q2 (RO): *"Care este noutatea științifică față de un simplu model MediaPipe descărcat de pe internet?"*
> **Răspuns (Dragoș Gamanjii):** *"MediaPipe extrage doar puncte brute dependente de distanța față de cameră. Noutatea noastră constă în algoritmul matematic de normalizare prin vectorul lungimii palmei $L_{palm}$ și calculul unghiurilor articulare prin produs scalar $\arccos(\mathbf{v}_1 \cdot \mathbf{v}_2)$, făcând recunoașterea invariantă la mărimea mâinii și unghiul camerei. De asemenea, reflectăm axa X pentru mâna stângă, garantând simetria. Bucla bidirecțională este completată de avatarul 3D cu cinematică directă SLERP."*

### Q3 (RO): *"Cum ați calculat beneficiul economic de 30 de puncte?"*
> **Răspuns (Teodor Covalciuc):** *"Am comparat trei costuri reale din piață: mănușile cu senzori (1.200 euro/bucată), abonamentele Cloud API (0,024 euro/minut, adică 2.520 euro/an/ghișeu) și serviciile unui interpret mimico-gestual (400-600 lei/oră). Folosind calculatoarele de birou deja existente, costul per ghișeu este 0 euro, obținând economii anuale de peste 60.000 de euro la o rețea de 25 de ghișee în Chișinău."*
