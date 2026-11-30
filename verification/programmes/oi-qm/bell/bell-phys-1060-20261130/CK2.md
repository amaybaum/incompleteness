# BELL-PHYS under #1060: checkpoint CK-2 (controls and empirical data)

## Standing

- **What this is.** CK-2 of PLAN §9 (PLAN at `55e3593f982d32201ea69435db61ceeb677b31db`, recorded at CK-1): the known-answer controls of PLAN §5, run before any candidate cell, and the §4.7 data table, recorded before any S_P is computed. It assigns no candidate label.
- **Authorization.** #1060 c.7289372840 (owner `amaybaum`, 2026-11-30T19:25:38Z), as quoted in CK-1. Lane 5.
- **Evidence level.** Model-written execution. The exact controls are computed by `ck2_controls.py` in this directory, standard library only, exact rationals and exact arithmetic in Q(√2). Literature known answers are read first-hand at the level stated. Nothing here is established on `main` (§A.46 item 1).
- **Outcome of the stage.** Every control passes. Rule 1 of §4.4 (VOID) does not fire at CK-2. K-EMP passes, so the empirical rule discriminates (§4.7).

## 1. The §4.7 data table

Selection rule (PLAN §4.7, fixed): loophole-free CHSH tests reporting S_obs with a standard error σ, within the literature bound, smallest σ first, up to three.

**Decisive tests.**

| Order | Record | S_obs ± σ | Read | Loophole status, as stated by the source | 5σ cut S_obs − 5σ |
|---|---|---|---|---|---|
| 1 | S. Storz et al., "Loophole-free Bell inequality violation with superconducting circuits", Nature 617, 265 (2023), doi:10.1038/s41586-023-05885-0 | 2.0747 ± 0.0033 | the journal's abstract and article page ("we find an average S value of 2.0747 ± 0.0033"; "a Clauser–Horne–Shimony–Holt-type Bell inequality"; the memory loophole "is closed by statistically analysing the input and output data without assuming that individual trials … are independent and identically distributed") | loophole-free, as titled; space-like separation over 30 m | 10291/5000 = 2.0582 |
| 2 | W. Rosenfeld et al., PRL 119, 010402 (2017), arXiv:1611.04604 | 2.221 ± 0.033 | arXiv text ("By combining the events for the two atomic states we obtain S = 2.221 ± 0.033") | detection and locality loopholes closed (title and abstract) | 257/125 = 2.056 |
| 3 | B. Hensen et al., Nature 526, 682 (2015), arXiv:1508.05949 | 2.42 ± 0.20 | arXiv text ("we find S = 2.42 in violation of the CHSH-Bell inequality"; the "conventional" analysis "yields a standard deviation of 0.20 on S") | loophole-free (title) | 71/50 = 1.42 |

**Considered, not decisive under the rule.**

| Record | Read | Reason |
|---|---|---|
| M. Giustina et al., PRL 115, 250401 (2015), arXiv:1511.03190 | arXiv text | a CH–Eberhard inequality ("We employed a CH-Eberhard (CH-E) type inequality") with a p-value; no CHSH value with σ |
| L. K. Shalm et al., "A strong loophole-free test of local realism", PRL 115, 250402 (2015), arXiv:1511.03189 | arXiv abstract | reports p-values ("p-values as small as 5.9 × 10^-9"); no CHSH value with σ in the abstract. Not used as decisive; the text is not needed unless a later cell asks for it |

**Supplementary record** (never decides a label; used by §1.8 (ii)).

| Record | S ± σ | Read | Loophole status |
|---|---|---|---|
| H. S. Poh et al., PRL 115, 180408 (2015), arXiv:1506.01865 | 2.82759 ± 0.00051 | arXiv text | not loophole-free: the text analyses detector bias "under the fair sampling assumption", so the detection loophole is open |

The record list, and every value above, is fixed from here on. A cell at CK-4 or CK-5 reads S_P against this table only.

## 2. Controls (PLAN §5)

