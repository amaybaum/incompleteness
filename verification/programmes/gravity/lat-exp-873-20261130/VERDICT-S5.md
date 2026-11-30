# LAT-EXP (#873, #1245): stage S5 verdict

## Header

- **Frozen plan.** `66a281153db9aca626a983a9c5c4bb7b6bda4d20` (PLAN and EVIDENCE rev1.1).
- **Checkpoints.**
  - S2 at `f8284883da29a4b2ba44d5bb1b7c2d18b9b10516` (CK-A, CK-B, CK-C).
  - S3 at `f018885848bf01e9a3b18bdaec72c90937bb21a2` (CK-D; every control green; D-IMP valid).
  - S4 part 1 at `200af6bf21ff5371536e5cdec5116a35d268e4f3` (Q-L6, Q-L3, Q-L4, Q-L5).
  - S4 part 2 at `87014c613de788df8f9cad355d57d2cb33698c49` (criteria, D-rows, consumer inventory).
- **Base.** D is `c862eb5ab9eee181c66e95562766f3c452482cfd`; line numbers are at D. The drift of `main` is treated under CK-F.
- **Rule applied.** PLAN §7: the headline ladder for Q-L1 (first match), with the S4 overall labels as input. The ladder includes the rev1.1 rule that, for headlines (v) and (vi), a label 4 whose braces name only ledger items or named conditions counts as 5.
- **Status.**
  - Paper derivations [EA-here] await independent result review (S6) and owner acceptance (S7).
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

- **Why they differ.** With the update rule fixed (A2, ledger (vii), (xiii), (xvi)), lemma L6-a shows that observers at rest in the lattice frame see no redshift unless a lattice-internal ratio changes.
  - Under LE-F the expansion is carried by the motion of matter through the lattice: the number of sites between comoving objects grows, and bound-system sizes in sites stay fixed.
  - Under LE-C the number of sites between comoving objects is fixed, so every bound-system size in sites must shrink ∝ 1/a. Equivalently, every m·ε_lat grows ∝ a. This requires the named condition C-DRIFT.
- **Why this is not a relabeling.** These ratios are site counts, unchanged by any rescaling of units, constant or epoch-dependent (C-UNIT, C-UNIT-T; S3). The time-dependent dilation x → a(t)x that would map one history to the other is not a symmetry of the lattice or its rule.
- **Where the difference shows.** It shows in three places only:
  1. **Cutoff-scale effects.** These are of order (Eε_lat/ħc)². Relative to local energies, the dimension-six coefficient is ∝ a² under LE-C and constant under LE-F (D7). LE-F also adds a γ² enhancement for matter moving relative to the lattice (D2).
  2. **LE-F's patch structure.** Under LE-F there is a preferred centre and a horizon-scale patch boundary. Light-cone points emitted before turnaround lie outside the patch (D3, D5; lemma L5-a).
  3. **Gravitational dimensionless ratios.** Under LE-C, Gm²/(ħc) ∝ a² holds if the calibration applies at each epoch. This leg is SCOPE-BLOCKED.
- **Below the cutoff.** In the continuum effective description, comoving and static coordinates are coordinate choices. The lattice's frame and scale are what make the choice physical.
- **LE-N.** Its distinctness from LE-C and LE-F is **undecided**. It needs the emergent-metric functional, whose investigation is SCOPE-BLOCKED.

## 2. Headline for Q-L1

**Inputs** (S4 part 2, §4):
- LE-C: **6 UNDECIDED{C-DRIFT; Q-L3}**.
- LE-F: **5 CONFLICTS-POSIT{H-frame; H-Hawking (i)}**, with P-RED UNDECIDED{turnaround}.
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

- The N2 rule for (v) and (vi) is not reached, so it changes nothing.
- No proposal goes to the owner under §A.50 item 6, since neither (ii) nor (iii) holds.

**Demonstrated within the unit** (reported apart from the open steps):
- **The descriptions are physically distinct** (§1).
- **Under LE-C, k = 1, so the per-site term has w = 1/3 and is never λ′g** (S4 part 1 F3). This holds given C-DRIFT and the identification of the lattice energy unit with the update-conjugate generator.
- **Condition U reduces to SL** (site-local stress assignment), which no posit supplies. Condition U, which GRAV-PHYS needed for λ′g under its alternative (ii), is U = SL + center independence (xi) + isotropy (vi) (S4 part 1, §3.1).
- **Regularity at the horizon does not select λ′g within LE-F's domain.** The §A.31 variant passed, so the candidate is downgraded (S4 part 1, §3.2).
- **LE-F conflicts with H-frame and H-Hawking (i)** (§4 below).

