# ENERGY-INV (#873): stage S5 verdict

## 0. Header

- **Frozen plan.** `ea0c350bf7c1adeaf9216efc8524f55fed72d226` (PLAN §7 ladder, applied as frozen).
- **Checkpoints.**
  - S2 at `c1c494be`: authority, freeze, sources;
  - S3 at `698b889b`: Lemma P and the controls, all green;
  - S4 part 1 at `3ef0316e`: derivations D1–D5, completing the D1 halves of C-POS-1 and C-NEG-1;
  - S4 part 2 at `24548ea6`: E1 at the plan bounds, and E2.
- **Base.** D is `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`. Line numbers are at D.
- **Status.**
  - Paper derivations [EA-here] and exact computations [EC-here] await the independent result review (S6) and owner acceptance (S7).
  - Nothing here is established on `main`.
  - No premise is adopted, weakened or replaced (§A.50 item 6). No quantity is identified with physical energy. E3 stays closed under decision N, and H-GROW is not considered. No gravitational coupling is analysed (OQ-3).
- **Disclosed for S6.** E1 stops adding equations at certificate saturation (CHECKPOINT-S4-PART2 §2). The coordinator recorded this as a procedural deviation for the reviewer; the certificates do not depend on it.
- **Owner's objective** (#873 c.7288015351): "to determine whether the underlying dynamics possesses a physically meaningful conserved energy, rather than merely a mathematical invariant."

## 1. Gate checks before the labels

