# BELL-PHYS under #1060: checkpoint CK-5 (milestone 4: the full quantum correlation set)

## Standing

- **What this is.** CK-5 of PLAN §9 (PLAN at `55e3593f982d32201ea69435db61ceeb677b31db`): the M4 cells S_Γ (soundness, Q ⊆ P_Γ) and X_Γ (exclusion, P_Γ ⊆ Q) in Γ1–Γ4 and Γ∞, from the dossiers frozen at CK-3 (`a4b22754`), with cl Q and Q^c kept separate (CK-3 §2). It covers the candidates PLAN §4.2 names: IC, IC-ENT and REP-ML (M3 label 2 at CK-4, `c54a3683`) and COMP-DYN, ACC-RI and ACC-CAP whatever their M3 label. It assigns the M4 labels and records the three levels of §1.8 separately. It touches no CK-3 entry.
- **Authorization.** #1060 c.7289372840 (owner `amaybaum`, 2026-11-30T19:25:38Z). Lane 5.
- **Computation.** None new. Every cell rests on a CK-2 or CK-3 exact check, a published result read first-hand, or a short paper argument written out here. No semidefinite-programming numerics (OQ-6).
- **Evidence level.** Model-written. Nothing here is established on `main`.

## 1. Conventions for the cells

- **P_Γ for a theory-level candidate** (IC-ENT, COMP-DYN, ACC-CAP) is the set of behaviours in Γ realizable in some theory with the property, under the map fixed at CK-3. P_Γ1 is the set of correlator quadruples of P_Γ2.
- **Closure.** cl Q = Q in Γ1, Γ2 and Γ4 in the tensor framework (Masanes, quant-ph/0512100: extreme points attained with qubits; CK-3 §2, paper inference). In Γ3 the two can differ in some scenario (Slofstra), so cl Q cells there are decided separately.
- **Q^c.** The commuting-operator set is kept separate everywhere (CK-3 §2). A soundness cell for Q^c needs a source or argument covering commuting-operator models; where none is located the cell is U.
- **Embedding (CK-3 §2).** A Γ2 witness carries to Γ3 and Γ4. A Γ2 exclusion carries to Γ3 and Γ4 when P is closed under the restriction ρ.
- **K-AQ** is applied to every X cell in a full-probability scenario: an X cell that holds must exclude a separating point of Q̃ \ Q, and an X cell for ML, NTCC, NANLC or LO that holds voids the outcome.

## 2. The M4 cells

### IC

| Γ | Q | S_Γ | X_Γ | Label |
|---|---|---|---|---|
| Γ1 | cl Q (= Q) | holds, E-PUB: quantum theory satisfies IC (Pawłowski et al.) | not decided: IC gives Uffink's inequality on correlators (source SI; Navascués et al. 2015, eq. (48)), which is weaker than Masanes's boundary; whether IC implies more on correlators is not settled by any source within the bound (Allcock et al. recover only "part of the boundary") | **SOUND-ONLY** |
| Γ1 | Q^c | U: the source's proof is for tensor-product quantum systems; no source covers commuting-operator models | not decided | **OPEN** |
| Γ2 | cl Q | holds, E-PUB (as Γ1) | not decided: whether Q̃ satisfies IC is open, with numerical evidence that it does (Navascués et al. 2015) | **SOUND-ONLY** |
| Γ2 | Q^c | U | not decided | **OPEN** |
| Γ3 | cl Q | holds: quantum theory satisfies IC in every bipartite scenario (source, E-PUB); the IC-satisfying set is closed, since a violation is witnessed by a finite protocol whose information sum is continuous in the box (paper argument, this record), so cl Q ⊆ P_Γ3 | not decided | **SOUND-ONLY** |
| Γ3 | Q^c | U | not decided | **OPEN** |
| Γ4 | — | the CK-3 formalization of IC is bipartite; no tripartite P_Γ4 was fixed | — | **OPEN** (not formalized for three parties) |
| Γ∞ | — | as Γ4 | K-MULTI: no bipartite principle singles out Q for every number of parties | **OPEN**; EQ-Γ∞ excluded by K-MULTI |

### IC-ENT

| Γ | Q | S_Γ | X_Γ | Label |
|---|---|---|---|---|
| Γ1 | cl Q | holds, E-PUB: quantum theory carries a mutual information with properties (1)–(3) | not decided (whether a theory with such a quantity realizes non-quantum correlators is not settled within the bound) | **SOUND-ONLY** |
| Γ2 | cl Q | holds, E-PUB | not decided: a "natural physical model" for Q̃ with such a quantity is named as open by Navascués et al. 2015 ("finding a 'natural' physical model whose non-locality is captured by Q̃ becomes imperative") | **SOUND-ONLY** |
| Γ3 | cl Q | holds for Q (E-PUB); for limit points of Q not realized by any finite quantum model, not decided | not decided | **OPEN** for cl Q (SOUND-ONLY for Q, recorded) |
| Γ4 | cl Q (= Q) | holds, E-PUB: the property is theory-level and holds in multipartite quantum theory | not decided | **SOUND-ONLY** |
| Γ1–Γ4 | Q^c | U | not decided | **OPEN** |
| Γ∞ | cl Q | holds for Q; limits not decided | not decided | **OPEN** |

