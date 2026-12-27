# BS-REVIEW: independent review of BS-AUDIT.md and BS-PLAN.md (BS-NL, #1059 part (b)), draft 1

**Reviewer.** Independent; wrote none of the reviewed files. Read-only: no commit, push or GitHub write. GitHub reads were GET calls only. The only computations were hand checks of stated claims.
**Inputs.** `BS-AUDIT.md` (165 lines) and `BS-PLAN.md` (280 lines), as they stood at 12:33Z and 12:35Z. `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. AGENTS.md was read from `main`; the local copy is stale and lacks the physical-first support levels of "Introduce, then challenge".
**Authority checked.** #1059 c.7311091315 (`amaybaum`, 2026-12-01T12:24:39Z): planning only, one independent review, computations listed separately, independently justified provisional hypotheses allowed. #914 c.7310538625 asks to "Minimize verification and procedural complexity".

## Verdict: REJECT (revise; text-only, and the audit needs only nits)

The audit is accurate on every anchor checked. The plan's question, rule list, H-RES statement and computation sizes are sound. The blocking problem is the first-match verdict rule of PLAN §7. Its two positive labels, POS and POS-COND, cannot be reached as the questions are defined (finding 1). Several decided outcomes fall through to INCONCLUSIVE (finding 2). The fixes are definitional and short. A delta review of the revision should be enough.

## Findings

### 1. BLOCKER: POS and POS-COND are unreachable by construction (plan §6 Q1, Q4, Q5; §7 rules 2–3)
- **Evidence.** POS requires SELECTS or SELECTED-ON-𝒟. Three things close every route to it:
  - **Q5.** SELECTED-ON-𝒟 requires `P_t` to be uniform "for every `λ` and every `η ∈ 𝒟`". `𝒟` is all product laws, so it contains the deep point mass "all deep digits 0", and C2 even lists `p = 0` and that `η`. Every member and LIN fixes the all-zero configuration. By hand:
    - LIN, S1, S2, S3, S4 and X-NL each give `F(0) = 0`, since `ρ(0) = 0`.
    - `R_q` gives `⌊(0+1)/3⌋ = 0` at d = 3 and `⌊(0+1)/2⌋ = 0` at d = 1.

    So with `(λ, η) = (δ₀, δ₀)`, `P_t = δ₀` for every `t`, and SELECTED-ON-𝒟 is impossible for every member.
  - **Q1.** SELECTS-FOR-SOME is excluded for all of 𝒞, by the argument the audit itself gives (F3):
    - on S-tor, the constant configurations form a proper invariant set;
    - on S-inf, counting on `Per_L` is invariant (R1-INF Lemma 1(a)) and differs from `β_A`.

    Disclosing this is correct. But it means Q1 cannot carry POS.
  - **Q4.** Q4b's UNIQUE and Q4c's TYPICAL, the M5 route to a single-history law, are never mapped into SELECTS in §7. So a positive Q4 result cannot reach POS either.
- **Fix.**
  - Quantify Q5 over non-degenerate laws: `λ` with `0 < p < 1`, and `η` in a stated full-support subclass. Alternatively, define SELECTED relative to a stated class, and carry that class into the verdict sentence.
  - Map Q4b UNIQUE (paper) to SELECTS for M5 in §7. Q4c TYPICAL is [EC] at its instances and cannot carry POS.
  - Then confirm in the revision that each of the seven labels is reachable.

### 2. MAJOR: decided outcomes fall to INCONCLUSIVE, an undefined label, and labels excluded by the record (plan §7, §5)
- **(a) Discriminating cells that do not select.** Take a member that is NOT-SELECTED, or Q4b NON-UNIQUE, where LIN differs. The cell DISCRIMINATES, but no rule matches it:
  - rule 4 needs RELOCATES;
  - rules 5 and 6 need SAME.

  So a fully decided table ends at rule 7, INCONCLUSIVE, whose text says "each open step named", although no step is open. Add a label such as DIFFERS-WITHOUT-SELECTION, with a generated sentence.
- **(b) "OBSTRUCTS-removal" (rule 4) is never defined.** It is also not decidable from Q3: Q3 can give a member only GIBBS-UNIQUE-TO-r, which bounds a range and does not prove absence, or INCONCLUSIVE. The member inventory on record is d = 3 only (E11), while the OBSTRUCTS case for LIN is d = 1. Define the label or drop it (see also finding 4).
- **(c) SAME-CLASS and SAME-MEMBERS are excluded by the record, and §5 does not disclose this.**
  - A5-FEAS CHECKPOINT-S4-C1 C1(ii) and property Π already show that the mod-2 readouts of `R_q`, X-NL and S1 depend on deeper digits at some `t ≥ 2`. LIN does not (C2 control TV = 0).
  - So Q5 cannot be CLOSED for those members. M6 discriminates before any argument is made, and rules 5 and 6 cannot fire.
  - The realistic outcomes are therefore VOID, RELOCATES or the gap in (a). Disclose this in §5, as was done for M1 and M3.

### 3. MAJOR: F2 and the treatment of M3 as control-only are broader than R1-INF supports (audit F2; plan §4 M3, §5)
- **Evidence.**
  - R1-INF Lemma 2 involves no rule. Proposition 3 (P-ED) is rule-independent under (G3), and finite counting is rule-independent. F2 is correct for those.
  - R1-INF Proposition 9 shows that dropping (G3) makes the selector rule-dependent:
    - (a) at d = 1, with α a unit, the rule's column reconstruction selects `β_A`: "in `d = 1` the rule, not (G3), selects";
    - (b) at d ≥ 2, uniqueness fails through the linear subgroup `H = {x_t(0) = 0}`.
  - BSM-1 lists this selector ("P2 over `Inv_⟨F⟩`", REPORT:103).
  - Both proofs use the linear structure (permutive column reconstruction; a closed subgroup invariant under F). Whether a nonlinear member makes maximal centred entropy density unique at d = 3, or loses uniqueness at d = 1, is open and depends on the rule.
- **Consequence.** §5 turns the disclosed answer for M3 into a filter: "run only as a control". On that basis it removes a mechanism that can discriminate.
- **Fix.**
  - Scope F2 to (G3) and to finite counting.
  - Either add M3′, the maximal-entropy selector without (G3), as a member cell, or list it as a non-goal with a reason.

### 4. MAJOR: Q3's OBSTRUCTS is a convergence statement the plan itself excludes (plan §6 Q3; §12; OQ-1)
- **Evidence.**
  - OBSTRUCTS concludes that `β_A` "cannot be a weak limit of the product law's orbit". That is a statement about convergence to `β_A` from preparations, which §12 makes a non-goal and OQ-1 excludes by default.
  - For LIN at d = 1 (K-LIN-3's setting), it is a non-randomization statement about a linear rule. That borders on #914 c.7284538982, "No further diffusivity investigation is authorized".
  - The proposed lemma is true and easy: the mean of a finite-window density is continuous and conserved for translation-invariant laws. But it adds scope against the plan's own boundary.
- **Fix.** Delete OBSTRUCTS, and with it "OBSTRUCTS-removal" in rule 4. Alternatively, make it conditional on the owner's answer to OQ-1.

### 5. MAJOR: H-RES names the wrong assumption, and the verdict sentences drop it and overreach (plan §4, §6 Q5, §7 rules 4–5)
- **Physical-first form.** H-RES is stated physical-first and scored at three levels: mathematical consistent; physical "PROVISIONAL", with (xv) bounding resolution only; empirical none. That meets the form of §A.29.
- **The wrong assumption.** Quantifying over all of 𝒟 only makes the claim stronger; it rests on no assumption. What the conclusions actually rest on is the hypothesis that the deep law lies in 𝒟: independent of digit 0, and a product over sites and slices. That hypothesis is what turns RELOCATES, or a selection, into a physical statement.
  - State this independence/product hypothesis physical-first, with its own three-level support.
  - Score physical support on §A.29's scale ("independently motivated or plausible mechanism", or none). "PROVISIONAL" is a status, not a level.
- **Rule 4's sentence.** "Nonlinearity changes where the law must come from, not whether it is selected." It names neither the members, the finite depth, 𝒟 nor H-RES. It goes from members to nonlinearity in general, a generalization that §1 and the owner's quoted ruling forbid.
- **Rule 5's sentence.** It must name class 𝒞: exact translation commutation and the (xiii) form, which excludes gauge-twisted rules (F9).
- **Rule 3.** It names "H-RES or a named posit", but not 𝒟.
- **Coordination (new since drafting).** EMERGENT-LIN's plan (PR #1698, created 12:39Z) posits H-DITHER(m, ν): sub-resolution parts "maximally uncertain and uncorrelated across sites". That is in substance the `η` that Q5 tests. Record that neither unit may use the other's assumption or result as support (§A.46 item 7).

### 6. MEDIUM: K-LIN-2b is underspecified, and its failure clause contradicts §7 rule 1 (plan §8; audit F1)
- **Recovery.** I checked by hand the MIX-PHYS witness at `13929ede` (REPORT E6): `q = 2^16`, `B = T₁ + T₁⁻¹`, `u = 0`.
  - `v = e₀` has `E = 1` and `Q_B = 0`.
  - `v = e₀ + 256e₁` has `E = 1 + 65536 ≡ 1` and `Q_B = 2·256 = 512 ≢ 0`.
  - So a paper witness recovers the off-`main` fact exactly at `n = 16`. The family `e₀ + 2^{⌈n/2⌉}e₁` works for every `n ≥ 4`.
- **Underspecified n.** The control says only "`q = 2ⁿ`". The plan's own `2ⁿ` instances are `q = 2, 4, 8`, and that family fails at `n = 2` and `n = 3` (`2a ≡ 0`). `q = 2` with odd `L` is already covered by SM:296 (`p = 2`, `p ∤ L`).
- **Contradiction with rule 1.** "Fails if no witness is found; then shell splitting at `q = 2ⁿ` is not cited" contradicts §7 rule 1, under which any failed control gives VOID.
- **Need.** No question uses shell splitting at `q = 2ⁿ` (Q4b cites BSM-1 at prime `q`).
- **Fix.** State `n = 16` (and `n ≥ 4`). Make it a recovery note outside the VOID set, or drop it (§A.41).

### 7. MEDIUM: controls are mis-posed or missing (plan §8)
- **K-EXT is mis-posed.**
  - BSM-1 Q-N1 concerns the unique stationary law (`t → ∞`) of an additive rule under non-degenerate noise. Q5 is a finite-`t` readout law.
  - The readout is uniform at finite `t` only for uniform noise. With Bernoulli(1/4) noise it is not, and only the stationary law is Haar.
  - State the rule (LIN only, since Q-N1 is additive), the noise law and the limit.
- **No control for Q2.** Add K-LIN-W: the Q2 apparatus applied to LIN must reproduce BSM-1 Q-W∞ (both directions).
- **K-LIN-3 only re-reads its input.** Q3 is a table lookup, so this control checks transcription only. It is acceptable if labelled as such.
- **The other controls.** K-TR, K-ID and K-NS act on objects outside 𝒞. They are adequate as checks of the apparatus. K-LIN-1, K-LIN-2, K-LIN-4, K-LIN-C1 and K-DEG are sound and can fail:
  - K-LIN-C1's numbers match SM:296 (19,440 states in 2,160 cycles).
  - K-LIN-4 follows from level preservation (S4-C1: polynomial e2 preserves every level).

### 8. LOW: Q2's dependency set conflates two objects (plan §6 Q2)
- "The set of coordinates on which `(φ^k x)|_{W′}` depends (the coupling-graph cone, Main:370)" mixes two things:
  - Main:370's `G_φ` is a one-step graph;
  - for nonlinear rules, its k-step cone can strictly contain the actual dependency set, through cancellation.
- The (⇒) direction needs the actual dependency set. Define `D_k` that way, and note that the cone contains it.

### 9. LOW: audit E2's "unique iff transitive" needs its directions stated (§A.34)
- (⇐) is `ensembleDetermined_of_transitive` [K].
- (⇒) follows from `invariance_does_not_select` only through a bridge that is not in the kernel: a non-transitive map has two disjoint non-empty invariant finsets (its orbits). State the bridge.

### 10. LOW: R1-INF's standing (audit E6)
- RESULT.md's own status reads "A delta review of the revised head is required".
- The audit records only "model review only (#1431)". State the outstanding delta review (§A.46 item 7).
- Since Lemma 1(a), Lemma 2 and Proposition 9 are short, have CK-1 re-check the parts the plan uses rather than relying on the citation.

### 11. LOW: corpus search reporting (audit §7)
- **Hits not reported.**
  - `asymptotic randomi` has hits:
    - C-ENV `REPORT.md:247` ("OPEN"; needs the Pivato–Yassawi diffusivity hypothesis);
    - LAW-LIFT `REPORT.md:214, :313`;
    - phase-1 `REPORT-r2.md` P1-33;
    - BSM-1 `EVIDENCE.md` E9, with C-ENV Theorem 1(c) and R3: F conserves entropy density, and Cesàro limits from low-entropy product laws have density ≥ `h(μ₀)`.

    These bear on F6 and on finding 4, and should be listed.
  - `verification/audits/manuscript/intro-corpus-audit-20261026/tracks/SC34-cycle-ergodicity/README.md` records cycle censuses for the rounded bijection (largest cycle ≤ 1.86%), consistent with E4. It is not cited.
- **False positives.** `Roberts|Vivaldi` hits only Robertson, Doplicher–Roberts and similar. Record them as such.
- **Negative claims re-run at the base** (`EMERGENT-LIN`, `NL-DEPTH`, `NL-ENERGY` absent from the corpus; no measure, cycle or readout-law result for X-NL or S1–S4; no class-wide non-uniqueness statement for nonlinear rules): all **confirmed**. The only X-NL and S1–S4 hits are the A5-FEAS records, which concern level transfer, conserved densities and access, not laws.

### 12. LOW: the writer-ownership finding is correct; one refinement and one stale fact (audit §2, plan OQ-5)
- **Confirmed.**
  - The #1059 planning block still names `writer-born` for (b), and says "no ... scientific computation ... authorized".
  - c.6880247031 (2026-11-14) supersedes the standing assignment.
  - #1082 is closed without merging (c.7024058669).
  - BSM-1 and BSM-2 ran on their own branches.
- **Refinement.** c.6880247031 also says "work already in flight continues with its recorded writer". So `writer-born` remains the recorded writer of the paused measure analysis and C-1, should either resume. The unit's isolation from those files, which the audit states, is what removes the conflict. Say this rather than calling the entry stale as a whole.
- **Stale fact.** "EMERGENT-LIN ... no branch on the remote" was true at drafting. Since 12:39Z, `research/emergent-lin-1049-20261201` and draft PR #1698 exist. No file is shared: that PR touches only `verification/programmes/substratum/emergent-lin-1049-20261201/`. Its members overlap: S1, X-NL and S4 are its negative controls, and S2 is its T_os j = 1. Update §2 and plan §11.

### 13. NIT: procedure and computations
- **C1 sizes.** `2^{2L}` gives `2^{10}` to `2^{16}`; `4^{10}, 4^{12} = 2^{20}, 2^{24}`; `2^{18}`; `2^{16}`; and `3^{10}`.
- **C2 cone sizes.** One site: `4t` cone sites, so `4^{12}` and `8^{8} = 2^{24}`. Adjacent pair: `4^{10}`.
- **Linear degeneracies checked:** X-NL at `n = 1`, S3 at `q = 2`, S2 at d = 1.
- **Unmarked coincidence.** At d = 1 and `q = 2`, `R_q = ⌊(a+b+1)/2⌋` on bits is OR, which is S1. Note it as a duplicate.
- **C2 horizons.** C2 reaches `t ≤ 3`, but SELECTED-ON-𝒟 quantifies over all `t ≥ t₀`. A computed cell gives a label limited to its horizon. Say so.
- **Q0 scale.** Its terms ("independently motivated", PROVISIONAL, NOT-INDEPENDENT) are not defined against §A.29's three levels. It is unclear whether a NOT-INDEPENDENT cell can enter POS-COND.
- **Skepticism pass.** Item (v) never triggers a downgrade.
- **Proportionality (§A.41; #914 c.7310538625).** Q1 is a short class lemma and M3 is mostly rule-independent, but the plan still carries 7 stages, 5 checkpoints, 11 controls and 7 verdict labels. Merge S2–S5 into one checkpoint after CK-0, and reduce Q1 to a lemma with K-LIN-1.

## Confirmed without finding

- **Anchors on `main`, each checked against its text:**
  - SM:296: scope prime `q = p`, `p ∤ L`, translation-invariant `A`; `F^{p(p^{2m}−1)} = I`; more than `p^{2N−2m−2}` cycles; 91 cases; composite `q`, `p ∣ L` and non-invariant couplings excluded; `E`, `Q_B` and `P_C` conserved for every `q`.
  - SM:294: no polynomial invariant of degree ≤ 2; largest cycle ≤ 1.9%; "chaos does not establish full-shell sampling".
  - Main:18, 228, 290, 357 (Born form not selected); Main:370 (A5 as a named conditional assumption; a state-dependent graph needs a nonlinear update); Main:740 (no A5 item; (iv), (v), (xiii), (xv) as quoted); Sub:98 (up to gauge); Sub:100 (A5 named conditional; nonlinear admissible).
  - R1-INF Lemma 1(a)–(c) (every injective CA), Lemma 2 (no rule), Proposition 6 and the Kari–Taati Theorem 41 row.
  - ENERGY-INV VERDICT-S5 T2 NONE-IN-CLASS for class P at d = 3 and d = 2 (every finite range, α a unit, composite `q` by D4), and T2 EXISTS for d = 1 with `α² ≡ 1`.
  - A5-FEAS S4-C2: RC ABSENT for `R_q`, X-NL, S1 and the control, on 1×1×1 windows (n = 2, 3, 4) and 2×1×1 windows (n = 2, 3), at d = 3 and L = 5, "within a specified class". The audit's E11 scope is exact.
  - S4-C1 level preservation; A5-SELECTION-LIST and RESULT definitions and D-checks (S4 fails D5 and D7; S5 fails D2 and D4); A5-PHYS PM6(6b).
  - BSM-1 label (ii), Q-E (e1), Q-W∞, Q-N1 and Q-N2; LAW-LIFT Q4; QB-3's limitation sentence; the Lean names in E2.
- **Off-`main` references** checked as provenance only, by `git merge-base`: MIX-PHYS `13929ede`, P8 `91165c7b` (#1675, open draft), BSM-2 `0ff05200` (#1677, open draft) and BSB/C-1 `29430f7b` (#1082, closed). None is an ancestor of `main`. The plan uses none as support, apart from the gap at `q = 2^16` that the audit names; finding 6 confirms that a paper witness closes it.
- **Authority quotations.** c.7311091315, c.7310538625, c.7284538982, c.7283687083, c.7280438574, c.7272836483, c.6880247031 and c.7024058669 match in author, time and text.
- **Rules.** The rule list is A5-FEAS's: `R_q` with MS3, X-NL, and S1–S3, with S4 as a level-preserving comparison member (OQ-3). §3 fixes them before Q0. Time-reversibility `RφR = φ⁻¹` checks.
- **F3** is correct and correctly disclosed, not used as a filter. **F2** is correct in its scoped form (finding 3).
- **The §5 X-NL anticipation checks.** The readout bit at `t = 1` is digit 1 of the neighbour XOR, XORed with digit 0 of `x_i(−1)`.
- **Q0–Q6.** Each has positive, negative and inconclusive outcomes as written. The defects are in how §7 consumes them, and in Q5's quantifier (findings 1 and 2).
- **Coordination** with NL-DEPTH (finite depth only), NL-ENERGY (Q3 consumes and does not search), #914 (no P8, no diffusivity, no record formation) and #1216 (no noise classes) holds as stated. EMERGENT-LIN needs the update in findings 5 and 12.

## Required for acceptance

Findings 1–7 must be fixed. Findings 8–13 are nits for the same revision. A delta review of the changed text is enough; the audit needs only the nits in findings 3, 9, 10, 11 and 12.

## Re-review (delta): BS-PLAN.md and BS-AUDIT.md, draft 2

**Scope.** This delta review covers findings 1–13 only, against the draft-2 text and plan §15. The same limits apply as before: read-only, GitHub GET only, hand checks only. The base is unchanged (`29e3f44b`). New owner record read: #1049 c.7311650340 (2026-12-01T12:47:26Z). It says that EMERGENT-LIN executes with H-DITHER provisional, NL-DEPTH executes Stage 1, and the BORN-SEL review continues.

### Verdict: ACCEPT WITH NITS

Every finding is resolved in substance. One defect found in this pass (D-4, a degenerate C1 instance) was already present in draft 1 and was missed by my first review; it is not new to draft 2. The other nits are new. All are text-only, and none blocks the owner's execution decision.

### Findings 1–13, checked

| # | Status | Evidence in draft 2 |
|-|-|-|
| 1 | **Resolved** | See "The positive routes are reachable" below |
| 2 | **Resolved** | (a) DIFFERS (rule 5) catches decided discriminating cells, and Q5 adds DEEP-DEPENDENT. (b) OBSTRUCTS and OBSTRUCTS-removal are gone. (c) §5 and audit F10 disclose the S4-C1 separation. SAME-MEMBERS is removed. SAME-CLASS is kept, marked unreachable on the record "for completeness" (nit D-5) |
| 3 | **Resolved** | Audit F2 is scoped to (G3) and finite counting, citing Prop. 9. M3′ and Q3b ask whether the maximizer of `h̄` over `Inv_⟨φ⟩` is unique, with LIN's known answer (unique at d = 1, not unique at d ≥ 2), and K-R1 re-checks the steps used. The note that Prop. 9's proofs use linear structure is correct |
| 4 | **Resolved** | OBSTRUCTS is removed. Q3 says "no statement about convergence is drawn", and §12 lists non-randomization and obstruction statements as non-goals |
| 5 | **Resolved** | See "H-DEEP" below. Rule 4's sentence names the members, `q = 2ⁿ`, H-DEEP, `𝒟⁺`, the non-degenerate readout laws and the time range. Rule 6 names 𝒞 and excludes gauge-twisted rules. H-DITHER and NL-DEPTH's prior are recorded under §A.46 item 7 (§4, §11) |
| 6 | **Resolved** | K-LIN-2b is now recovery note R-1, outside the VOID set, for `n ≥ 4`. Check: `Q_B = 2·2^{⌈n/2⌉} = 2^{⌈n/2⌉+1}`, nonzero mod `2^n` iff `⌈n/2⌉ + 1 < n`, iff `n ≥ 4`. The failure at n = 2, 3 and the SM:296 coverage at q = 2 with odd L are both stated |
| 7 | **Resolved** | K-½ is LIN at q = 2 with uniform fresh noise at finite time. It matches BSM-1 REPORT:84 (K-½ PASS) and states Q-N1's stationary scope. K-LIN-W (Q2) is added. K-LIN-3′ re-checks a mover density by hand, so it now tests something beyond the lookup |
| 8 | **Resolved** | `D_k` is defined as the actual dependency set, contained in the cone, with the strictness through cancellation stated |
| 9 | **Resolved** | Audit E2 states (⇐) as [K] and (⇒) as [K] plus the orbit-decomposition bridge, which is not in the kernel |
| 10 | **Resolved** | Audit F11 records R1-INF's outstanding delta review. K-R1 re-checks Lemma 1(a), Lemma 2 and Prop. 9 at the steps used |
| 11 | **Resolved** | Audit §7 lists the asymptotic-randomization hits and SC34, and records the Roberts/Vivaldi false positives |
| 12 | **Resolved** | `writer-born` remains the recorded writer of the paused work, and isolation is what removes the conflict (audit §2, OQ-5). EMERGENT-LIN (#1698) and NL-DEPTH (#1699, `research/nl-depth-1010-20261201`, present on `origin`) are recorded |
| 13 | **Resolved** | Sizes are unchanged and correct. The `R_q` = S1 duplicate is in K-DEG, and C2 horizons are stated. Q0's scale is defined against §A.29. Item (v) now downgrades. Stages are merged (S2 = CK-1), with 8 paper controls. C2 drops `p = 0` and uses the all-zero deep law for single-`η` statements only |

### The positive routes are reachable (finding 1)

- **Q5.** `λ` is Bernoulli(p) with `0 < p < 1`, and `𝒟⁺` requires full support. The all-zero configuration therefore has weight below 1, and the fixed-point obstruction no longer forces `P_t = δ₀`. SELECTED-ON-𝒟⁺, and through it POS-COND, are reachable in principle.
- **POS routes.**
  - Q3b UNIQUE at d = 3 discriminates, because LIN is NOT-UNIQUE there (Prop. 9(b)).
  - Q4b UNIQUE discriminates, because LIN has at least `q` longest cycles at prime `q`.
  - Q2 FAILS-FOR-SOME is reachable in principle (see D-2 on its wording).
  - POS then still needs each hypothesis to be INDEPENDENTLY-MOTIVATED at Q0. Otherwise the cell drops to POS-COND, which is reachable too.
- **The other labels.** RELOCATES is reachable through Q5, DIFFERS through Q5 DEEP-DEPENDENT or Q3b NOT-UNIQUE at d = 1, and VOID and INCONCLUSIVE trivially.
- **Q1** is correctly a lemma that carries no verdict.

### H-DEEP is physical-first (finding 5)

- **Order.** The physical property comes first: sub-resolution digits carry no information about the resolved digit, are uncorrelated, and exclude no value. The form `𝒟⁺` follows.
- **Support levels.** Mathematical CONSISTENT; physical NONE, with the circularity of the only candidate mechanism stated; empirical NONE.
- **Dependents.** Q5's labels, and through them POS-COND and RELOCATES, which name it.
- **Necessity.** Every Q5 label is also stated for each single `η`, which challenges the hypothesis.
- **H-RES** is now a criterion on the claim, correctly marked as resting on nothing.

### New nits (text-only)

- **D-1 (low). Q3 label comparison.** GIBBS-UNIQUE-TO-r is now SELECTS (H-P). LIN at d = 3 has no conserved density at any range (ENERGY-INV T2), so it is GIBBS-UNIQUE at every range. The members are GIBBS-UNIQUE only to their window range (E11). Compared as label strings, Q6 could mark the cells DISCRIMINATES and open a spurious POS route ("selects law Y, which the exact linear rule does not select"). Both select `β_A` within range-r interactions. Fix: compare at the common range `r`.
- **D-1, direction check.** The direction is right. By Kari–Taati Theorem 41, an invariant Gibbs measure of an interaction implies that the interaction is conserved. So "no non-trivial conserved density of range ≤ r" gives "the only invariant translation-invariant Gibbs law of an interaction of range ≤ r is `β_A`".
- **D-2 (low). Q2 wording.** FAILS-FOR-SOME fixes the dynamics' conditional predictions on one triple. It does not select a probability law on the carrier. Mapping it to "SELECTS (predictive)" and then to POS's sentence "selects law Y" overstates it. Give Q2 its own POS sentence ("fixes the conditional prediction on (k, W′, W) for every invariant law") or a separate label.
- **D-3 (nit). Q5 label overlap.** A `P_t` independent of both `λ` and `η` satisfies both CLOSED and SELECTED-ON-𝒟⁺. State the precedence: SELECTED first, or CLOSED requires dependence on `λ`.
- **D-4 (low; present since draft 1 and missed in my first review). Degenerate C1 instance.** In C1's instance d = 3, L = 2, q = 2, each of the three distinct neighbours is read twice (multiset convention), so:
  - LIN: `F = 2(a + b + c) ≡ 0`, which gives `x(t+1) = x(t−1)`;
  - S3: `2·#ones ≡ 0`, the same;
  - S4: `e₂` of `{a, a, b, b, c, c} ≡ a + b + c (mod 2)`, which is linear.

  Either add these to K-DEG as degenerate instances, or drop them from that instance. The LIN comparison there is otherwise a trivial map. (The same mechanism made Q2R vacuous in NL-ENERGY.)
- **D-5 (nit). Unscored premises and a dead rule.**
  - Q0's scored list does not name posit (iv) or the Gibbs restriction, yet the POS routes through Q3, Q3b and Q4b rest on them. Name them as Q0 items.
  - SAME-CLASS stays as a rule that cannot fire. This is acceptable as disclosed; deleting it would be cleaner.