| Check | Result |
|---|---|
| Controls (CK-D) | All PLAN §5 controls PASS: S3 (19 checks), plus the D1 halves of C-POS-1 and C-NEG-1 at S4 part 1. Ancestry: S3 `698b889b` precedes S4 `3ef0316e` and `24548ea6`, and all precede this verdict. Not VOID |
| Exactness (CK-E) | Integer, `Fraction` and mod-P arithmetic only; seeds, P and sample counts recorded; every run reproduced by the coordinator with identical output hashes |
| Frozen plan (CK-B) | `PLAN.md` and `EVIDENCE.md` are unchanged since `ea0c350b`; the commits after it add only checkpoints and scripts. Re-pin: at 2026-11-30T19:04:14Z `main` is `1430568f7b85d3fc5ffa0fb83502103bb9bc2e0d` (#1680). See below |
| Exclusions (CK-F) | No node needs E3, H-GROW, a gravitational mechanism or a premise change. No SCOPE-STOP |
| Method agreement | D1–D4 against E1, over every common case (28 cases): no conflict. No CONFLICT |

**The re-pin in detail.**
- SM:292–:298 and Main:298, :370 are unchanged.
- The posit ledger moves from Main:738 to Main:740. Its items (vii), (x) and (xiii) are unchanged.
- Item (viii) gains a statement that no criterion depending only on the identification's shape, the coordinate form of the dynamics and the pushforward of a φ-invariant law singles out an identification in which the dynamics couples two sites; selection by other data is open. That bears on this verdict's scope (§6), not on any derivation.

## 2. Tier labels

### Class P (d = 3, nearest-neighbour A, α a unit mod q; prime q, and composite q by D4)

| Tier | Label | Basis | Layer |
|---|---|---|---|
| T1 | PRESENT{E; Q_B for local symmetric B; P_C for local antisymmetric C; the linear total b·Σ(v − u) whenever (2dα − 2)b ≡ 0 mod q} | SM:296 on `main`; degree 1 by part 1 §7 | [P-main], [EA-here] |
| T1 currents | CURRENT-mod-q for E (explicit, range 2), Q_B and P_C (Lemma D5) | Part 1 §7; D5-CURRENT check | [EA-here], [EC-here] |
| T2 | **NONE-IN-CLASS** | D1 + D1′ + D2 (part 1 §§2–5), D4 (§6) | [EA-here] |
| T3 | VACUOUS | No nontrivial T2 density | — |
| T4 | NOT-EVALUATED (T4a–T4e) | No T2 density to evaluate | — |

- **T2's scope.** It covers real densities of every finite range on the full phase space (u, v), translation-invariant or periodic under any finite-index sublattice, with conservation on every torus (in fact on one torus with L ≥ 2r + 6, and, for a family periodic under a sublattice Γ′, L divisible by the period of Γ′; §5, item S2).
- **Computational cross-check, not promoted.** E1 certifies NONE-AT-RANGE-r at windows 1×1×1 (q = 2, 3, 5, at every α tested), and at 2×1×1 and 2×2×1 (q = 2), on L = 5.
- **Not decided.** Whether E, Q_B and P_C with the linear totals exhaust the degree-2 T1 invariants. T1's label needs only their presence.

### Comparison class d = 2 (the argument transfers, OQ-2)

| Tier | Label | Basis |
|---|---|---|
| T1 | PRESENT (as for P, with d = 2) | SM:296; part 1 §7 |
| T2 | **NONE-IN-CLASS** | D1–D4, d ≥ 2 [EA-here] |
| T3 | VACUOUS | — |
| T4 | NOT-EVALUATED | — |

E1 cross-check: NONE-AT-RANGE-r at 1×1, 2×1 and 2×2 (q = 2) and at 1×1 and 2×1 (q = 3, α = 1, 2), on L = 5, 6.

### Control class d = 1, α² ≡ 1 (controls only, OQ-2)

| Tier | Label | Basis |
|---|---|---|
| T2 | EXISTS (prime q): the α-invariant functions of the a-mover alone or of the b-mover alone; dimension (q^{w−1} − q^{w−2})·2/ord(α) at w ≥ 2 sites (0 at w = 1) | D1 (part 1 §3); E1 certified counts at every window in the bounds |
| T3 | CURRENT-CONSTRUCTED: J_z = −G(a_{z+1}, …) or G(b_z, …), range r + 1; unique up to divergence-free additions (an additive constant in the solved case) | E2 |
| T4 | T4a and T4c MET (automatic); T4b NOT-MET by (ii), since independent T2 densities exist at every range; T4d MET at q = 5, 7 for ρ = ½(ℓ(a)² + ℓ(b)²), and NOT-EVALUATED at q = 2; T4e NOT-EVALUATED | C-T4-1, C-T4-2 |

## 3. Headlines (PLAN §7, first match)

| Class | Rungs 1–5 | Headline |
|---|---|---|
| P (d = 3) | 1 VOID: no; 2 SCOPE-STOP: no; 3 CONFLICT: no; 4–5: T2 is not EXISTS | **MOD-Q-ONLY** (rung 6: T2 NONE-IN-CLASS, T1 PRESENT) |
| d = 2 | as above | **MOD-Q-ONLY** |
| d = 1, α² ≡ 1 (control class) | 1–3 no; 4: T4b not MET | **EXISTS-MATHEMATICAL-ONLY** (rung 5; T4b not met) |

**In words, for the target class.**
- In three dimensions, for nearest-neighbour coupling with α a unit mod q, the exact linear rule has invariants modulo the alphabet size, E, Q_B, P_C and certain linear totals, each with a mod-q local current.
- It has no real-valued additive conserved quantity beyond the site count, of any finite range.
- Hence, within this class, it has no candidate for a physically meaningful conserved energy of that kind.

**Scope rule (PLAN §7).** This is a statement about the class, ranges, periodicities, q and α covered (§6). It is not a general impossibility.

## 4. What is derived, what is cross-check only, and what is out of scope

| Kind | Content |
|---|---|
| Derived [EA-here] | Lemmas A–C (with the trivial-space lemma), Proposition D1 and its corollary, D1′, D2, D4, D5, and the degree-1 T1 inventory. These carry the NONE-IN-CLASS labels at every finite range |
| Exact computation, cross-check only [EC-here] | E1's NONE-AT-RANGE-r certificates at d = 2, 3 (at their windows only); D1-ORBITS's zero counts at d = 2, 3; C-D2's monomial count for n ≤ 12. None is promoted beyond its windows |
| Exact computation as control or calibration | The d = 1 E1 and E2 results and C-T4-1, C-T4-2 |
| Out of scope (not tested) | Densities of unbounded range (quasi-local); invariants conserved only on a sector of states; couplings that are not translation-invariant, not nearest-neighbour, or have α not a unit; site identifications other than the one the rule is written in (ledger (viii)); the rounded rule (Q-P3); d = 1 with α² ≢ 1 |

## 5. §A.31: skepticism on every favourable result

**Favourable readings, pressure-tested.**
- **F1. "The mod-q invariants have local currents" (D5).** This could be read as a native conserved energy with a flux.
  - *Test:* the currents are ℤ/q-valued. A ℤ/q continuity equation gives no real ordering, no thermal derivative β = s′(E) and no real flux.
  - The real-valued question is T2, which is NONE-IN-CLASS.
  - *Finding:* F1 supports T1 only. It is not reported as an energy current.
- **F2. "The d = 1 density ρ equals the wave energy" (C-T4-2, T4d MET).** This could be read as a physical energy in the family.
  - *Test:* it is a control class. ρ fails T4b(ii), because infinitely many independent invariants exist. And D3 shows that nothing of the kind exists for d ≥ 2.
  - *Finding:* it gives no support at d = 3 and is not transferred.
- **F3. "SM:292 is confirmed in class" (OQ-7, §7).** This could be read as a manuscript statement now verified.
  - *Test:* it is confirmed only for finite-range lifts in class P and at d = 2. It fails at d = 1, q = 2, α = 1.
  - *Finding:* reported as a scoped confirmation with a scoped exception; no wording change is proposed.

**The negative, pressure-tested at its weakest steps (PLAN §7).**
- **S1. The trivial-space lemma.**
  - Proved (Lemma C).
  - Checked against two independent counts at every window tested: C-N's rank against n − #classes, and D1-ORBITS's class counts.
- **S2. Torus against lattice, and the definition of conservation.**
  - Proposition D1's proof uses a single torus with L ≥ 2r + 6. So a range-r density conserved on even one such torus is already F̂-class-invariant.
  - The negative therefore holds under the weaker requirement "conserved on at least one torus with L ≥ 2r + 6", not only "on every torus". This strengthens D3 and was found here [EA-here, by inspection of the part 1 proof].
- **S3. Real against complex coefficients.** Conjugation permutes the orbits (Corollary D1). Holds.
- **S4. Hidden restriction to one time slice.**
  - A density may depend on x(t − 2), x(t − 3), … Those are finite-range functions of (u, v), since F⁻¹ is local.
  - So such densities are inside the class tested. Holds.
- **S5. Blocking.**
  - A density on blocks of sites is a finite-range density.
  - A non-product re-identification of the state space is not covered (scope, §4). Main:740 item (viii) at the re-pinned `main` states that no criterion depending only on the identification's shape, the coordinate form and the pushforward of an invariant law selects it, and that selection by other data is open.
- **S6. Dependence on nearest-neighbour symmetric A.**
  - D2 uses the corner monomials x_j^{±n} of A^n.
  - Other couplings are outside the class, and no claim is made for them.

**No pressure-test failure.** The labels stand as assigned.

**Productivity test (PLAN §7, fixed in advance).** A gem is "a decided T2 label for class P (either way, with proof), or a hidden assumption exposed in a statement on `main`". **Met**, by T2 NONE-IN-CLASS for class P, with proof.

| Finding | §A.31 class |
|---|---|
| T2 NONE-IN-CLASS for d ≥ 2 (every finite range; periodic families; composite q with α a unit) | NEW relative to the corpus: R1-INF records d ≥ 2 as "not determined", and G3-HOM records d = 3 as "not probed". Novelty relative to the literature is not assessed (HT91, FKT11 and T87 unread, CHECKPOINT-S2 §3.6) |
| Proposition D1: real additive invariants of the exact linear rule ⇔ finite F̂-orbits of character classes | NEW relative to the corpus (structural); novelty relative to the literature on conservation laws of linear cellular automata is not assessed |
| The single-torus strengthening (S2) | ELABORATING |
| The degree-1 T1 inventory; the mod-q currents (D5) | ELABORATING |
| The d = 1 classification (mover orbits; EXISTS-MATHEMATICAL-ONLY) | CONFIRMING (R1-INF Prop. 6, G3-HOM §1.2) |
| The OQ-7 re-check | CONFIRMING, with a scoped extension (§7) |

**Assumption-watch markers.**
- **AW-EI-1.** Any argument that needs a real-valued conserved energy from the exact linear rule must leave the tested class: unbounded-range densities, sector-only invariants, a different coupling or site identification, or the nonlinear rounded rule. This bears on GR:58's counting step and on Q-P3.
- **AW-EI-2.** The algebraic step behind D2 is the one C-ENV uses (Node 4). This records a shared ingredient only: no identification of the two obstructions and no bridge is claimed.

**Fixed point.** Three passes produced no further NEW finding: the S4 derivations, the pressure test above, and a re-read of the scope against the re-pinned `main`.

## 6. The GRAV-PHYS consequence (conditional; within class P only)

These are inputs to GRAV-PHYS, not GRAV-PHYS labels. ENERGY-INV does not apply GRAV-PHYS's ladder.

- **Q-H (exact rule).** If GR:58's shell energy E must be a real-valued additive conserved quantity of the exact linear rule given by a finite-range density on the full phase space in class P, then no such quantity exists beyond the site count N. H-count's first-law energy clause therefore cannot be supplied that way, and stays imported within this class.
  - This does not decide it for the rounded rule (Q-P3), or for energies outside the class (AW-EI-1).
- **H-COV's source (exact rule).** Within class P, the only real additive conserved local quantity is N, so the only such source is the λN term. GRAV-PHYS's own frozen criterion states what follows for a source with no real E (its R2.3). Applying it is GRAV-PHYS's step, not this unit's.
- **AW-E (SUBSTATE-1, report-only under OQ-5).**
  - AW-E asked whether its marker bites for the exact mod-q rule. Within class P, and for finite-range real densities on the full lattice, no conserved additive real energy exists at all. So the energy AW-E's step presupposes is absent there.
  - This is ENERGY-INV's D3. It does not apply or extend NG-R or NG-p.

## 7. Report to the owner: the SM:292 tension (OQ-7; no correction authorized)

- **SM:292.** It states that the exact linear rule "conserves E below only modulo q".
- **Holds.** In class P, and at d = 2 under the same hypotheses, no finite-range real lift of E is conserved, under any lifting convention. This is a corollary of D3.
- **Fails.** At d = 1, q = 2, α = 1, the integer value of E on the representatives {0, 1}, with Av computed over ℤ, is conserved at every L ≥ 3. CHECKPOINT-S3 C-LIFT (exhaustive, L = 3–8) and G3-HOM §1.2 (2E = N_L + N_R) both show this.
- **Assessment.** The tension is real but narrow, a parameter-specific exception at d = 1. SM's conclusion in that paragraph, that no real positive-definite conserved energy is supplied, is unaffected. Any wording change is the owner's decision and a separate unit.

## 8. Owner and review items

- **S6.** The independent result review should cover:
  - Lemmas A–C and Proposition D1 (part 1 §2);
  - the D2 re-derivation (S2 §3.5);
  - D4, and the single-torus strengthening (§5, item S2);
  - the disclosed early stop in E1;
  - the d = 1 control classifications.
- **For the owner, after S6:**
  - whether the SM:292 exception (§7) warrants a wording unit;
  - whether the out-of-scope classes (§4) should be opened. That would be new work, with its own authorization; Q-P3 already holds the rounded rule.
- **§A.47 item 4.** The gap GRAV-PHYS reported for the exact rule is answered within class P, subject to S6 and S7.

## 9. Off-`main` trace (§A.42 item 8), S5

| Reference | Used for | Classification |
|---|---|---|
| The plan, S2, S3, S4 part 1 and part 2 records and scripts on `research/energy-inv-873-20261130` (`ea0c350b` … `24548ea6`) | Every label | The unit's own records, off `main` until the unit lands; the landing carries them (§A.42 item 2; §A.46) |
| GRAV-PHYS at `17cef481` | The origin of the gap; R2.3 named in §6 | Provenance; R2.3 is named, not applied |
| SUBSTATE-1 at `e2fbc164` | AW-E (§6) | Provenance; report-only; no label rests on it |
| Owner and review comments (#873 c.7287260174 and c.7288015351; PR #1688 c.7287880046; #1014 c.7287618500) | Authority, rulings | Provenance of authority, quoted at S2 with author and time |
| External literature (S2 §3.1) | Background; KT15 and P02 read where stated | Literature; no label rests on an unread source |

- **Support on `main`.** SM:292–:298; Main:298, :370, :738 (:740 at the re-pinned `main`); GR:58; R1-INF Prop. 6; G3-HOM §1.2; C-ENV Node 4, as agreement only.
- **Landing.** No label rests on content held only off `main`, apart from the unit's own records, which must land with it.

## 10. S6 corrections

The independent S6 result review of this verdict at `1e7d63f5` found the negative result's load-bearing steps sound: Lemmas A–C, Propositions D1 and D1′, D2, D4 and the single-torus strengthening. All three scripts reproduce their recorded output digests. The committed checkpoints are unchanged; the corrections below are made in this file.

- **R1. Novelty scope.** The §5 findings for T2 NONE-IN-CLASS and Proposition D1 are NEW relative to the corpus. Their novelty relative to the literature on conservation laws of linear cellular automata is not assessed, since HT91, FKT11 and T87 were not read (CHECKPOINT-S2 §3.6).
- **R2. d = 1 formula.** The dimension formula of the d = 1 control class is stated for prime q. Part 1 §3 derives it over the domain F_q[x^{±1}], and E1 tests prime q only; for composite q, α² ≡ 1 can have further roots and the ring is not a domain.
- **R3. Item (viii).** The paraphrases in §1 and §5 S5 are replaced by the narrower statement of Main:740: no criterion depending only on the identification's shape, the coordinate form of the dynamics and the pushforward of a φ-invariant law singles out such an identification, and selection by other data is open.
- **N1. E1 early stop.** S6 finds the E1 saturation stop outcome-invariant: K lies in the kernel of every equation, so saturation implies the solution space equals span K. It is recorded as a disclosed procedural deviation from PLAN §4.2's "exhaustive" wording; no rerun is required.
- **N2. Single torus for periodic families.** For a Γ′-periodic family, the single torus must also have L divisible by the period of Γ′ (§2, T2's scope).
- **N3. Time-periodic conservation.** D2 covers every n ≥ 1, so D3 also excludes densities conserved only under F^k for some k ≥ 1.

No label, headline or GRAV-PHYS consequence changes.