### REP-ML

P_Γ is Q^1 (Navascués–Wunderlich, Appendix A). The bipartite characterization is stated for general bipartite scenarios; the multipartite case is described in the source as "complicated", and no multipartite formalization was fixed at CK-3.

| Γ | Q | S_Γ | X_Γ | Label |
|---|---|---|---|---|
| Γ1 | cl Q | holds, E-PUB: Q ⊂ Q^1 | **holds**, E-PUB: "any set of correlators … arising from a macroscopically local theory admits a quantum representation" | **EQ-CORR** (Γ1 only) |
| Γ1 | Q^c | holds: the NPA conditions are necessary for commuting-operator models, so Q^c ⊆ Q^1 (NPA 2008, read as the standard necessity statement; its text is checked at need) | holds: ML correlators are realized by tensor-product quantum models, so they lie in cl Q ⊆ Q^c | **EQ-CORR** (Γ1 only) |
| Γ2 | cl Q | holds, E-PUB | **fails**, by witness: Q̃ ⊆ Q^1 and Q̃ ⊋ Q in this scenario (Navascués et al. 2015, §3, the analytic separating distribution of its eq. (11) against the inequality of its eq. (7)) | **SOUND-SURPLUS** |
| Γ2 | Q^c | holds (as Γ1) | not decided: the source proves the separating point lies outside the tensor-product set (its bound B(p) > −1 "for all p ∈ Q" uses two-qubit models); its exclusion from Q^c is not established within the bound, since Q^c = cl Q in Γ2 was not confirmed (CK-3 §2) | **SOUND-ONLY** |
| Γ3 | cl Q | holds, E-PUB | fails: the Γ2 witness embeds as a point of Q̃ \ Q (CK-3 §2) inside Q^1 | **SOUND-SURPLUS** |
| Γ3 | Q^c | holds (as Γ1) | not decided (as Γ2) | **SOUND-ONLY** |
| Γ4 | — | not formalized for three parties at CK-3 | — | **OPEN** |
| Γ∞ | — | — | K-MULTI | **OPEN**; EQ-Γ∞ excluded |

The surplus P_Γ2 \ cl Q = Q^1 \ cl Q is non-empty and contains Q̃ \ Q (tensor-product sense). It is recorded as a candidate prediction of REP-ML for experiments not yet performed (BELL-QSET as restated, item 2). It is not an OI prediction: no Q4 cell places REP-ML in a named OI_C.

### COMP-DYN

| Γ | Q | S_Γ | X_Γ | Label |
|---|---|---|---|---|
| Γ1, Γ2, Γ4 | cl Q (= Q) | holds, E-PUB: quantum theory has entangling reversible dynamics, so every finite quantum behaviour is realized in a theory with COMP-DYN | U: no map; whether a theory with COMP-DYN and superquantum correlations exists is not settled (Gross et al. treat boxworld only) | **SOUND-ONLY** |
| Γ3 | cl Q | holds for Q; limits not decided | U | **OPEN** for cl Q |
| all | Q^c | U | U | **OPEN** |

### ACC-RI