## 3. What the unit returns to GRAV-PHYS Q-R2(a)

Q-R2(a) asks for the covariant form of the site-count term λN, conditional on the lattice–expansion relation.

| Branch | Form | Conditions | Status |
|---|---|---|---|
| LE-C (GRAV-PHYS (i)) | w = 1/3 (k = 1): radiation-like, never λ′g | C-DRIFT; lattice energy unit as the update-conjugate generator | Form decided given its conditions; the branch's own status is UNDECIDED{C-DRIFT; Q-L3} |
| LE-F (GRAV-PHYS (ii)) | Constant density in local units. λ′g on exact de Sitter, and in FRW where q ≠ 0, on the patch r ≪ R. No fixed form at q = 0 | SL (in place of U); the horizon domain | Form decided given SL; the branch conflicts with H-frame and H-Hawking (i) (label 5) |
| LE-N (GRAV-PHYS (iii)) | No form from the site count | — | Unchanged from GRAV-PHYS |

**What this changes for GRAV-PHYS.**
- GRAV-PHYS's open step LAT-EXP is **not closed**. The lattice–expansion relation remains undecided.
- It is **sharpened** in three ways:
  - k under (i) is no longer free; it is 1, given C-DRIFT.
  - U under (ii) reduces to SL.
  - The only branch that yields λ′g, LE-F, is the one in conflict with the named conditions of the existing ħ calibration.
- The amplitude λ remains free by C-ZERO (GRAV-PHYS Q-R2(b)), and no form is compared with data.

## 4. Finding for the owner: the P-HF conflict (not an exclusion)

- **The conflict.** Under LE-F the lattice foliation is the static one. H-frame (GR:470: "the preferred foliation is the comoving one") and H-Hawking (i) (GR:653: the preferred microscopic frame "becomes the local freely falling horizon frame") are named conditions of the ħ calibration and the 1/4 coefficient (GR:88, GR:318).
- **Where it bites.** The two foliations differ at O(r²/R²) near the centre, but at order one at the horizon, where those conditions are used. There, LE-F's static frame is infinitely accelerated (S3 K-U).
- **Combined with Q-L6.** Within L6-a's conditions, H-frame together with a direct identification of volume (LE-C or LE-F) and the fixed rule leaves only LE-C, and so requires C-DRIFT. Read the other way: the existing calibration's named conditions, taken with the fixed rule, presuppose either C-DRIFT or a non-direct identification (LE-N, or variant V-1).
- **Status.** This is a statement about the conditions of results on `main`, not an exclusion of LE-F by observation. It contradicts no observation in scope. It is recorded as an assumption-watch marker (§6).

## 5. Open steps

| Step | Bears on | Owner |
|---|---|---|
| C-DRIFT: a homogeneous, common-mode epoch drift of all local scales in lattice units, ∝ a, with α and μ fixed. Under A5 it can live only in the emergent interacting sector (S4 part 2, §3) | LE-C (P-POS, P-RED, P-TV); the form w = 1/3 | Unowned |
| SL: the site-local stress assignment of the per-site term | λ′g under LE-F | Unowned |
| Q-L3: whether the ε calibration holds at each epoch of an expanding FLRW history (GR:56 leaves the FLRW extension open) | LE-C (P-HF); K-CAL's reading; Gm²/(ħc) | Unowned. It sits with the GR calibration's open FLRW extension; no active unit holds it |
| The metric functional: the relation of site count to physical distance through the emergent geometry on G(x) (SM:144, curvature step open) | LE-N; variant V-1 | Unowned, and outside this unit's scope (OQ-1 (a): gravitational-mechanism route) |
| Turnaround of the observed past light cone: an inferred fact (the maximum of the angular-diameter distance) | LE-F (P-RED, D5); at most label 4 | Unowned; no source read |
| V-1: comoving labels with the redshift carried by an epoch-dependent effective geometry G(x) | LE-C/LE-N hybrid | Recorded only (OQ-3); unowned |
| V-2: LE-F as a patchwork of expansion-free patches with a matching rule | LE-F beyond its patch; the P-HF conflict | Recorded only (OQ-3); unowned |

