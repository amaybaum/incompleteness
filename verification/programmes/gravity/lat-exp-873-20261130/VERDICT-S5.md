# LAT-EXP (#873, #1245): stage S5 verdict (r1)

## Header

- **Frozen plan.** `66a281153db9aca626a983a9c5c4bb7b6bda4d20` (PLAN and EVIDENCE rev1.1).
- **Checkpoints.**
  - S2 at `f8284883da29a4b2ba44d5bb1b7c2d18b9b10516` (CK-A, CK-B, CK-C).
  - S3 at `f018885848bf01e9a3b18bdaec72c90937bb21a2` (CK-D; every control green; D-IMP valid).
  - S4 part 1 at `200af6bf21ff5371536e5cdec5116a35d268e4f3` (Q-L6, Q-L3, Q-L4, Q-L5).
  - S4 part 2 at `87014c613de788df8f9cad355d57d2cb33698c49` (criteria, D-rows, consumer inventory).
- **Revision.** r1 answers the independent S6 result review of r0 (`336305f2a7c53402a055b5602d09c544c1e49bd1`; verdict REVISE (light)).
  - The review hand-checked the S3 controls, L6-a, Q-L4 (including the regularity downgrade), L5-a and Q-L3.
  - It confirmed the labels, the aggregation, the handling of the drift on `main`, non-adoption and scope.
  - Following the AOP-INTERFACE-2 and APPROX-2 precedent, CHECKPOINT-S2 through CHECKPOINT-S4b stay exactly as committed. Every correction is made here and listed in §9, each naming the checkpoint text it supersedes.
  - The headline is unchanged.
- **Base.** D is `c862eb5ab9eee181c66e95562766f3c452482cfd`; line numbers are at D. The drift of `main` is treated under CK-F.
- **Rule applied.** PLAN §7: the headline ladder for Q-L1 (first match), with the S4 overall labels as input. The ladder includes the rev1.1 rule that, for headlines (v) and (vi), a label 4 whose braces name only ledger items or named conditions counts as 5.
- **Status.**
  - Paper derivations [EA-here] have had independent result review (S6 and its delta check, with the corrections of §9) and await owner acceptance (S7).
  - Nothing here is established on `main`.
  - No premise is adopted (§A.50 item 6).
