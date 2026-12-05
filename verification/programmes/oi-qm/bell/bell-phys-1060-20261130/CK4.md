# BELL-PHYS under #1060: checkpoint CK-4 (milestone 3: the Tsirelson bound with no-signalling)

## Standing

- **What this is.** CK-4 of PLAN §9 (PLAN at `55e3593f982d32201ea69435db61ceeb677b31db`): the M3 cells T0, T1, T2 and TL in Γ2 for every candidate and formalization fixed at CK-3 (`a4b22754`), with layer and witness; the M3 labels by PLAN §4.1; the §4.7 empirical status where it applies; and the §A.31 pressure tests. It touches no CK-3 entry. It assigns no M4 label and no level of §1.8; those need S_Γ and X_Γ (CK-5).
- **Authorization.** #1060 c.7289372840 (owner `amaybaum`, 2026-11-30T19:25:38Z). Lane 5. CK-1 `f96603be`, CK-2 `9473409e`, CK-3 `a4b22754`.
- **Controls before labels.** All CK-2 controls passed; their known answers are used below as stated there.
- **Exact checks.** `ck4_checks.py` (command `python3 -I -B ck4_checks.py`; expected output `ck4_checks.out`, 4 PASS lines and `ck4_checks: ALL PASS`, exit 0; identical under `-O`). Mutation check run by the writer: removing the αβ term from the relabelling map makes T1-IC fail, so the check can fire.
- **Evidence level.** Model-written. E-PUB cells were read first-hand at the passage cited. Nothing here is established on `main`.

## 1. Sources added at this stage (within the CK-3 bound)

| Cell | Passage read |
|---|---|
| REP-ML T1 | Navascués–Wunderlich (arXiv:0907.0372, text): "the maximum value of \|S\| in macroscopically local theories is also 2√2. Moreover, any set of correlators … arising from a macroscopically local theory admits a quantum representation, and therefore has to satisfy the Tsirelson-Landau-Masanes inequalities" |
| COMP-LT T0 | Barrett (arXiv:quant-ph/0508211, text): Assumption 5, "The Global State Assumption. The global state of a multi-partite system can be completely determined by specifying joint probabilities of outcomes for fiducial measurements performed simultaneously on each subsystem", is a framework assumption that, with Assumption 4, implies "a tensor product rule"; GNST (boxworld) is one of the framework's theories, and its states include "arbitrary non-signalling correlations" (abstract), PR boxes included |
| REP-NTCC T1 | Brassard et al. (arXiv:quant-ph/0508042, text): communication complexity becomes trivial if nonlocal boxes can be approximated "with probability greater than (3+√6)/6 ≈ 0.908"; the source's conclusion notes the gap to the quantum value "℘ ≈ 0.854" |
| IC T1 | Pawłowski et al. (text): "any NS-box can be brought to a simple form" by "a suitable local randomization procedure that does not change the value of the parameter S"; violation "as soon as 2E² > 1 and n large enough" |
| NS dimension | Navascués et al. 2015 (text, §3): in Γ2 "any probability distribution … can be written as an 8-dimensional vector" because of normalization and no-signalling |

## 2. Milestone 3 cells and labels (Γ2)