Under §A.47 item 4, these are reported to the owner as items needed to decide GRAV-PHYS's open step LAT-EXP that no active item serves. The accountable Issue is #873.

**SCOPE-BLOCKED legs** (reported, not applied):
- PPN α₁/α₂ (P-PF);
- the G-leg of P-TV and D4, Ġ/G and BBN (S2-R2);
- the free-fall leg of the equivalence principle;
- the emergent-metric dynamics behind LE-N, V-1 and the departures of LE-F's distance–redshift relation.

The owner's record allows these to be "considered separately afterward".

## 6. Findings (§A.31 output)

| Finding | §A.31 class | Meets the frozen productivity test? |
|---|---|---|
| L6-a: with the rule fixed, redshift between lattice-frame observers requires a change in a lattice-internal ratio. LE-C and LE-F are therefore physically distinct, and LE-C needs C-DRIFT | NEW | Yes: a demonstrated distinction, beyond restatement |
| Under LE-C, k = 1 (w = 1/3 for the per-site term) | NEW (conditional on C-DRIFT) | Yes: a decided branch form |
| U = SL + (xi) + (vi); SL is not supplied by any posit | NEW (exposes a hidden assumption in GRAV-PHYS's condition U) | Yes: U refuted as derivable from the posits alone |
| Regularity does not select λ′g within LE-F's domain | CONFIRMING (§A.31 downgrade) | No: a negative on a candidate |
| LE-F conflicts with H-frame and H-Hawking (i). With the fixed rule and a direct identification, the calibration's conditions presuppose C-DRIFT | NEW (exposes a hidden assumption on `main`) | Yes: an exposed hidden assumption in the GR calibration chain |
| Under LE-C the present-epoch statements at SM:1560 (v/f), Sub:225, SM:1448 and Sub:482–:484 carry an unstated epoch dependence | ELABORATING | Yes, as an exposed assumption, conditional on LE-C |
| L5-a: past light-cone points before turnaround lie outside any expansion-free patch | ELABORATING (a standard kinematic result applied to LE-F) | No |

**Productivity test (§A.31): met**, through the first, second, third and fifth findings. None is a selection.

**Assumption-watch markers.**
- **M1.** Any statement about an epoch dependence of ε or of the lattice energy unit has content only as a lattice-internal ratio (C-UNIT-T).
- **M2.** A result whose named conditions include H-frame, combined with the fixed rule and a direct identification of volume, presupposes C-DRIFT.
- **M3.** Under A5, a state-dependent scale can live only in the emergent interacting sector, not in the bare dispersion.

**§A.31 maximum skepticism, as the plan requires.**
- Headlines (ii) and (iii) are not reached.
- The regularity candidate was tested and downgraded (S4 part 1, §3.2).
- The λ′g nodes (LE-F under SL) were pressure-tested. λ′g rests on SL, a named condition, and the branch carries label 5.
- The answer in §1 was tested against relabeling and units artifacts (S4 part 1, §1.5). Its weakest condition, spatial homogeneity of propagation over cosmological separations, is relaxed only by LE-N and V-1, which are open.

## 7. Readings disclosed for the S6 result reviewer

1. **Kinematic H** (restated from GRAV-PHYS reading 2, frozen in PLAN §5). H and q enter only as kinematics of the supplied background, with no value used. This is read as neither a T item nor 𝓘3, so D-IMP is silent on every chain.
2. **R-a.** P-LLI is applied relative to the common present-epoch, rest-frame, dimension-six baseline. That baseline is the same in all three alternatives and is not re-assessed; S2-R3's sign question is tracked separately by the coordinator. No coefficient table enters a label.
3. **R-b.** An identification that implies no epoch dependence of dimensionless non-gravitational couplings survives P-TV's non-gravitational leg.
4. **R-c.** LE-F is evaluated on its own domain, r ≤ r_max < R. Its edge and the region beyond are carried by P-RED and D5.

## 8. Stage-S5 checkpoints

**CK-E (plan unchanged; exclusions respected; no adoption): met.**
- `git diff 66a28115 87014c61` on PLAN.md and EVIDENCE.md is empty. The commits after `66a28115` add only CHECKPOINT-S2.md, CHECKPOINT-S3.md, CHECKPOINT-S4.md and CHECKPOINT-S4b.md, in a linear history: S2 `f8284883`, S3 `f0188858`, S4 part 1 `200af6bf`, S4 part 2 `87014c61`.
  - The controls (S3) precede every label (S4) by ancestry (CK-D).
  - The source confirmations (S2) precede their first use (CK-C).
- **SCOPE-BLOCKED** is recorded at every node with gravitational-mechanism contact: the PPN, G-leg and free-fall legs; LE-N's metric functional; LE-F's distance–redshift departures.
- No node has LE-G or E3 contact. D8 is not read as entropy, capacity or a count.
- **No adoption text.** C-DRIFT, SL and every alternative remain named hypotheses or conditions. No headline (ii) or (iii) arose, so nothing goes to the owner as a selection proposal. The §4 finding goes to the owner as a finding.

**CK-F (off-`main` trace, §A.42 item 8): met for S5. To be rerun before landing.**
- `main` read from the repository API at 2026-11-30T18:50:35Z is `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d`.

**Drift of `main` from D**, the merge of PR #1680:
- **Unchanged files.** `papers/GR.md` and `papers/Substratum.md` are unchanged. So are `verification/audits/foundations/a1-ds-20261117/A1-DS.md` and `verification/programmes/gravity/h-bd-derive-1245-20261130/REPORT.md`.
- **SM.** Every cited SM line is identical at the new head: 130, 134, 144, 222, 681, 693, 1128, 1448 and 1560.
- **Main.**
  - Two lines are inserted at Main:372, so the cited Main lines shift by +2. Main:426, :542 and :682 become :428, :544 and :684, with identical text.
  - The posit-ledger line Main:738 becomes Main:740. Its only change is in item (viii), which gains a scoped statement that invariant criteria do not single out the site identification.
  - That change has no bearing on this unit (S4 part 2, §1). P-POS, P-NUM and LE-N's volume identification take a chosen identification as given, and #1680 concerns which identification is chosen.
- **For landing.** A landing on the new head would cite the shifted Main line numbers.

| Reference | Used for | Classification |
|---|---|---|
| GRAV-PHYS at `17cef481` (PR #1685, open, not merged; not an ancestor of `main`) | The fork's known answers; condition U; the label and D-IMP structure | Provenance. Every result used is re-derived in S3 (K-W, K-U, K-NU, K-PATCH) or restated as a definition in PLAN. No LAT-EXP claim cites a GRAV-PHYS result as support |
| G3 at `31c181ff` | Origin of the 𝓘 labels | Provenance; 𝓘1–𝓘5 are defined in PLAN §5 |
| SUBSTATE-1 approved plan at `3c1cc1be` | Interface (D8) | Provenance of coordination; no claim rests on it |
| ENERGY-INV, Q-P3 | Interfaces | No claim rests on them |
| Owner and acceptance records: #873 c.7287260174, c.7285834372, c.7288015351; #914 c.7286622061; #1245 c.7276768866; #1169 c.7044998279; PR #1687 c.7287975486 and c.7288016428 | Authority, decisions, scope | Provenance of authority, quoted with author and time |
| Plan commits `5cbe2118`, `1c24568a`, `66a28115` and checkpoints `f8284883`, `f0188858`, `200af6bf`, `87014c61` on `research/lat-exp-873-20261130` | The unit's own record | Support off `main` until the unit lands. The landing must carry them (§A.42 item 2; §A.46) |
| Literature (Uzan11, HM18, Mat05, KR11, Sat25, JM01, DOV02, P18-VII) | Source facts at the levels recorded at CK-C | External literature [O], not adopted. No label rests on a bound value |

- Every derivation in S4 rests on sources at D, all on `main`: Main:426, :542, :738; SM:130, :134, :144, :222, :681, :1560; GR:56, :88, :98, :376, :470, :653; Sub:225, :407, :482–:484; A1-DS:118–:128; the H-BD derive record. It also rests on the unit's own records.
- No label rests on content held only off `main`, apart from the unit's own records, which must land with it.

**Next stage.** S6: independent non-author result review of the S3–S5 derivations and readings, then owner acceptance at S7.