Command, from this directory: `python3 -I -B ck2_controls.py`. Expected output: `ck2_controls.out`, 15 lines, ending `ck2_controls: ALL PASS`, exit 0. The output is byte-identical under `python3 -I -B -O`. Python 3.13.

| Id | Known answer (PLAN §5) | How checked | Layer | Result |
|---|---|---|---|---|
| K-L | (a) the local tables have CHSH in {−2, 2}; (b) every candidate holds on L | (a) exhaustive enumeration of the 16 tables; (b) see DV-1 | exhaustive finite computation | (a) PASS; (b) deferred to CK-3 (DV-1) |
| K-PR | IC excludes PR: IC sum 2 > m = 1 | exhaustive enumeration of van Dam's protocol, both K, all inputs and box outcomes | exhaustive finite computation | PASS |
| K-PR-NTCC | PR boxes make communication complexity trivial | the 3-bit inner product with PR boxes and one bit on all 64 inputs; countercontrol: no deterministic one-way one-bit protocol computes the 2-bit inner product (4096 protocols) | exhaustive finite computation | PASS |
| K-PR-NANLC | PR boxes give perfect nonlocal computation; classical does no better than the linear approximation | nonlocal AND with uniform inputs: deterministic classical optimum 3/4 over all 256 strategy pairs; two PR boxes give success 1. Quantum = classical is the source's theorem (E-PUB, Linden et al. 2007, abstract and text) | exhaustive finite computation; E-PUB | PASS |
| K-PR-ML | PR ∉ Q^1 | PR correlators give CHSH 4 > 2√2 (16 > 8) and violate Masanes's inequality; ML correlators in Γ1 are quantum (Navascués et al. 2015, text, citing Navascués–Wunderlich) | exact algebra; E-PUB | PASS |
| K-TSI | the Tsirelson box is quantum (CHSH = 2√2) and satisfies IC | qubit correlators computed exactly in Q(√2): (1, 1, 1, −1)/√2, CHSH = 2√2, Masanes's inequality at equality. "Quantum theory satisfies IC" is the source's theorem (Pawłowski et al., text) | exact algebra; E-PUB | PASS |
| K-ISO | IC violated iff E > 1/√2 | ⇒: I = 2^n(1 − h((1+E^n)/2)) ≥ (2E²)^n/(2 ln 2), with ln 2 < 7/10 certified by a rational partial sum of exp(7/10) > 2; the first n with (2E²)^n > 7/5 is found for E = 3/4, 4/5, 1. ⇐: for E = 0, 1/2, 7/10, λ = √2 E ∈ [0, 1] and the Tsirelson–white-noise mixture reproduces P(a ⊕ b = xy) = (1 + E)/2 exactly; quantum boxes satisfy IC (E-PUB) | exact algebra on instances; series lower bound 1 − h((1+t)/2) ≥ t²/(2 ln 2) from the power series; E-PUB | PASS |
| K-TLM | Masanes's inequality characterizes quantum Γ1 correlators | arcsine form confirmed in the text (quant-ph/0309137, the four inequalities "−π ≤ ±asin x1 ± … ≤ π"); exact check: all 16 local tables and the Tsirelson correlators satisfy it, PR violates it | E-PUB; exact algebra | PASS |
| K-AQ | Q̃ satisfies NTCC, NANLC, ML and LO; Q ⊊ Q̃ in Γ2; same Γ1 correlators | read in Navascués et al. 2015 text: the analytic proof that Q̃ ≠ Q "in a nonlocality scenario with two inputs … two outputs … and two parties", via the Bell inequality of its eq. (7) and the distribution of its eq. (11); the proofs that Q̃ satisfies the four principles; the ML correlator statement | E-PUB | PASS (known answer located). The numerical entries of eqs. (7) and (11) did not survive text extraction; a CK-5 cell that needs the separating point reads them from the typeset article |
| K-MULTI | no bipartite principle singles out Q for every number of parties | Gallego et al. 2011, abstract | E-PUB | PASS (known answer located) |
| K-OBS | OI_screen has CHSH ≤ 2 under (ii)–(iv), attained | the 16-table enumeration above (Main:372's pointwise step); `card_bell_check.py` at the plan base `c862eb5a`, predicates K1 ("every pair of local deterministic response tables has \|CHSH\| <= 2") and K2 ("a shared-deal local game attains CHSH = 2"); its first 24 output lines replay its stored `card_bell_check.out` exactly. See DV-2 | exhaustive finite computation | PASS |
| K-OIPR | OI_resp contains the PR box | the exact finite bijective instance of EVIDENCE §2: φ and the four setting interventions are bijections of the 16 states; every (x, y) gives the PR box with uniform marginals; φ reads both setting registers, so the instance is outside OI_screen | exhaustive finite computation | PASS. The realization gap is closed at the exact-computation layer for this instance. It concerns the constructed class OI_resp, not a native experiment, and nothing about the SM/GR graphs (H-Bell) |
| K-IMP | D-IMP-B fires on P-TUNE (a), P-LQM (b), P-LATE (c); silent on no-signalling, local orthogonality and the K-TSI benchmark | a mechanical screen implementing §3.2's T and K lists, role by role, with clause (b) scoped to derivations (a benchmark role does not fire) | exact (string screen) | PASS |
| K-EMP | S_P = 2 is REJECTED-EMPIRICAL on the recorded table | cuts above: Storz 2.0582 and Rosenfeld 2.056 exceed 2; also S_P = 2√2 is NOT-REJECTED (8 ≥ S_obs² for each decisive test); Hensen alone would not discriminate (1.42 < 2) | exact rational arithmetic | PASS: the rule discriminates; §4.7's discrimination clause does not fire |

**Failure handling.** No control failed, so §5's failure effects do not apply.

## 3. Deviations disclosed

- **DV-1 (K-L part (b)).** PLAN §5 asks that every candidate, as formalized, hold on L; formalizations are fixed at CK-3, after this checkpoint. Part (a) is run here. Part (b) is run at CK-3, for each candidate immediately after its formalization and resource model are written and before CK-3 is committed; a failure there is handled as §5 states (repair before the dossier is frozen, or drop, the failure kept). No CK-4 or CK-5 cell is evaluated before part (b) is recorded.
- **DV-2 (K-OBS source).** PLAN §5 names Main check 11(a) of `equivalence_recovery_probes.py`. That probe file was not re-run as a whole; its check 11(a) is an enumeration of the same 16 tables, recomputed independently here, and the SC-39 predicates K1 and K2 were re-run at the plan base. Side finding, outside this unit's scope: at `c862eb5a` the same check's PIN predicate ("the ch01/FULL and ch03/FULL card sentences and the ch03 gloss are present exactly") fails, while its stored output records PASS; the book text has moved since the audit. No BELL-PHYS control uses PIN. It is reported to the owner, not repaired here.
- **DV-3 (Storz et al. source).** EVIDENCE defines "abstract" as the arXiv abstract. No arXiv record for Storz et al. was found by title or author search; its abstract and article text were read on the journal's page instead, and its bibliographic data from the page's citation metadata.

## 4. Conditions carried

- No cell here places a principle in OI. K-OIPR is a known answer about OI_resp; the CK-3 and later cells that use it state whether they use a joint test, and those that place a principle in OI carry H-K2 (PLAN §6; OQ-3).
- The three levels of §1.8 (level 1, sound partial explanation; level 2, empirically compatible candidate, not quantum reconstruction; level 3, complete selection at the correlation level) are not assessed at CK-2.
- No premise is adopted. Passing a control is not evidence for any candidate.

## 5. Next

CK-3: the M1 trace and gap table, the cl Q / Q^c check of §1.2, the embedding check of §1.7 (E1), and the fourteen dossiers with formalizations, resource models and K-L part (b), committed before CK-4.