Notation: E = exact computation (CK-2, this record's script); E-PUB = published, read first-hand. "Witness" names the behaviour or argument that decides the cell. Labels are first match under PLAN §4.1.

| Candidate | T0 (PR excluded) | T1 (\|CHSH\| ≤ 2√2 on P_Γ2) | T2 (Tsirelson box in P_Γ2) | TL (some CHSH > 2 in P_Γ2) | M3 label |
|---|---|---|---|---|---|
| IC | holds, E (K-PR) | holds, E-PUB with E: every NS box is mapped, by shared randomness and local relabellings (inside R_IC), to the isotropic box with E = S/4 and the same S (T1-IC, T1-IC-SPAN, exact for every NS box in Γ2); an isotropic box with E > 1/√2 violates IC (K-ISO, exact on instances; E-PUB in general); P_Γ2 is closed under R_IC, so any box with \|S\| > 2√2 fails IC. The eight CHSH forms are related by local relabellings | holds, E-PUB: the Tsirelson box is quantum (K-TSI, E) and quantum theory satisfies IC (source) | holds (via T2) | **TB-SELECTS** (E-PUB); eligible; literature-known |
| IC-ENT | holds, E-PUB: IC-ENT implies IC (source), then as IC | holds, as IC, through the source's map | holds, E-PUB: quantum mutual information satisfies (1)–(3) (source) | holds | **TB-SELECTS** (E-PUB); eligible; literature-known |
| COMP-LT | **fails**, E-PUB: boxworld satisfies the global state assumption (Barrett's framework) and contains the PR box | — | holds (quantum theory is locally tomographic) | holds | **NO-BOUND** |
| COMP-DYN | U: no map from COMP-DYN to correlation sets; Gross et al. bear on boxworld only, not on every theory containing a PR box | U | holds, E-PUB: quantum theory has entangling reversible dynamics | holds | **OPEN**: the missing step is a theorem that COMP-DYN excludes the PR box (or any NS box beyond 2√2) in every theory, not only in boxworld |
| REP-WIR | **fails**, by definition: the closure of {p} under R_WIR is closed, so every p satisfies P; P_Γ2 = NS_Γ2 ∋ PR | — | holds | holds | **NO-BOUND** |
| REP-ML | holds, E (K-PR-ML) | holds, E-PUB (Navascués–Wunderlich: maximum \|S\| in ML is 2√2; ML correlators are quantum) | holds, E-PUB: Q ⊂ Q^1 | holds | **TB-SELECTS** (E-PUB); eligible; literature-known |
| REP-LO | **fails**, E-PUB with E: for two parties LO = NS (Fritz et al.) and the PR box is no-signalling (CK-2, PR-DEF) | — | holds | holds | **NO-BOUND** (Γ2) |
| REP-NTCC | holds, E (K-PR-NTCC) | not decided: Brassard et al. exclude isotropic boxes with E > √6/3 only; the interval 1/√2 < E ≤ √6/3 is undecided by the source (exact comparison: E² = 2/3 > 1/2), and no box with CHSH > 2√2 satisfying NTCC is located | holds, E-PUB: Q̃ satisfies NTCC and contains the Tsirelson box | holds | **OPEN**: T1 undecided, and no witness for PR-EXCLUDED-ONLY |
| OBS-LOC (control) | holds | holds, E (16 vertices, \|S\| ≤ 2) | **fails**, E: the Tsirelson box has S² = 8 > 4 | **fails** | **TB-TOO-STRONG**; §4.7: S_P = 2 is **REJECTED-EMPIRICAL** (Storz et al. cut 2.0582 and Rosenfeld et al. cut 2.056 both exceed 2). Control only; consistent with K-OBS and K-EMP |
| OBS-BHK-Q | holds per source | holds per source | holds per source | holds | **FLAGGED-IMPORT**: the source's T1 premise writes probabilities on a Hilbert space and requires "(AB)_xy = A_x ⊗ B_y". Printed modulo imported quantum structure |
| OBS-BHK-S | U: not located from postulates 1–3 alone | U | holds, E-PUB on the benchmark side: the source realizes the Tsirelson value with a causally local process (the correspondence is used here only to establish the benchmark, which §3.2(b) permits) | holds | **OPEN**: the missing step is any bound from postulates 1–3 without the stochastic-quantum correspondence |
| ACC-UNC-G | **fails**: the relation holds for every theory (source, "holds for all physical theories") and imposes no constraint without a value of ζ, so P_Γ2 = NS_Γ2 ∋ PR | — | holds | holds | **NO-BOUND** |
| ACC-UNC-Q | holds per source | holds per source (Tsirelson-type bound with the qubit ζ) | holds per source | holds | **FLAGGED-IMPORT** (qubit uncertainty value in the bounding premise) |
| ACC-RI | holds per source ("Popescu–Rohrlich boxes violate relativistic independence") | holds per source (Landau form of the Γ1 boundary) | holds per source | holds | **FLAGGED-IMPORT** (Λ ⪰ 0 postulated) |
| ACC-NANLC | holds, E (K-PR-NANLC) | not decided: no source within the bound settles T1 | holds, E-PUB: Q̃ satisfies NANLC | holds | **OPEN**; ineligible (CK-3: Q3 ABSENT-AT-BOUND) |
| ACC-CAP | U: Brunner et al. show the mismatch for boxworld only; a theory with a PR box and no mismatch is not ruled out by the source | U | holds, E-PUB: d_i = d_m in quantum theory | holds | **OPEN**: the missing step is a theorem that d_i = d_m excludes the PR box in every theory |

## 3. §4.7 empirical status

Only TB-TOO-STRONG, EXCL-ONLY and INCOMPARABLE cells take a §4.7 status. At M3 the only such cell is the OBS-LOC control: REJECTED-EMPIRICAL on the CK-2 table, as K-EMP requires. No candidate cell is empirically rejected at this stage.

## 4. Rung lines at CK-4 (PLAN §4.4; provisional until CK-5)

- **Rung I.**
  - OI_resp realizes CHSH > 2 (exact, CK-3 §1.2); OI_screen does not; a native SM/GR graph is not located.
  - TL holds for every candidate except the OBS-LOC control.
- **Rung II.**
  - TB-SELECTS: IC, IC-ENT, REP-ML (all E-PUB, eligible, literature-known).
  - NO-BOUND: COMP-LT, REP-WIR, REP-LO (Γ2), ACC-UNC-G.
  - OPEN: COMP-DYN, REP-NTCC, OBS-BHK-S, ACC-CAP, ACC-NANLC (ineligible).
  - FLAGGED-IMPORT: OBS-BHK-Q, ACC-UNC-Q, ACC-RI.
  - TB-TOO-STRONG: OBS-LOC (control, REJECTED-EMPIRICAL).
- **§1.8 conditions at rung II.** For IC, IC-ENT and REP-ML, C-EXCL holds (T0) and the rung II form of C-PRES holds (T2), so each is an exclusion that qualifies under §1.8 (i) at rung II. By the frozen level table (PLAN §1.8), a rung II result with T2 but without S_Γ2 is printed as rung II progress, "Tsirelson bound preserved", not as level 1. Level 1 needs S_Γ2, which is decided at CK-5. REP-NTCC has T0 and T2 but its M3 label is OPEN, so under the frozen first-match rules it is not counted as an exclusion result at this stage. No cell is at level 2 or level 3.
- **Overall line.** Not printed until CK-7.

## 5. Q4 at CK-4, with H-K2 and AW-BP-1

- NOT-SUPPLIED{OI_resp} holds for IC, IC-ENT, REP-ML, REP-NTCC, ACC-NANLC and ACC-RI, at the exact-computation layer (K-OIPR with each candidate's exact or E-PUB PR exclusion).
- **AW-BP-1 applied.** For IC, IC-ENT, REP-NTCC and ACC-NANLC, a placement in an OI sector must say what counts as communication in that sector, and that the sector's hidden coupling carries no information outside the explicit budget. No record on `main` specifies an OI sector that states this. SEL-DISC-1 records that the one-bit budget "does not bound ontic information transfer through the globally coupled PR update". These placements are therefore recorded as **OPEN{OI_C}**, each with H-K2.
- REP-ML, COMP-DYN, ACC-CAP, OBS-BHK-S: OPEN{OI_C}, each with H-K2.
- No Q4 cell other than OBS-LOC's NATIVE-P{OI_screen; (xiv)} (CK-3; no joint test used) places a principle in OI. So no selecting headline about OI is reachable from M3.

## 6. §A.31 pressure tests on the favourable cells

The favourable cells are T1 and T2 for IC, IC-ENT and REP-ML, and T2 for COMP-DYN, REP-NTCC, OBS-BHK-S, ACC-NANLC and ACC-CAP.

- **PT-1 (imports).** D-IMP was rerun on each chain. IC: the T1 chain uses Shannon mutual information, shared randomness, local relabelling and copies, and no K item; the T2 chain uses von Neumann entropy only to show that quantum theory satisfies IC, which is benchmark use. IC-ENT: as IC, through the source's map. REP-ML: the T1 chain is the source's ML theorem; the statement is a local model for coarse-grained statistics, and Q^1 enters as a consequence. OBS-BHK-S T2: the stochastic-quantum correspondence is used only to exhibit the benchmark. No new flag.
- **PT-2 (directions).** T1 and T2 have separate witnesses in every TB-SELECTS row. No closure or slice result is used as a converse.
- **PT-3 (beyond CHSH).** No T1 cell is reported as S or X. REP-ML's T1 rests on the Γ1 correlators, and is recorded only as a rung II result.
- **PT-5 (native supply).** No favourable cell places a principle in OI. The three TB-SELECTS principles are NOT-SUPPLIED by OI_resp; their OI_C placements are OPEN (AW-BP-1 for IC and IC-ENT).
- **PT-6 (standing).** No favourable cell rests on an off-`main` record.
- **PT-7 (resource models).**
  - IC's T1 uses depolarization, which needs shared randomness and local relabellings, and the nested protocol, which needs many copies and wirings. All of these are in R_IC as fixed at CK-3. The exclusion of a box with \|S\| > 2√2 is through a box in the closure of {p}. That is the source's own reading, and the §1.6 definition fixed before this stage.
  - REP-ML's T1 uses the n → ∞ limit of R_ML.
- **Skeptical reading, recorded.**
  - The three TB-SELECTS results are already in the literature (EVIDENCE §4; for IC also SEL-DISC-1 on `main` for the PR case). Under the productivity test they are CONFIRMING unless a later stage adds a Q4 or M5 fact or a new scenario. They are printed with the flag "literature-known".
  - They are results about principles, not about OI.
  - None of them answers rung III. REP-ML in particular contains Q̃ ⊋ Q (K-AQ).

## 7. Next

CK-5: the M4 cells S_Γ and X_Γ in Γ1–Γ4 (and Γ∞ where a general argument exists), with cl Q and Q^c reported separately (CK-3 §2). They cover the candidates with M3 label 2, 3 or 4 (IC, IC-ENT, REP-ML) and COMP-DYN, ACC-RI and ACC-CAP whatever their M3 label (PLAN §4.2), with K-AQ applied to every X cell in a full-probability scenario.