- **Named conditions on every verdict.**
  - Decision N (#1245 c.7276768866); E3 is not used.
  - OQ-1 (a) (#873 c.7288015351): gravitational-mechanism routes are outside scope, and every such leg is SCOPE-BLOCKED.
  - Owner, #914 c.7286622061: "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility."
- **Scope.** The verdicts concern the three alternatives LE-C, LE-F and LE-N, the PLAN §4 criteria and the named inputs, at D.

## 1. Answer to the owner's first question

The owner asked (#873 c.7288015351): "First establish whether the competing lattice descriptions represent genuinely different physical realities or merely different mathematical representations."

**LE-C (comoving) and LE-F (fixed spacing) are physically different realities, not representations of one another** (S4 part 1, §1.5; [EA-here]).

**Why they differ.** L6-a's conditions, as corrected (§9 C1), are that the effective propagation of the signal is spatially homogeneous and translation-invariant on the lattice, possibly varying with epoch. Under those conditions, observers at rest in the lattice frame see no redshift unless a lattice-internal length ratio changes.
- Under LE-F the expansion is carried by the motion of matter through the lattice: the number of sites between comoving objects grows, and bound-system sizes in sites stay fixed.
- Under LE-C the number of sites between comoving objects is fixed, so every bound-system size in sites must shrink ∝ 1/a. Equivalently, every m·ε_lat grows ∝ a, a length ratio. This requires the named condition C-DRIFT.

**Why this is not a relabeling.** These ratios are site counts, unchanged by any rescaling of units, constant or epoch-dependent (C-UNIT, C-UNIT-T; S3). The time-dependent dilation x → a(t)x that would map one history to the other is not a symmetry of the lattice or its rule.

**Where the difference shows.** It shows only in four places:
1. **Cutoff-scale effects.** These are of order (Eε_lat/ħc)², a length ratio. Relative to local energies, the dimension-six coefficient is ∝ a² under LE-C and constant under LE-F (D7). LE-F also adds an enhancement of order γ² for matter moving relative to the lattice (D2).
2. **LE-F's patch structure.** Under LE-F there is a preferred centre and a horizon-scale patch boundary. Light-cone points emitted before turnaround lie outside the patch (D3, D5; L5-a).
3. **Gravitational dimensionless ratios.** Under LE-C, Gm²/(ħc) ∝ a² holds if the calibration applies at each epoch. This leg is SCOPE-BLOCKED.
4. **The form of the per-site term (D1).** This is a gravitational quantity whose amplitude is free (C-ZERO), so it is never compared with data.

**No difference between LE-C and LE-F is established as detectable with current data, at the levels read:**
- no Q-L2 row is DISTINCT-RAW;
- D2 and D7 are NOT-DETERMINED;
- D5 is DISTINCT-INFERRED and not compared;
- the gravitational leg is SCOPE-BLOCKED.

**Below the cutoff.** In the continuum effective description, comoving and static coordinates are coordinate choices. The lattice's frame and scale are what make the choice physical.

**LE-N.** Its distinctness from LE-C and LE-F is **undecided**. It needs the emergent-metric functional, whose investigation is SCOPE-BLOCKED.

## 2. Headline for Q-L1

**Inputs** (S4 part 2, §4; unchanged by §9):
- LE-C: **6 UNDECIDED{C-DRIFT; Q-L3}**.
- LE-F: **5 CONFLICTS-POSIT{H-frame; H-Hawking (i)}**, with P-RED UNDECIDED{turnaround: whether the observed sources were emitted before it}.
- LE-N: **6 UNDECIDED{metric functional}**.
- No alternative survives every applied criterion.

**First match.**
- (i) No control or D-IMP countercontrol failed (CK-D). Not VOID.
- (ii) No alternative survives. Not SELECTED-BY-PRINCIPLE.
- (iii) No alternative survives, so neither clause applies. Not CONDITIONAL-SELECTION.
- (iv) Resolving a named open step could change which of (ii), (iii), (v), (vi) or (vii) holds. For example:
  - If C-DRIFT were realized and Q-L3 resolved favourably, LE-C could survive. With LE-F at 5, (iii) could then hold, depending on LE-N.
  - If C-DRIFT were shown unrealizable and LE-N's metric functional excluded it, (v) or (vi) could hold.

  (iv) matches.

**Headline Q-L1: UNDECIDED{C-DRIFT; Q-L3; metric functional; turnaround}.**

- The rev1.1 rule for (v) and (vi) is not reached, so it changes nothing.
- No proposal goes to the owner under §A.50 item 6, since neither (ii) nor (iii) holds.

**Derived within the unit** ([EA-here], pending acceptance), reported apart from the open steps:
- **The descriptions are physically distinct** (§1).
- **Under LE-C, the per-site term's exponent is k = 1 + s,** where c, in sites per update, scales as a^s. This depends on how C-DRIFT splits between lengths and times (§9 C1).
  - With c in sites per update epoch-independent (s = 0; C-DRIFT with a common length and time factor): k = 1 and w = 1/3. That is not λ′g, given C-DRIFT with fixed c.
  - Under other splits, LE-C could give dust (s = −1, update times of local clocks fixed) or λ′g (s = −4).
  - Which split holds is an open sub-question of C-DRIFT, not a finding.
- **Condition U reduces to SL** (site-local stress assignment), which no posit supplies. U = SL + center independence (xi) + isotropy (vi) (S4 part 1, §3.1).
- **Regularity at the horizon does not select λ′g within LE-F's domain.** The §A.31 variant passed, so the candidate is downgraded (S4 part 1, §3.2).
- **LE-F conflicts with H-frame and H-Hawking (i)** (§4).

## 3. What the unit returns to GRAV-PHYS Q-R2(a)

Q-R2(a) asks for the covariant form of the site-count term λN, conditional on the lattice–expansion relation.

| Branch | Form | Conditions | Status |
|---|---|---|---|
| LE-C (GRAV-PHYS (i)) | w = (1 + s)/3, where c in sites per update ∝ a^s. With c epoch-independent (s = 0): w = 1/3, radiation-like, not λ′g. With s = −1: dust. With s = −4: λ′g | C-DRIFT, including its split between lengths and times; lattice energy unit as the update-conjugate generator | Form fixed only once the split is fixed. The branch's own status is UNDECIDED{C-DRIFT; Q-L3} |
| LE-F (GRAV-PHYS (ii)) | Constant density in local units. λ′g on exact de Sitter, and in FRW where q ≠ 0, on the patch r ≪ R. No fixed form at q = 0 | SL (in place of U); the horizon domain | Form decided given SL. The branch conflicts with H-frame and H-Hawking (i) (label 5) |
| LE-N (GRAV-PHYS (iii)) | No form from the site count | — | Unchanged from GRAV-PHYS |

**What this changes for GRAV-PHYS.**
- GRAV-PHYS's open step LAT-EXP is **not closed**. The lattice–expansion relation remains undecided.
- It is **sharpened** in three ways:
  - k under (i) is tied to the open split of C-DRIFT between lengths and times: k = 1 + s, with k = 1 if c in sites per update is fixed.
  - U under (ii) reduces to SL.
  - With c fixed, the only branch that yields λ′g, LE-F, is the one in conflict with the named conditions of the existing ħ calibration. Under other splits of C-DRIFT, LE-C could also yield λ′g (s = −4).
- The amplitude λ remains free by C-ZERO (GRAV-PHYS Q-R2(b)), and no form is compared with data.

## 4. Finding for the owner: the P-HF conflict (not an exclusion)

**The conflict.** Under LE-F the lattice frame is the static frame about one worldline. H-frame (GR:470: "the preferred foliation is the comoving one") and H-Hawking (i) (GR:653: the preferred microscopic frame "becomes the local freely falling horizon frame") are named conditions of the ħ calibration and the 1/4 coefficient (GR:88, GR:318).

**Grounding within LE-F's own domain** (§9 N1, consistent with R-c):
- The lattice frame and the comoving frame differ at O(r/R) at every r > 0, by a relative velocity ≈ Hr. The foliations differ only at O(r²/R²) near the centre.
- So the conflict does not need the horizon. At the horizon it becomes order one, and the static frame is infinitely accelerated there (S3 K-U).

**Prior statement on `main`.** A1-DS:124 already reads: "H-frame's comoving/free-fall reading and a time-independent Planck lattice cannot silently be identified for all future times." PLAN N1 takes this as its starting point.

**What this unit adds.** It converts that tension into a lattice-internal requirement. Within L6-a's conditions, on a fixed site set (no LE-G), H-frame together with a direct identification of volume (LE-C or LE-F) leaves only LE-C, and so requires C-DRIFT. Read the other way: the existing calibration's named conditions, taken with the fixed rule on a fixed site set, presuppose either C-DRIFT or a non-direct identification (LE-N, or variant V-1).

**Status.** This is a statement about the conditions of results on `main`, not an exclusion of LE-F by observation. It contradicts no observation in scope. It is recorded as assumption-watch marker M2 (§6).

## 5. Open steps

The owner has directed (#914 c.7288634897, `amaybaum`, 2026-11-30T18:57:55Z): "Record all five unowned steps. Do not initiate separate investigations for each yet."

| Step | Bears on | Owner |
|---|---|---|
| C-DRIFT: a homogeneous, common-mode epoch drift of all local length scales in sites, ∝ 1/a, with α and μ fixed. Under A5 it can live only in the emergent interacting sector (S4 part 2, §3). **Sub-question: its split between lengths and times.** That is, whether c in sites per update is epoch-independent (s = 0, giving k = 1) or scales as a^s (k = 1 + s; dust at s = −1, λ′g at s = −4). Main:426 leaves open which speed is the physical c, and the photon lives in the state-dependent sector (SM:681) | LE-C (P-POS, P-RED, P-TV); the per-site form under LE-C | Unowned; recorded (#914 c.7288634897) |
| SL: the site-local stress assignment of the per-site term | λ′g under LE-F | Unowned; recorded |
| Q-L3: whether the ε calibration holds at each epoch of an expanding FLRW history (GR:56 leaves the FLRW extension open) | LE-C (P-HF); K-CAL's reading; Gm²/(ħc) | Unowned; recorded. It sits with the GR calibration's open FLRW extension |
| The metric functional: the relation of site count to physical distance through the emergent geometry on G(x) (SM:144, curvature step open) | LE-N; variant V-1; D6 for LE-N and at higher order in Hr/c | Unowned; recorded. Outside this unit's scope (OQ-1 (a)) |
| Turnaround (§9 N5). For any supplied history with Ḣ < 0 and a → 0 in the finite past, the light-cone distance D(t) is unimodal: at any critical point d²D/dt² = ḢD < 0, and D vanishes at both ends. So a turnaround exists kinematically [EA-here]. The open step is only the inferred one: whether the observed sources were emitted before turnaround | LE-F (P-RED, D5); at most label 4 | Unowned; recorded; no source read |
| V-1: comoving labels with the redshift carried by an epoch-dependent effective geometry G(x) | LE-C/LE-N hybrid | Recorded only (OQ-3) |
| V-2: LE-F as a patchwork of expansion-free patches with a matching rule | LE-F beyond its patch | Recorded only (OQ-3) |

These are reported to the owner under §A.47 item 4 as items needed to decide GRAV-PHYS's open step LAT-EXP that no active item serves. The accountable Issue is #873. No investigation is started.

**SCOPE-BLOCKED legs** (reported, not applied):
- PPN α₁/α₂ (P-PF);
- the G-leg of P-TV and D4, Ġ/G and BBN (S2-R2);
- the free-fall leg of the equivalence principle;
- the emergent-metric dynamics behind LE-N, V-1, and LE-F's distance–redshift relation beyond first order in Hr/c.

The owner's record allows these to be "considered separately afterward".

## 6. Findings (§A.31 output)

| # | Finding | §A.31 class | Meets the frozen productivity test? |
|---|---|---|---|
| 1 | L6-a: with spatially homogeneous, translation-invariant effective propagation, redshift between lattice-frame observers requires a change in a lattice-internal length ratio. LE-C and LE-F are therefore physically distinct, and LE-C needs C-DRIFT | NEW | Yes: a demonstrated distinction, beyond restatement |
| 2 | Under LE-C, k = 1 + s, tied to C-DRIFT's open split between lengths and times, where c in sites per update ∝ a^s. k = 1 (w = 1/3) given C-DRIFT with fixed c | ELABORATING (conditional on C-DRIFT) | No: k is tied to the open split s; k = 1 holds only at s = 0 |
| 3 | U = SL + (xi) + (vi); SL is not supplied by any posit | NEW (exposes a hidden assumption in GRAV-PHYS's condition U) | Yes: U is not supplied by any posit |
| 4 | Regularity does not select λ′g within LE-F's domain | CONFIRMING (§A.31 downgrade) | No: a negative on a candidate |
| 5 | LE-F conflicts with H-frame and H-Hawking (i), within its own domain at O(r/R). On a fixed site set, with a direct identification, the calibration's conditions presuppose C-DRIFT. This converts the tension recorded at A1-DS:124 into a lattice-internal requirement | ELABORATING | No (it elaborates a statement already on `main`) |
| 6 | Under LE-C, the present-epoch statements at SM:1560 (v/f), Sub:225, SM:1448 and Sub:482–:484 carry an unstated epoch dependence | ELABORATING | Yes, as an exposed assumption, conditional on LE-C |
| 7 | L5-a, with N5: on any supplied history with Ḣ < 0 and a → 0 in the finite past, a turnaround exists, and past light-cone points before it lie outside any expansion-free patch | ELABORATING (a standard kinematic result applied to LE-F) | No |

**Productivity test (§A.31): met, through findings 1 and 3.** None is a selection.

**Assumption-watch markers.**
- **M1.** Any statement about an epoch dependence of ε or of the lattice energy unit has content only as a lattice-internal ratio (C-UNIT-T). For energies this includes the split of C-DRIFT between lengths and times.
- **M2.** On a fixed site set (no LE-G), a result whose named conditions include H-frame, combined with the fixed rule and a direct identification of volume, presupposes C-DRIFT.
- **M3.** Under A5, a state-dependent scale can live only in the emergent interacting sector, not in the bare dispersion.

**§A.31 maximum skepticism, as the plan requires.**
- Headlines (ii) and (iii) are not reached.
- The regularity candidate was tested and downgraded (S4 part 1, §3.2).
- The λ′g nodes were pressure-tested. Under LE-F, λ′g rests on SL, in a branch at label 5. Under LE-C, λ′g arises only for the split s = −4 of C-DRIFT, an open sub-question, and is not a finding.
- The answer in §1 was tested against relabeling and units artifacts (S4 part 1, §1.5). Its weakest condition, spatial homogeneity of effective propagation over cosmological separations, is relaxed only by LE-N and V-1, which are open.

## 7. Readings disclosed for the S6 result reviewer

1. **Kinematic H** (restated from GRAV-PHYS reading 2, frozen in PLAN §5). H and q enter only as kinematics of the supplied background, with no value used. This is read as neither a T item nor 𝓘3, so D-IMP is silent on every chain.
2. **R-a.** P-LLI is applied relative to the common present-epoch, rest-frame, dimension-six baseline. That baseline is the same in all three alternatives and is not re-assessed; S2-R3's sign question is tracked separately by the coordinator.
   - An alternative survives P-LLI when its term is of no higher order, and no larger than the baseline up to factors of order unity on the domain used (γ² ≈ 1.3 at β ≈ 0.5).
   - No coefficient table enters a label.
3. **R-b.** An identification that implies no epoch dependence of dimensionless non-gravitational couplings survives P-TV's non-gravitational leg.
4. **R-c.** LE-F is evaluated on its own domain, r ≤ r_max < R. Its edge and the region beyond are carried by P-RED and D5.

## 8. Stage-S5 checkpoints

**CK-E (plan unchanged; exclusions respected; no adoption): met.**
- **Plan unchanged.** `git diff 66a28115 336305f2` on PLAN.md and EVIDENCE.md is empty.
- **Commit history.** The commits after `66a28115` add only checkpoint and verdict files, in a linear history:
  - CHECKPOINT-S2.md (S2, `f8284883`);
  - CHECKPOINT-S3.md (S3, `f0188858`);
  - CHECKPOINT-S4.md (S4 part 1, `200af6bf`);
  - CHECKPOINT-S4b.md (S4 part 2, `87014c61`);
  - VERDICT-S5.md (r0, `336305f2`).

  This r1 changes only VERDICT-S5.md.
- **Ancestry.** The controls (S3) precede every label (S4) by ancestry (CK-D). The source confirmations (S2) precede their first use (CK-C).
- **SCOPE-BLOCKED** is recorded at every node with gravitational-mechanism contact:
  - the PPN, G-leg and free-fall legs;
  - LE-N's metric functional;
  - LE-F's distance–redshift relation beyond first order.
- **No LE-G or E3 contact.** No node has either. D8 is not read as entropy, capacity or a count.
- **No adoption text.** C-DRIFT (with its split), SL and every alternative remain named hypotheses or conditions. No headline (ii) or (iii) arose, so nothing goes to the owner as a selection proposal. The §4 finding goes to the owner as a finding.

**CK-F (off-`main` trace, §A.42 item 8): met for S5. To be rerun before landing.**
- `main` read from the repository API at 2026-11-30T18:59:13Z is `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d`.

**Drift of `main` from D**, the merge of PR #1680:
- **Unchanged files.** `papers/GR.md` and `papers/Substratum.md` are unchanged. So are `verification/audits/foundations/a1-ds-20261117/A1-DS.md` and `verification/programmes/gravity/h-bd-derive-1245-20261130/REPORT.md`.
- **SM.** Every cited SM line is identical at the new head: 130, 134, 144, 222, 681, 693, 1128, 1448 and 1560.
- **Main.**
  - Two lines are inserted at Main:372, so the cited Main lines shift by +2: Main:426, :542 and :682 become :428, :544 and :684, with identical text.
  - The posit-ledger line Main:738 becomes Main:740. Its only change is in item (viii), which is reworded to state that invariant criteria do not single out the site identification.
  - That change has no bearing on this unit (S4 part 2, §1).
- **For landing.** A landing on the new head would cite the shifted Main line numbers.

| Reference | Used for | Classification |
|---|---|---|
| GRAV-PHYS at `17cef481` (PR #1685, open, not merged; not an ancestor of `main`) | The fork's known answers; condition U; the label and D-IMP structure | Provenance. Every result used is re-derived in S3 (K-W, K-U, K-NU, K-PATCH) or restated as a definition in PLAN. No LAT-EXP claim cites a GRAV-PHYS result as support |
| G3 at `31c181ff` | Origin of the 𝓘 labels | Provenance; 𝓘1–𝓘5 are defined in PLAN §5 |
| SUBSTATE-1 approved plan at `3c1cc1be` | Interface (D8) | Provenance of coordination; no claim rests on it |
| ENERGY-INV, Q-P3 | Interfaces | No claim rests on them |
| Owner and acceptance records: #873 c.7287260174, c.7285834372, c.7288015351; #914 c.7286622061 and c.7288634897; #1245 c.7276768866; #1169 c.7044998279; PR #1687 c.7287975486 and c.7288016428 | Authority, decisions, scope | Provenance of authority, quoted with author and time |
| The S6 result review of r0 | The corrections of §9 | Provenance of this revision |
| Plan commits `5cbe2118`, `1c24568a`, `66a28115`; checkpoints `f8284883`, `f0188858`, `200af6bf`, `87014c61`; verdict r0 `336305f2`, all on `research/lat-exp-873-20261130` | The unit's own record | Support off `main` until the unit lands. The landing must carry them (§A.42 item 2; §A.46) |
| Literature (Uzan11, HM18, Mat05, KR11, Sat25, JM01, DOV02, P18-VII) | Source facts at the levels recorded at CK-C | External literature [O], not adopted. No label rests on a bound value |

- **Sources at D, all on `main`.** Every derivation in S4 and in §9 rests on sources at D, which are on `main`, and on the unit's own records:
  - Main:426, :542, :738;
  - SM:130, :134, :144, :222, :681, :1560;
  - GR:56, :88, :98, :376, :470, :653;
  - Sub:225, :407, :482–:484;
  - A1-DS:118–:128;
  - the H-BD derive record.
- No label rests on content held only off `main`, apart from the unit's own records, which must land with it.

## 9. Corrections disclosed (r1)

The committed checkpoints are unchanged; each correction below supersedes the text named.

**C1. k and the c condition** (review item 1).
- **Supersedes:**
  - CHECKPOINT-S4.md §1.1, "Conditions" (the bare linear, translation-invariant, time-independent update);
  - CHECKPOINT-S4.md §1.4, "The standard", "The ratio", "Cross-check against K-W" and "For GRAV-PHYS Q-R2(a)", together with its "Conditions" line;
  - CHECKPOINT-S4.md table row F3 ("Under LE-C, k = 1 and w = 1/3");
  - CHECKPOINT-S4b.md §6 row D1, LE-C cell;
  - r0 §2, §3 and §6 row 2.
- **Correction.**
  - **L6-a's conditions** are spatial homogeneity and translation invariance of the effective propagation, possibly varying with epoch. That is weaker than requiring the bare linear rule, and correct for photons, which live in the state-dependent sector (SM:681). L6-a's conclusion, ℓ_b ∝ 1/a in sites under LE-C, is unchanged.
  - **k.** E_b in lattice energy units is ∝ c/ℓ_b, with c in sites per update. If c ∝ a^s, then E_b ∝ a^(1+s), so k = 1 + s and w = (1 + s)/3:
    - c epoch-independent (s = 0; C-DRIFT with a common length and time factor): k = 1, w = 1/3;
    - update times of local clocks fixed (s = −1): k = 0, dust;
    - c ∝ a^(−4): k = −3, λ′g.
  - "Never λ′g" becomes "not λ′g, given C-DRIFT with fixed c".
  - Main:426 leaves open which speed is the physical c, so the split is an open sub-question of C-DRIFT, not a finding.
  - **Not affected.** m·ε_lat ∝ a, D7 and the Q-L3 consequences are length ratios and do not need the c condition.

**C2. D6** (review item 2).
- **Supersedes** CHECKPOINT-S4b.md §6 row D6 and its entry in the Q-L2 summary.
- **Correction.**
  - LE-F's 1 + z = R(t_r)/R(t_e) is shown only to first order in Hr/c; higher order needs the emergent geometry, which is SCOPE-BLOCKED.
  - D6 is **NOT-DISTINCT between LE-C and LE-F** at the level of raw z and (1 + z) time dilation, to first order in Hr/c, with the higher-order departure SCOPE-BLOCKED.
  - D6 is **NOT-DETERMINED{metric functional} for LE-N**.

**C3. P-HF prior statement and classification** (review item 3).
- **Supersedes** r0 §4 ("Combined with Q-L6"), r0 §6 finding 5's class ("NEW") and productivity entry, and r0 marker M2.
- **Correction.**
  - A1-DS:124 is cited as the prior statement on `main`.
  - Finding 5 is ELABORATING: it converts A1-DS's tension into the lattice-internal requirement C-DRIFT.
  - The productivity test is still met, through findings 1 and 3.
  - M2 adds "on a fixed site set (no LE-G)".

**C4. Detectability** (review item 4).
- **Supersedes** r0 §1, "Where the difference shows".
- **Correction.** D1 is added as a fourth place where the difference shows. A sentence is added that no difference between LE-C and LE-F is established as detectable with current data at the levels read.

**N1. The P-HF grounding.**
- **Supersedes:**
  - CHECKPOINT-S4b.md §4.2, the P-HF row's "Ground" ("differ at O(r²/R²) near the centre but at order one at the horizon");
  - CHECKPOINT-S4b.md §4.4, second pressure-test bullet;
  - r0 §4, "Where it bites".
- **Correction.**
  - The lattice frame and the comoving frame differ at O(r/R), by a relative velocity ≈ Hr, at every r > 0 within LE-F's domain. O(r²/R²) refers to the foliations, not the frames.
  - The conflict therefore holds within the domain, consistent with R-c, and does not need the horizon.
  - Label 5 is unchanged.

**N2. D4.**
- **Supersedes** CHECKPOINT-S4b.md §6 row D4 ("Non-gravitational leg: NOT-DISTINCT") and its Q-L2 summary entry.
- **Correction.** D4's non-gravitational leg is **NOT-DETERMINED{C-DRIFT}**, matching LE-C's P-TV label.
- **Revised Q-L2 summary:**
  - no row is DISTINCT-RAW;
  - D5 is DISTINCT-INFERRED;
  - D6 is NOT-DISTINCT between LE-C and LE-F, to first order;
  - D1, D2, D3, D4 (non-gravitational leg), D7 and D8, and D6 for LE-N, are NOT-DETERMINED.

**N3.**
- **Supersedes** r0 §6 finding 3, "U refuted as derivable from the posits alone".
- **Correction.** It reads "U is not supplied by any posit".

**N4.**
- **Supersedes** CHECKPOINT-S4b.md §2 R-a, "up to bounded factors", and r0 §7 item 2.
- **Correction.** It reads "up to factors of order unity on the domain used (γ² ≈ 1.3 at β ≈ 0.5)".

**N5. Turnaround.**
- **Supersedes:**
  - CHECKPOINT-S4.md §4.2, "What the lemma uses" ("Whether the observed past light cone has a turnaround depends on the supplied history a(t), an input");
  - CHECKPOINT-S4b.md §4.2, the P-RED row's label text;
  - CHECKPOINT-S4b.md §6, row D5's "Ground";
  - r0 §5, turnaround row.
- **Correction** [EA-here].
  - For any supplied history with Ḣ < 0 and a → 0 in the finite past, D(t) is unimodal: at a critical point HD = c, and d²D/dt² = ḢD + H(HD − c) = ḢD < 0. D vanishes at t₀ and as a → 0: a → 0 in the finite past makes ∫H dt diverge, so D cannot stay above any d > 0 there (otherwise D(t₁) ≥ d·ln(a(t₁)/a(t)) − c(t₁ − t) → ∞). So a turnaround exists. Existence needs only a → 0 in the finite past; Ḣ < 0 is needed only for unimodality.
  - The open, inferred step is only whether the observed sources were emitted before turnaround. LE-F's P-RED label reads UNDECIDED{turnaround: whether the observed sources were emitted before it}, still at most label 4 if decided.

**N6.**
- **Supersedes** r0 §2, "Demonstrated within the unit".
- **Correction.** It reads "Derived within the unit ([EA-here], pending acceptance)".

**Effect on labels and headline.**
- No per-criterion label, overall label or headline changes.
- The Q-L2 labels of D4 (non-gravitational leg) and D6 change as stated in N2 and C2.
- D-IMP remains silent on every revised chain: the split s is a lattice-internal exponent, and no T or 𝓘 item enters.

**Delta check of r1.** The delta check against the S6 review confirmed C1–C4 and N1–N6 and found one residue of C1: with the split s open, finding 2 ties k to s and decides no form. Finding 2 is therefore ELABORATING (conditional on C-DRIFT) and does not meet the productivity test, which is met through findings 1 and 3. This supersedes r1's §6 finding 2 class and productivity entry, and the corresponding sentence of §3. The N5 lemma gains the step showing D → 0 as a → 0.

**Next stage.** Owner acceptance at S7.