**FLAGGED-IMPORT** in every scenario (CK-3: Λ ⪰ 0 postulated). Printed modulo imported quantum structure: the source states that RI "reproduce[s] the complete quantum mechanical characterization of the bipartite correlations in two-outcome scenarios" (its Γ1 correlator boundary in Landau's form), and that a full characterization "would generally require analyzing the uncertainty relation … in an elaborate multipartite setting". These cells enter no selecting label.

### ACC-CAP

| Γ | Q | S_Γ | X_Γ | Label |
|---|---|---|---|---|
| Γ1, Γ2, Γ4 | cl Q (= Q) | holds, E-PUB: d_i = d_m in quantum theory (Brunner et al., §3) | U: no general map from d_i = d_m to correlation sets | **SOUND-ONLY** |
| Γ3 | cl Q | holds for Q; limits not decided | U | **OPEN** for cl Q |
| all | Q^c | U | U | **OPEN** |

## 3. K-AQ applied

- No X cell in a full-probability scenario holds for any candidate. The control's void condition (an X cell holding for ML, NTCC, NANLC or LO) does not fire.
- REP-ML's X_Γ2 and X_Γ3 fail for cl Q through K-AQ's own witness, as the control predicts. For Q^c they stay undecided.
- IC's and IC-ENT's X_Γ2 stay undecided. Excluding the Q̃ \ Q separating point is exactly what is open for them.

## 4. The three levels (PLAN §1.8), reported separately

**C-EXCL by scenario.**
- IC, IC-ENT and REP-ML exclude the PR box in Γ2 (CK-4).
- The exclusion carries to Γ3 for IC and REP-ML: both P are closed under restriction, since restriction is a local processing inside R_IC and Q^1 is closed under wirings (source).
- It carries to Γ4 for IC-ENT: a theory realizing the embedded PR box would realize the PR box itself.
- COMP-DYN and ACC-CAP have no established C-EXCL (CK-4: T0 open).

**Level 1: sound partial explanation** (C-EXCL with S_Γ in the same full-probability scenario):

| Candidate | Scenarios (Q choice) | Literature-known | Eligible |
|---|---|---|---|
| IC | Γ2 (cl Q), Γ3 (cl Q) | yes (Pawłowski et al.; SEL-DISC-1 for the PR case) | yes |
| IC-ENT | Γ2 (cl Q), Γ4 (cl Q) | yes | yes |
| REP-ML | Γ2 (cl Q and Q^c), Γ3 (cl Q and Q^c) | yes (Navascués–Wunderlich; Navascués et al. 2015) | yes |

None of these is level 1 for Q^c except REP-ML: IC's and IC-ENT's soundness for commuting-operator models is not located. Each level 1 entry is a statement about a principle, not about OI.

**Rung II, recorded separately.** IC, IC-ENT and REP-ML now have T2 and S_Γ2, so their rung II result is level 1 in Γ2, no longer only "Tsirelson bound preserved". REP-ML's Γ1 equality is printed under rung II as "quantum correlators preserved" (EQ-CORR), not as level 1 or level 3.

**Level 2: empirically compatible candidate, not quantum reconstruction.** None. No exclusion result in form (ii) exists: no candidate is unsound with TL and NOT-REJECTED.

**Level 3: complete selection at the correlation level.** None. No EQ-Γ holds in any full-probability scenario or in Γ∞.

## 5. Q4, H-K2 and AW-BP-1

Unchanged from CK-4.
- NOT-SUPPLIED{OI_resp} holds for IC, IC-ENT, REP-ML and ACC-RI.
- Every OI_C placement is OPEN and carries H-K2.
- For IC and IC-ENT, AW-BP-1 applies: no OI sector on `main` states what counts as communication, so the placement is OPEN.
- None of the level 1 results is placed in OI.

## 6. §A.31 pressure tests on the favourable cells

The favourable cells are every S_Γ that holds, REP-ML's X_Γ1, and the level 1 entries.

- **PT-1 (imports).**
  - IC's S cells use quantum theory only as the benchmark being tested (§3.2(b)).
  - REP-ML's X_Γ1 is the source's theorem on correlators. Its statement takes no positive-semidefinite object by definition (CK-3 AW-BP-2). No new flag.
- **PT-2 (directions).** Each EQ-CORR display cites S (Q ⊂ Q^1) and X (ML correlators quantum) separately. No inclusion is printed as an equality.
- **PT-3 (beyond CHSH).** EQ-CORR in Γ1 is not restated for Γ2. REP-ML fails X in Γ2.
- **PT-4.** K-AQ was applied (§3).
- **PT-6 (standing).** The Γ2 separating point is used through the source's analytic statement. Its numerical entries were not re-read, because the cell needs only the source's statement that the point lies in Q̃ \ Q. If a later stage needs the numbers, they are read from the typeset article.
- **PT-7 (resource models).** IC's closedness argument for Γ3 uses finite protocols only, inside R_IC.
- **Skeptical reading, recorded.**
  - Every level 1 entry is already in the literature. Under the productivity test they are CONFIRMING, with the flag "literature-known", unless M5 adds a Q4 or reduction fact.
  - REP-ML's level 1 coexists with a non-empty surplus beyond Q. It preserves Q and excludes some superquantum behaviours, and that is all level 1 asserts.
  - IC's level 1 does not show that IC selects Q. X_Γ2 is open exactly at the almost-quantum set.

## 7. Next

CK-6 (milestone 5) is the reduction by PLAN §4.3: DERIVABLE, ELIMINABLE, WEAKENABLE, NECESSARY-RELATIVE or OPEN, conjunct by conjunct. It applies to every candidate with TB-SELECTS, EQ-Γ, EQ-CORR, SOUND-SURPLUS or PR-EXCLUDED-ONLY: IC, IC-ENT and REP-ML. DERIVABLE is read for a named OI class, with H-K2 and AW-BP-1 carried.
