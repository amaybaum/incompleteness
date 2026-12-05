# Independent reviews of SUBSTATE-1

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** None.

**Normalizations.** None. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `778aff64`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 17:01 UTC.

**Review of the SUBSTATE-1 plan, rev 0** (`778aff64`, PR #1684; files PLAN.md and EVIDENCE.md under `verification/programmes/substratum/substate1-1014-20261130/`). The review was read-only: no file, git or GitHub writes.

**Verdict: REVISE**

The plan respects the owner's scope: it reopens neither A1 nor E3 and adopts nothing. Its citations are almost all accurate. But it does not yet work as a decision procedure:
- The detector's definitions misfire on the plan's own negative controls and candidates.
- The outcome ladder has a near-automatic label (L3) and a label that cannot be reached (L2).
- Several "preserved results" and predictions do not hold as stated.
- One control is vacuous.

**What checks out**
- **Main:** lines 42, 46, 48, 62, 226 (`ln|C_V| ~ 10^183`), 570, 608, 714 and 738 ((xv) is inside that line) all say what the plan claims. Line 760 says "any partition V of bounded coupling-graph diameter".
- **GR:** lines 58, 88, 90, 98, 112–130, 132/138 ((D1)–(D5), "any cardinality") and 150 all match. Line 589 matches loosely.
- **SM:** lines 122, 124 and 150 match.
- **Substratum:** Substratum.md:82 and :268 match. Sub:92 at `feca0cd4` is the verbatim A1 text, and `feca0cd4` is an ancestor of `dac20314`.
- **Finiteness.lean:** the names and line numbers (66, 83, 104, 134) are exact.
- **X-71** (PREREG.md:296 and LEDGER.md:173) says what the plan claims.
- **Owner records:**
  - #1014 c.7285203480 matches the quoted scope.
  - Decision N's text (#1245 c.7276768866) matches PLAN §1.
  - #914 c.7282543616 contains "E3-ADM | Remain closed under decision N".
- **C-XOR and C-TOG** match the off-`main` probe at `be62a24c` (`boundary_controls_probe.py`):
  - C-XOR: hidden bits = horizon+1, and 2^(n+1) equiprobable records give H = n+1 bits.
  - C-TOG: Γ₁ = all ½ and Γ₂ = I.

**Required items**

**R1. E3-REOPEN (c) flags a negative control and a candidate; A1-RESTORE misses finite-support laws** (PLAN §4 l.148, §7 C-NEG l.199, H-DEC l.107).
- **False positive.** Clause (c), "supplies … probability law restricting fundamental configurations", reads on Theorem 24(iii)'s "normalized state or law" (Main:62) and on H-DEC's "normalized prior". So C-NEG's known answer "not flagged" is not secured, and H-DEC trips (c) by its own definition.
- **False negative.** A "normalized prior" supported on finitely many deep configurations, or only on periodic configurations, restores A1 in effect. Yet a witness model with |S| infinite exists, so T-MOD passes it, and (a)–(d) do not catch it.
- **Fix:**
  - Scope (c) to "a law or criterion whose role is to bound the count or entropy of fundamental configurations of a region (an E3 reading, or decision N's open admissibility problem)".
  - Exempt a normalized law that enters only as the hypothesis of a named result: (D5), or Theorem 24(iii).
  - Add A1-RESTORE (e): "C, or a law C selects, has finite support on S or on any sector beyond V∪B."
  - Add a disguised finite-support prior to C-A1d.

**R2. A1-RESTORE (b) flags Σ-Z itself** (l.140–141). "A finite bound on the configuration space of … any sector other than one observer's V and collar B" is met by every single site of Σ-Z (finite alphabet per site) and by H-OBND's "finite-alphabet links". Fix: define "sector" as an infinite set of sites, or the hidden complement as a whole. State explicitly that per-site and per-link alphabet bounds are not flagged. Add Σ-Z's per-site alphabet to C-NEG.

**R3. H-count's finite-total clause: (a) conflicts with (d), C-NEG's second item is ambiguous, and Q1 silently imports A1** (l.139, 143, 167, 199).
- **(a) conflicts with (d).** L ∧ H-count ⊢ |S| < ∞, so (a) flags H-count as GR states it, whatever (d)'s "beyond the result that names it" intends.
- **C-NEG is ambiguous.** C-NEG cites "GR's one-mode-per-area hypothesis at its existing status". If that means H-count (GR:58/88, "including finiteness of the total system"), its known answer is wrong.
- **Q1 imports A1.** Q1 requires "GR's named conditions where K2 is claimed". Those include H-count's finite-total clause, so for the K2 consumers (T_cl, the gap equation GR:150) Q1 cannot hold with |S| infinite unless Q-HC succeeds.
- **Fix:**
  - (i) State that C-NEG's item is GR:90's one-mode-per-area counting clause, detached from H-count's finite-total clause.
  - (ii) Make (d) decidable: "the finite-total clause is used as a premise of any result other than GR:58's own conclusion, or is stated without GR:58's scope". Add a control "H-count as stated at GR:58" with a preregistered answer (A1-RESTORE by (a); not a candidate).
  - (iii) In Q1, write "GR's named conditions with the finite-total clause replaced by Q-HC's collar clause". Make the K2 consumers' Q2 labels conditional on the Q-HC answer.

**R4. E3-REOPEN (a)/(e) cannot be decided on paper, and a derived E3 reading is not guarded** (l.146, 150, 152).
- **The answer to the K3 question.** (a) is limited to premises, so deriving K3 (an MI ≤ |∂V| bound) is consistent with it.
- **(e) depends on intent.** H-BW's per-link b is a per-boundary-element coefficient, and the dossier says it is chosen to make the K3 bound finite (l.94–97, 100). Whether H-BW trips (e) therefore turns on intent ("chosen for area scaling").
- **GR:90's count is also exposed.** GR:90's N = A/ε² arguably "bounds … count at order its boundary area" under (a).
- **No guard on derived E3 readings.** Nothing stops a candidate from deriving a bulk-region count or entropy bound of order the area. That would be an attempt to justify E3, which decision N leaves "an open scientific problem" and the owner says not to investigate.
- **Fix:**
  - Make (a)/(e) structural. Flag a posited bound on a region's bulk count or entropy as a function of its boundary measure. Do not flag a local per-link or per-site property that can be stated on one link independently of region geometry.
  - State that K2 (a boundary-mode count, at GR's existing hypothesis status) and K3 (mutual information) are not E3 readings.
  - Add: "a derived bulk-region count or entropy bound of order the area is recorded as E3-ADJ, not pursued, and put to the owner".
  - Add H-BW-type local bandwidth as a borderline control with a preregistered answer.

**R5. The detector needs explicit outcomes** (l.156–160).
- **T-MOD is only semi-decidable.** A witness decides "unflagged". The flag needs a proof that cardinality is the obstruction, which is just (a). "No witness found, no proof" has no outcome.
- **T-MOD over-flags.** Requiring witnesses in both Σ-Z and Σ-C flags a candidate valid only in Σ-Z, although |S| is uncountable there.
- **Fix:**
  - Give T-MOD three outcomes (witness / proved obstruction / undetermined), and route "undetermined" to an L5 item, not to scoring.
  - Require one infinite-|S| witness for the A1 test, and leave class coverage to Q1 and L3.
  - Give T-TXT a match criterion: which clause overlaps flag.

**R6. The outcome ladder** (§6 l.180–187).
- **L3 is near-automatic and skips rejection.** K1 holds for every candidate by ledger (xv) in L (see R10), so any unflagged candidate with a Σ-Z witness "holds Q1 for a named subset". L3 also lacks L2's "no rejection criterion met". Fix: require at least one capacity or consumer not already delivered by L at the pin (K2, K3, Q-HC, or a Q2 label that moves), plus no rejection criterion met.
- **L2 is unreachable as written.** Consumers scoped to finite representatives (recurrence, Main:62) can only be "not applicable" or "fails", and L2 admits neither. Fix: admit "not applicable" where a consumer's finite-representative scope is unchanged.
- **Undefined terms.** Define "candidate" to include scored combinations. Say whether Σ-H is required. Define "verified independent prediction" (see R7).
- **First match hides no-go results.** With a single first-match label, a scoped no-go (L4) for one candidate is hidden by another candidate's L3. Fix: give one label per candidate or combination, plus a unit summary. §5 already says status is separate per candidate.

**R7. The tentative independent predictions restate the candidates' definitions or existing results, contrary to §A.29** (l.83–85, 98–100, 114–115, 127).
- H-OBND: record inflow scaling with |∂V| follows from a finite collar of finite-alphabet links by data processing.
- H-BW: an entropy rate ≤ b·|∂V| is the definition summed over links.
- H-DEC: β invariance under deep-sector enlargement is the "no energy-dependent multiplicity" clause plus Theorem 24(iii).
- H-ACC: none.
- **Fix:** state now, before the CK-1 freeze, a non-restatement test. For example: the prediction concerns a quantity that appears neither in the candidate's definition nor in K1–K4, and is not derivable from them by data processing or monotonicity alone. State in the plan that L2 is otherwise expected to be unreachable.

**R8. §A.29's physical-first requirements: physical motivation, a "most basic" criterion fixed in advance, and distinct content.**
- **Motivations cite need, not observation.** Each motivation is a textual or consumer-need argument: "Main §4.6 already reads…", "GR:98 … leaves q free", "the Corollary already holds…", "CAP-PHYS A4: only consumers 6 to 8…". §A.29 rejects "the framework needs this" as a motivation.
- **No "most basic" criterion.** None is stated for choosing between surviving candidates.
- **H-OBND and H-BW overlap.** "Bits per tick per link" (l.92) is undefined. If it is combinatorial (the interface factors through 2^b values per link), then H-OBND ≈ H-OBS ∧ H-BW with b = log₂ of the link alphabet. If it is information-theoretic, it needs a law, which runs into R1(c) and H-µ.
- **Fix:**
  - Give each candidate an observational motivation: locality and finite signal speed, finite interaction channel capacity, causal isolation or cluster decomposition, finite observer lifetime. Do not use Bekenstein or Bremermann (E3-REOPEN (d), AMB-Q).
  - Fix a weaker-is-preferred ordering in advance.
  - Define "bits" combinatorially, and either merge H-OBND into H-OBS + H-BW or state the content that separates them.

**R9. Rejection criteria that always fire or never fire.**
- **H-BW "b is adjustable to any σ" (l.102) always fires.** b is a free parameter, as σ is in GR:98. Replace it with "the prediction holds for every b, including b = ∞" or "is consistent with every outcome".
- **H-BW's C-LEAK criterion (l.104) cannot fire.** A combinatorial H-BW excludes single-tick C-LEAK by definition.
- **The real leakage risk is accumulation.** At fixed b, a continuum collar mode reaches per-mode entropy up to b·t, which is unbounded over time. So "K2 finite σ in Σ-C" (l.96) is not implied by H-BW alone. Fix: add a C-LEAK accumulation variant, with known answer min(b·t, log|mode alphabet|), unbounded for a continuum mode. Fix C-LEAK's law (Haar). Move "K3 with log₂ q replaced by b" from "preserved" to a Q1 question.
- **H-DEC (a) "prior unnormalizable" (l.117) is vacuous:** normalization is part of H-DEC's definition. Recast it as a check on the witness model.

**R10. K1 is trivial or duplicates CAP-PHYS** (§2 K1, l.60; H-OBND l.82, 88).
- With (xv) in L, K1 holds for every candidate, so Q1 for K1 and H-OBND's criterion "a Σ-C model … has K-IND fail" cannot fire.
- Deriving K-IND from a candidate instead is CAP-PHYS's question, which §1 says is not duplicated.
- In Σ-C, V's own sites carry continuum states, so 𝒞_V needs a definition, such as the observer's finite partition.
- **Fix:** keep (xv) in L, score K1 as consistency only, define 𝒞_V in Σ-C, and drop the K-IND rejection clause and C-CAP (or justify keeping them).

**R11. The "preserved results" in Σ-C use finite-scope results outside their scope**, which is T-DEP's own target (H-OBND l.82, H-DEC l.110–112).
- The Boundary-only Lemma (GR:112) is stated "on a finite product … uniform hidden prior".
- Its extension to any cardinality (GR:132) needs (D4) finite alphabets on V∪B_n and (D5) a uniform law on 𝒞_{B_n}. Both fail for a continuum per-site carrier, except that a Haar measure can stand in for the uniform law in (D5).
- **Fix:** pre-label these results "needs new proof" in Σ-C, naming (D4)/(D5) as the steps to recover. List them as preserved only in Σ-Z and Σ-H.

**R12. The split with GRAV-PHYS is not clean** (§1 l.36–38, Q-HC l.172, H-DEC l.114).
- The G3 plan at `31c181ff` (PLAN.md:96–99) classifies β_E = ∂s_H/∂E, T_cl and s_H = σA/ε² as 𝓘2, because they use the first law and ε.
- Q-HC asks for "P(i) and β_E", and H-DEC's prediction is about β_E.
- **Fix:** state Q-HC and the prediction for an abstract conserved shell with β = s_H′(E), without the first-law identification or a value for ε. Pre-mark T_cl and gap-equation entries IMP-𝓘2. Give an open-ended "no energy dependence from the deep sector" no first-law meaning, and note that GR:58's "by the choice of energy zero, no energy" sub-clause belongs to GRAV-PHYS.

**R13. Q-HC ignores an existing open row and a known obstruction** (§A.19; l.66–67, 172).
- In the coupled case ("influences the collar only through the causal cone", l.108), Q-HC is A1-EXIT row X-71: the C1 coupled shell law is open under owner safeguard 3.
- The ledger records "No normalized invariant shell law for some coupled bijections (P7B 6.3 (ii))".
- **Fix:** cite X-71 and C1, add P7B 6.3(ii) as a countercontrol for Q-HC, and state whether Q-HC's coupled branch is in scope or limited to the decoupled branch.

**R14. Controls with wrong or vacuous known answers** (§7).
- **C-AREA is vacuous** (l.204). For the wave map, the state is (x(t−1), x(t)). The uniform law on (ℤ/q)^{2L} is a product law, so I(V;V^c) = 0 exactly. "Holds" is then trivial, and "the bound grows with q" only repeats the formula. Replace with:
  - a positive-MI case with a value known by hand (for example, uniform on configurations of fixed global parity, q = 2: I = 1 bit);
  - a countercontrol that violates the spatial Markov step (for example, a law that copies V° into V^c: I = |V°| log₂ q > |∂V| log₂ q).
- **C-CAP's known answer is misstated** (l.205). CAP-PHYS REPORT.md:229–231 gives C-2 "K-IND no" and C-4 "K-IND yes at each moment; U-T no". The plan collapses this to "K-IND no; U-T no". Correct it, or drop C-CAP under R10. Either way, mark its answers as re-derived at CK-2, not taken from off-`main`.

**R15. #1014's actual question is about #1009's proposed carrier** (#1014 body, item 1). EVIDENCE §3 records #1009 as "not read; not used", and the plan substitutes a generic Σ-C. Fix: either obtain `85c20ea4` through the API at CK-1 and make its carrier a named Σ-C instance, or state in §2 and in the verdict template that the #1009-specific question stays open.

**Nits**
- N1. l.108 "(Theorem 24(iii); Main:62)": Theorem 24(iii) is Substratum's (see Sub:268). Cite it there; Main:62 states the content without the name.
- N2. l.80 "Main §4.6 already reads V as such a region" overstates. Main:760 restricts one theorem to V of bounded diameter.
- N3. EVIDENCE §2's Finiteness.lean row is never used in the PLAN. Use `modes_must_be_finite` as C-LEAK's kernel anchor, or drop the row.
- N4. EVIDENCE §4's CAP-PHYS quote lacks its record. It is #914 c.7280802292, owner text 2026-11-30T14:04:20Z (§A.42 item 7).
- N5. CK-0 "plan frozen" is a §A.50 item 5 act. Say it is made under the owner's approval.
- N6. H-ACC's rejection (b) ("only the restatement …") is not decidable. Fold it into R7's test.
- N7. "Every combination of candidates scored together" (l.136): name the combinations, probably only H-DEC+H-BW for Q-HC.
- N8. "Consumers 6 to 8" (l.124–130) is CAP-PHYS's off-`main` numbering. Name them by Main line (Main:115/139/145, :652, …), re-derived at CK-1.
- N9. C-XOR: the "q" in "q = n+1" is the number of hidden bits, not an alphabet size. Rename it, and state that the record length is n+1 at horizon n.
- N10. State that E3-ADJ hits are not excluded from scoring; line 238 omits them.
- N11. Line 241 forbids raising any label after CK-3. Allow a correction of a recorded scoring error, with its evidence, or say explicitly that none is allowed.

**Coordination and scope**
- No closed item is reopened: E3, E3-ADM, U-O and A1 stay closed, and no diffusivity work is included. This depends on R1/R4's E3-ADJ wording for derived E3 readings.
- The overlap with FACT-PHYS (H-OBS) is acceptable only after R8.
- With CAP-PHYS, there is duplication risk only if K1 is derived (R10).
- The GRAV-PHYS seam needs R12.

**§A.42 item 8**
- Classifications are correct for Sub:92 at `feca0cd4` and the A1 retirement commits (both support on `main`), and for #1016, FACT-PHYS, MIX-PHYS and G3 (provenance).
- Exceptions: C-CAP's known answers and H-ACC's "only consumers 6 to 8" currently use CAP-PHYS content as stated fact. Mark both "re-derived at CK-1/CK-2" (R14, N8).
- Decision N, as quoted, matches #1245 c.7276768866.

**Proportionality (§A.41)**
These cuts lose no decision and would bring the plan to roughly 200 lines:
- Drop A1-EQUIV: it drives no label.
- Drop C-TOG: no question uses Γ.
- Drop C-CAP if R10 is adopted.
- Merge §8's CIRC-A1 and CIRC-E3/IMP-HOLO into §4's T-DEP and E3-REOPEN (d).
- Merge H-OBND into H-BW plus a citation of H-OBS (R8).

***

## 2. Delta check: plan rev1 at `35d6e4ad`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 17:09 UTC.

**Delta check of SUBSTATE-1 plan rev1** (`35d6e4ad` against `778aff64`, PR #1684). Read-only. I quoted the owner guidance as recorded at #914 c.7285742085 (`amaybaum`, 2026-11-30T17:06:57Z).

**Verdict: REVISE**

Rev1 deals with most of rev0's items soundly: sector definition, (d)/C-HC, K1 consistency-only, the (D4)/(D5) pre-labels, the 𝓘2 split, C-AREA±, the C-CAP drop, and per-candidate labels. But three new problems decide the verdict:
- The #1009 directory, #1016's probe and an earlier SUBSTATE-1 lane are all on `main` at the pin, and the plan treats them as off-`main` or does not mention them.
- H-BW's tentative prediction is already proved on `main`, partly in the kernel. Its rejection criterion (a) fires on every model, so H-BW is rejected before it is scored.
- One C-A1d known answer is wrong as stated, so the run would be VOID at CK-2.

**Answers to the six points**

1. **P7B reading: correct in substance, overstated in two places.**
   - P7B's Theorem (P7-BOUNDARY-COUNT.md:205–223) does prove the decoupled shell weights for a deep sector of any cardinality.
   - Overstatement 1: the result is conditional on posited H2 and H4, so "already answered on `main`" (PLAN l.198) should read "proved conditionally".
   - Overstatement 2: the abstract-shell parts (items 1–2, via 6.1–6.3) need H1, H2, H4, decoupling, H8 and H9. They do not need "H1–H14"; H6 and H7 enter only for the area form and the calibration.
   - Replacing H2 alone is not enough in Σ-C. P7B also uses finiteness through three more steps:
     - the counting factor #_{P_E} in H4;
     - the permutation ψ of the finite set P_E (6.3 invariance);
     - Z < ∞.
   - In a continuum carrier an energy level set has Haar measure zero. So Q-HC needs a shell measure obtained by disintegration, and dynamics that preserve it.
   - P7B 6.4 states that selecting such a law "is a posit of the same kind". Haar measure in place of counting is therefore a measure-selection hypothesis. It must be named and given a §A.29 dossier, not slipped in as a substitution.
   - H4 includes "deep coordinate of zero energy", but PLAN §1 (l.36) assigns the energy-zero sub-clause to GRAV-PHYS. H-DEC's "this is P7B's H4" (l.117) re-imports it.

2. **#1009 carrier, and C-1009p / C-1009R.**
   - The carrier reading matches `verification/programmes/substratum/continuous-substates/README.md`, which is on `main` at `dac20314` (l.49–56: wave map, R/Z and Z_p, Haar measure, integer form, two cells).
   - C-1009R is correct: README finding 1 gives Γ_t uniform for every t ≥ 1 for the single-site u(0).
   - C-1009p's Γ_{ord(F mod p)} = I is correct (README l.116–121).
   - C-1009p's "b = log₂ p" is wrong under H-BW's own definition (l.92–95). Each site's update depends on its neighbours' full Z_p values, so b = ∞ for every link. What factors is the dynamics, onto (Z/p)^{2L}, and the readout; no link factors.
   - Consequence: C-1009p, run against the detector's own definitions, contradicts its stated answer. Under §6 that makes the unit VOID.

3. **The detector.** It no longer misfires on C-NEG (xv), on Theorem 24(iii) or on Σ-Z's per-site alphabet. C-HC = (a) is consistent with (d). Two defects remain:
   - **C-A1d's periodic-support case** (l.243). "Supported on periodic configurations only" is countably infinite unless one period is fixed. (e) "finite support" does not catch it, so the stated known answer "(e)" fails and the unit is VOID.
     Fix: extend (e) to "support contained in a union of finite invariant sets (every orbit in the support finite)", which is P7B Open question 1's orbit-finiteness point, or fix the period in the control.
   - **The E3-REOPEN not-flagged list names controls** ("K2 at GR:90's existing status", l.161). C-NEG's GR:90 item then reproduces its answer by listing, which the Code Review Rules call a vacuous control, and (e) "per-area coefficient κ for area scaling" still reads on ε².
     Fix: make (e) structural, flagging a coefficient posited only to scale a bulk region bound. Then C-NEG's answer follows from the rule.

4. **The outcome labels.**
   - The ladder is exhaustive (INCONCLUSIVE catches the rest), with no fall-through.
   - EXCLUDED, GUARD-UNDETERMINED and NO-GO are reachable.
   - COEXIST is unreachable for every candidate: H-DEC and H-ACC have no prediction, and H-BW's prediction is already on `main` (point 5).
   - REJECTED fires automatically for H-BW (point 5).
   - PARTIAL is mostly non-automatic, but two gaps remain:
     - "A Q2 label that moves" (l.222) has no direction, so a downgrade to "fails" would satisfy it;
     - "otherwise as COEXIST short of it" does not say which COEXIST conditions still apply.
   - It is not stated whether H-BW + H-DEC is scored when H-BW alone is REJECTED.

5. **H-BW.**
   - **Definition.** Sound as a combinatorial factoring; it is compatible with bijectivity through skew products. But the link direction is undefined: deep→B only, or also B→V? And the definition does not bound collar-mode entropy in Σ-C, because collar sites stay continuum.
   - **Prediction.** It is a restatement and is already on `main`. A finite closed quotient of a bijection is a permutation of a finite set, so it has finite order and readouts through it return exactly. The P-indivisibility step is kernel-checked in `OIBridge/ObservableFactorRecurrence.lean`, which is carrier-independent and itself labelled SUBSTATE-1. The README's "Reading" (l.124ff) states the condition π∘T^L = π, and ROOTED-INF covers the same ground. The prediction never uses b. It fails the plan's own non-restatement test.
   - **Rejection (a).** It always fires. The capacities H-BW claims, K1 (by (xv)) and K4, hold at b = ∞, and the prediction holds at b = ∞ in the p-adic wave map (point 2).
   - **Motivation.** "Quantized charges and quanta" is an ambient quantum import (AMB-Q) used to motivate a substratum posit in a framework that derives QM. Label it as such, or replace it.

6. **Length.** PLAN is 322 lines against about 220. The cuts are listed under R7.

**Owner check: are finite observational capacity, finite boundary entropy and total microscopic cardinality kept distinct?** Not everywhere. One quantity stands in for another at:
- **K2 row** (l.64). Boundary entropy is defined through per-mode cardinality (σ ≤ ln q), which is infinite in Σ-C. Define K2 as finite boundary entropy N_modes·σ, with σ ≤ ln q as the Σ-Z instance only.
- **C-LEAK-acc's kernel anchor** (l.254). `modes_must_be_finite` says infinitely many finite-setting modes give an infinite 𝒞_V. That is mode count against observational capacity, not per-mode entropy accumulation. Drop the anchor.
- **C-1009p "b = log₂ p"**. A readout alphabet (observational capacity) stands in for link bandwidth (boundary transfer).
- **Q-HC Σ-C** (l.200). It replaces H2, a boundary-configuration cardinality, by Haar measure without saying which quantity the result needs: finite Z (normalizability) and a boundary entropy profile, not finite boundary cardinality.
- **A1-RESTORE (e)**. Support finiteness of a law is a separate quantity from |S|. Name it "effective (support) finiteness" so it is not read as total cardinality.
- **H-BW's preserved list** (l.102). It lists K1, but K1 is observational capacity delivered by (xv), not by H-BW.
- **Distinct as required:** K1's 𝒞_V-as-partition definition (l.56), T-MOD's |S| test, decision N's conflict (recorded only) and the labels.

**Required items**

**R1. §A.19: the existing on-`main` records were not found.** At the pin, `main` already holds:
- `verification/programmes/substratum/continuous-substates/`, with #1009's README, BOUNDARY-CONTROLS.md (#1016's "SUBSTATE-1 E-lane", parent #1014) and its probe, whose blob differs from `be62a24c`;
- `substate1-20261130/` (ROOTED-INF, #1007, preserved under §A.46 item 8);
- `OIBridge/ObservableFactorRecurrence.lean` and `ObservableMeasureReturn.lean`.

Fix:
- Reclassify #1009 and #1016 in EVIDENCE §3 as content on `main`, citing the `main` paths.
- Note the README's own warning that its paper proofs are not independently reviewed on `main` (§A.46 item 7).
- Add these records to §1 "Not duplicated".
- Consider placing the unit beside its programme (§A.36).
- Following the owner's "reuse rather than rederive", cite P7B nodes 5 and 6.3(ii) and #1016's probe from `main` instead of re-deriving them (C-P7B5, C-P7B6, C-DEC, C-XOR).

**R2. H-BW: replace or cut.** Its prediction is a known result (point 5), and criterion (a) fires on every model.
- If it is kept: limit (a) to the capacities H-BW is claimed to supply (K2 in Σ-C, K3 outside the uniform class). Find a prediction that depends on b, or record "none". Define the link direction. Label the quantization motivation AMB-Q.
- Otherwise: drop H-BW and keep only its role inside Q-HC.

**R3. Fix C-1009p's b** to b = ∞ (no factoring at the links; a finite factor of the dynamics), or delete the b column.

**R4. Fix C-A1d's periodic-support case and (e)'s scope** (point 3).

**R5. Q-HC in Σ-C.**
- Name the Haar shell-measure selection as a hypothesis with its dossier.
- List the replacements needed: H2, #_{P_E} in H4, ψ, Z < ∞, and the disintegration of the shell measure.
- Restate the abstract shell on V∪B energy, so that the deep energy-zero choice (GRAV-PHYS) is not used. Correct "H1–H14" (l.198).
- Cite the restricted Haar-stationarity obstruction (`yangmills-substate-bridge.md`, on `main`) as a bearing record.

**R6. The three quantities.** Fix every site listed in the owner check above.

**R7. Align with the owner's continuum narrowing and cut length.**
- Make Σ-Z and Σ-H cited baselines (P7B, GR:132) rather than scored classes, and drop "Σ-Z required for COEXIST" (l.53, 221).
- Give PARTIAL's "moves" a direction (upward only), and define "short of it".
- Cuts that change no decision:
  - re-derived controls that reuse on-`main` results (R1);
  - H-BW, or its dossier (R2);
  - the E3-REOPEN not-flagged list, once (e) is structural;
  - OQ-5 and OQ-6;
  - EVIDENCE §6 can carry the change map alone.

  These should reach about 220 lines.

**Nits**
- N1. H-DEC (c)'s "C1 fails" collides with the "C1 coupled shell law" name; rename it.
- N2. State whether H-BW + H-DEC is scored when H-BW alone is REJECTED.
- N3. "Answered" for P7B should read "proved conditionally on posited H2 and H4".

***

## 3. Final check: plan rev2 at `be2ef8e2`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:16 UTC.

**Final check of SUBSTATE-1 plan rev2** (`be2ef8e2` against `35d6e4ad`, PR #1684). Read-only. The owner decision is at #1014 c.7285847546 (`amaybaum`, 2026-11-30T17:10:55Z); I read it by GET and it matches PLAN §0.

**Verdict: ACCEPT-WITH-NITS**

Nothing blocks. N1–N3 should be applied before CK-0, because each would otherwise void a run or make PARTIAL trivial. They are one-line fixes and need no further review cycle. N4–N8 can be applied at CK-1.

**1. R1–R7 and N1–N3 from the last review: all resolved.**
- R1: the on-`main` records are cited and reused, C-REPLAY replaces the re-derived controls, and the README's warning is carried into §2.
- R2: H-BW is dropped.
- R3: there is no b column, and the (Z/p)^{2L} factor is stated.
- R4: (e) is in orbit-finiteness form. The C-A1d case "periodic configurations of unbounded period" now falls under it, given a translation-commuting φ.
- R5: the shell measure is a disintegration with replacements (i)–(v), on the V∪B energy, with the deep energy zero removed and assigned to GRAV-PHYS.
- R6: the owner's table is in §1, QTY-SUBST is defined, and the anchor is dropped.
- R7: Σ-Z and Σ-H are baselines, and PARTIAL counts upward moves only.
- N1–N3: done.

**2. The owner decision.** It is applied as stated:
- the three-quantity table is in §1, and the no-substitution rule plus the readout-versus-bandwidth sentence are quoted;
- H-BW is dropped, existing proofs are reused, and energy-reference selection sits with GRAV-PHYS (§2, IMP-𝓘2);
- R-σ (GR:98 plus the standard Shannon bound) is the only relation the plan cites;
- C-QS has non-vacuous cases and a VOID consequence.

Tagging has small gaps (N5, N6), and one step needs a relation the plan does not cite (N2).

**3. HS-1 to HS-4.** They follow the owner's four questions. The shell law is correctly a disintegration of Haar measure on the carrier, not Haar measure on the level set (l.119–123). W1 and W2 are named. Rejection (c) quotes the owner. One small gap is N7.

**4. New defects found (the nits)**

- **N1. C-REPARAM's known answer is off by the normalization** (l.275). With normalized Haar measure dθ/2π and e = 1 − cos θ, the density is Ω(E) = 1/(π√(E(2−E))). The stated 2/√(E(2−E)) is the density for unnormalized dθ, total mass 2π. At CK-2 this control would fail and the unit would be VOID.
  - Fix: state the normalized value.
  - Also say which variable the slope shift is in. In E it is −g″/g′. In E′ the slope becomes (β − g″/g′)/g′.

- **N2. K3 in Σ-C is ill-posed and can make PARTIAL trivial** (l.223, 240).
  - If V means the finite readout, then I(V;V^c) ≤ H(π_V) ≤ log|𝒞_V|. K3 is then "yes" at once, which would count as an upward item. That bound is a valid relation the plan does not cite, so QTY-SUBST could also flag it.
  - If V means the continuum carrier, the shell constraint e_V + e_B = E can make the mutual information infinite.
  - Fix:
    - state K3 for V's carrier under λ_E ⊗ ν;
    - cite the readout bound as relation R-H;
    - exclude a K3 "yes" obtained through R-H from the upward items.

- **N3. Hidden unequal-mass assumption** (l.121, "counting measure on 𝒞_V"). In Σ-C, V's carrier is a continuum. The cell weights are the π_V-push-forward of Haar measure. They equal counting measure only if every cell has equal Haar mass, which is an unstated condition. This puts an O-quantity in place of a measure.
  - Fix: write "μ = Haar on the carrier of V∪B; cell weights = (π_V)_*μ". Include "counting" only if equal cell mass is proved or stated as a condition.

- **N4. H-HAAR-SHELL rejection (a) is ambiguous** (l.150). Reparametrizing e monotonically keeps the level sets, so λ_E and the cell weights do not change, and (a) never fires. Changing the energy function belongs to GRAV-PHYS, and the slope β depends on it in any formalism, so if (a) covers the slope it always fires.
  - Fix: (a) fires only if the weights on a fixed level set depend on a choice that the hypothesis leaves free and GRAV-PHYS does not own. Treat the slope's dependence on e as IMP-𝓘2. Freeze this at CK-1.

- **N5. The Leakage question and C-LEAK are tagged O** (l.224, 271–272). #1014 item 2 asks about per-mode entropy, which is B. "k bits under Haar" is an entropy under a law; its equality with log₂ of the cell count is R-σ with equality, used in Σ-C, where §1 says R-σ is used only in Σ-Z.
  - Fix: tag both B. Either state the answer as "Shannon entropy under Haar = k bits", or extend R-σ's stated use.

- **N6. GR:132 is tagged inconsistently.** It is listed as a consumer under K2 (B, l.83), while H-DEC (l.111) and EVIDENCE §2 tag it O. Pick one; O fits, since it concerns visible transition data. The untagged E3-REOPEN clause (d) should also get a tag.

- **N7. HS-2 skips the owner's literal question.** The owner asked "whether the relevant energy shell actually admits the required group structure and normalized Haar measure". Add it as part (0) of HS-2, expected "generally no" per l.119, so its status is recorded before the disintegration route.

- **N8. C-REPLAY's Σ-C(p) claim goes beyond the probe.** The claim Γ_{ord(F mod p)} = I is checked by `wave_torus_probe.py` only on (Z/8)^6 with p = 2 and L = 3. State that scope, or mark general p as cited from the README, where it is a bearing record only.

**Length.** PLAN is 334 lines (rev1: 322; the target was about 220). Most of the growth is the owner's own table and the HS questions. The owner asked for no further planning expansion, so I do not request a cut cycle.

***

## 4. Targeted confirmation: amendment A1 at `9aaf632d`. Verdict: CONFIRMED-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:52 UTC.

**Targeted confirmation of SUBSTATE-1 amendment A1** (`9aaf632d`, `amendments/A1-CK1-CORRECTIONS.md`). Read-only, by a non-author. The owner decision is at #1014 c.7286914189 (`amaybaum`, 2026-11-30T17:50:02Z); I read it by GET. It approves both corrections "provided neither changes the substantive scientific criteria", and the amendment quotes it accurately.

**Verdict: CONFIRMED-WITH-NITS**

**1. C-A1d item 3.**
- **The reading is what H-DEC requires.** H-DEC as frozen (PLAN §4 at `3c1cc1be`, l.114) requires "a ν-preserving measurable bijection of the deep sector". A deep law in H-DEC's role must therefore be invariant.
- **The proof is correct.**
  - "A law on finitely many configurations" means ν(F) = 1 for some finite F. So ν is purely atomic with finitely many atoms.
  - Because χ is a bijection, ν({χx}) = ν(χ⁻¹{χx}) = ν({x}). Every point of the orbit of an atom x then has mass ν({x}) > 0.
  - Only finitely many points have positive mass, so every orbit through the support is finite, and the support lies in a union of finite χ-invariant sets.
  - H-DEC's dynamics is a product, so φ acts on the deep sector as χ. These sets are therefore finite φ-invariant sets beyond V∪B, which is A1-RESTORE (e).
- **No substantive criterion changes.**
  - PLAN, CK-1 and CK-2 are byte-identical at `9aaf632d` to `3c1cc1be`, `f293f325` and `3c31f9a0`.
  - The wording of (e), the detector and the known answer are unchanged.
  - No scored candidate is left unguarded:
    - H-DEC's ν is invariant by definition;
    - H-ACC selects no law;
    - H-HAAR-SHELL's λ_E lives on V∪B, not on the deep sector.

**2. W-R and W-p.**
- **The corrected map is a Haar-preserving measurable bijection.**
  - The two-sided shift on (R/Z)^ℤ or Z_p^ℤ is a bijection. Both it and its inverse are measurable, being coordinate re-indexings.
  - It preserves product Haar measure: it does on cylinder sets, and the π–λ theorem extends this to the generated σ-algebra.
  - F is the wave phase-space matrix [[0, I], [−I, A]], with det 1. It is a continuous automorphism of (R/Z)^{2L}, and lies in GL(2L, Z_p) for Z_p^{2L}, so it preserves Haar measure.
  - F × χ is therefore a measurable bijection that preserves Haar ⊗ ν.
- **The original defect is correctly stated.** The one-sided left shift preserves the measure but is not injective.
- **The quote is verbatim.** CK-1 l.89–95 at `f293f325` matches the amendment exactly, and CK-1 is unchanged.
- **No substantive criterion changes.** Only the witness object changes; H-DEC, its rejection clauses, the T-MOD outcomes and the detector do not. The change is made before any CK-3 score, which is consistent with "fixed now; checked at CK-3".

**3. Nothing else changes.** Commit `9aaf632d` adds only the amendment file, in the unit's `amendments/` subdirectory (§A.36). PLAN, EVIDENCE, CK-1, CK-2 and `ck2_probe.py` are untouched.

**Nits**
- **N1.** In §2's proof, add the one-line link above: under H-DEC's product dynamics φ acts on the deep sector as χ, so finite χ-invariant sets are the finite φ-invariant sets beyond V∪B that (e) names.
- **N2.** Record in the amendment that the detector, under this reading, does not catch a non-invariant deep law with finite support. This is harmless here, because no candidate admits such a law. The limit matters only if the detector is reused outside this unit.

***

## 5. Result review: CK-4 and RESULT at `074cb7db`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 18:09 UTC.

**SUBSTATE-1 independent result review** (head `074cb7db`, PR #1684). I am a non-author and worked read-only, from the commits and `ck3_probe.py`'s source; I did not re-run the probe.

**Verdict: ACCEPT-WITH-NITS**

The mathematics holds and the labels follow the frozen rules. The checkpoint order is linear: plan `3c1cc1be` → CK-1 `f293f325` → CK-2 `3c31f9a0` → A1 `9aaf632d`/`78f5a5f7` → CK-3 `c48071e0` → CK-4 `074cb7db`. Since `3c1cc1be`, only the unit's own directory has changed, and no earlier checkpoint file was edited. N1–N3 are needed before landing, and before GRAV-PHYS consumes RESULT §3. They correct the record's wording and change no label.

**1. NG-R, checked by hand.**
- **Dichotomy.** Each Fourier block has the characteristic polynomial z² − 2cos(2πk/L)z + 1, so every eigenvalue has modulus 1 and the rational eigenvalues are ±1. Using s = 1 is enough.
- **Fourier transport.** Writing vectors as rows, e∘F has coefficient c_{nF⁻¹} at n, so invariance gives c_{mF} = c_m. Since supp(v) ⊆ V, E_B contributes no coefficient at jv (j ≠ 0), so c_{jw} = c_{jv} = ĥ(j).
- **Averaging.** P keeps only the coefficients on ℤw₀. P(h∘v) is constant, and in fact pointwise: v restricted to the subgroup ker(w₀·) is a nontrivial character, so v·k is uniformly distributed over that subgroup. P(E_B) is continuous.
- **Decimation.** The average of the g translates keeps the coefficients at multiples of g, giving R(τ) = h(gτ) + const almost everywhere.
- **Conclusion.** A continuous function equal almost everywhere to a two-valued step function is constant. Correct.
- **Measurable extension** (it needs L² or L¹; see N3).
  - For v ∉ Λ_fin: vF^{mL} = v + m·vM gives infinitely many distinct frequencies with equal coefficients. Square-summability, or Riemann–Lebesgue for L¹, forces ĥ = 0.
  - For v ∈ Λ_fin: one orbit image that is neither proportional to v nor B-supported is enough. `orbit_supports` checks "not all images are B-supported or proportional", which delivers exactly that.
  - L = 4, u0 − u2: vF² = −v gives ĥ(−j) = ĥ(j), so h is even, and an even half-interval step function is constant. Correct.

**2. Lemma AV and NG-p.**
- **Lemma AV is correct.** The kernel K = (pℤ_p)^{2L} is F-stable and Θ-stable, so averaging over K commutes with F. The readout π_V factors through reduction mod p, and the average of E_B stays a function of x_B alone. Every locally constant E_B factors through some finite depth J, so the J = 1 elimination covers all of 𝓔 for the listed cases.
- **The solver is sound.** It solves the invariance equations together with e_V(0) − e_V(1) = 1, exactly over ℚ.
- **The solver controls are genuine.** The identity map and a permutation of B coordinates only both have a known nonconstant e_V. They guard against the one failure that would fake the result: a solver that wrongly returns "none".
- **The stated scope is accurate**: p = 2; L = 3, 4, 5; the listed readouts and V/B splits; Θ-invariance required for u0 + u0prev (see N6).

**3. COR-132.**
- **It is correct.** Each update reads finitely many components. The visible history up to n is the push-forward of a fixed V∪B_n marginal under a measurable map, and the deep law enters only through the product. Positive cell masses make T_ij well defined.
- **Attribution.** The frozen PARTIAL rule awards the label literally, and H-DEC's dossier preregistered this consumer. The label stands, and the printed qualification ("candidate-independent; H-DEC not needed") is adequate.
- **One wording correction (N4).** "Uses no H-DEC clause" is slightly inexact. The proof uses (D5)'s normalized product prior, which overlaps H-DEC's normalized-ν clause. It uses neither H-DEC's product dynamics nor invariance.

**4. Labels.**
- **H-HAAR-SHELL REJECTED (c).** Correct by the frozen rule: HS-4 finds a weaker sufficient assumption. Strictly, CK-3 shows "W1 together with a product reference measure", not W1 alone (N5). That combination is still weaker than Haar measure, so the label is unaffected.
- **H-ACC REJECTED.** The frozen rule fires by construction. BORDERLINE plus the owner question is enough, but the qualification should also appear in RESULT §1's headline (N7).

**5. Amendment A1's condition.** Neither correction changed a substantive criterion: (e)'s wording, the detector, H-DEC, the T-MOD outcomes and the rejection clauses are all unchanged. `78f5a5f7` adds only the two confirmation nits. The owner's condition holds.

**6. The three quantities.**
- M is never bounded.
- O enters only through (xv).
- B steps use R-σ (for a finite-alphabet readout, as rev2.1 permits) or independence.
- K3 = 0 for V's carrier is correct: for the members that exist, λ_E conditions only B.
- No QTY-SUBST in the CK-3 steps.
- Exception: RESULT §3 l.71 (N1).

**7. Order and scope.** No A1 restoration, no E3 step, no E3-ADJ item, nothing adopted. The gem and AW-E are correctly scoped in CK-4 nodes 2.4–2.5, but not everywhere in RESULT (N2).

**Nits**
- **N1 (needed before GRAV-PHYS uses §3).** RESULT l.71, "Relative to Haar measure the boundary entropy is finite, and only its energy slope would matter", is not derived anywhere. It is also false for W-R as it stands: there the level sets have Haar measure zero, so D(λ_E‖μ) is infinite. On W-p, D(λ_E‖μ) = −ln μ(shell) is finite. Delete the sentence, or restate it with that scope, as relative entropy (B).
- **N2 (needed).** Scope the slope-route paragraph (RESULT l.72–78) and AW-E (CK-4 l.144–147). The current text says "cannot be transferred to continuum per-site wave carriers … No conserved additive energy with a visible gap coexists with hidden influence". Add: the free linear wave map; 𝓔 (cell-constant e_V, continuous or L² additive E_B); two-cell readouts (NG-R, any two-cell interval partition); NG-p only in its listed scope.
- **N3.** RESULT l.38 says the extension holds "also for measurable E_B", but CK-3 proves it for L² E_B (L¹ also works, via Riemann–Lebesgue). Change "measurable" to "square-integrable", or "integrable".
- **N4.** In CK-4 §1.3 and RESULT l.48, replace "uses no H-DEC clause" with: "uses only (D5)'s normalized product prior; it uses neither H-DEC's product dynamics nor invariance". Under §A.29, also say next to "preferred survivor" that no result needs H-DEC and nothing is put forward for adoption.
- **N5.** HS-4's status should read "W1 with a product reference measure" (CK-3 §4 itself says "with the product form also used").
- **N6.** RESULT l.40–41 (NG-p) should state that the u0 + u0prev case requires Θ-invariance.
- **N7.** RESULT l.27: print "(criterion near-automatic for all-time consumers)" with "H-ACC: REJECTED".
- **N8.** CK-3 NG-R's "exactly one of (i), (ii)" is too strong. With vF = −v, v = (u, u) with u alternating, at even L, supp(v) is the whole carrier, B is empty, and both (i) and (ii) hold. State it as "if (i) fails, then (ii)". Likewise, the decimation line drops an additive constant: R(τ) = h(gτ) + const. Neither affects the conclusion.
