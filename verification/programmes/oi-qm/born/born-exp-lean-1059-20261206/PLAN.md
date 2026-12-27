# BORN-EXP-LEAN: finite-carrier conditions under which a normalized power readout excludes non-monomial maps (plan, draft 2)

**Standing.** Plan for Lean-driven discovery under #1059, accepted after independent review (REVISE, then CONFIRMED WITH NITS, nits applied). It folds in the owner's #1059 decision of 2026-12-06. It authorizes nothing (§A.45 rule 3), adopts no premise, changes no manuscript or record, and fixes no expected outcome. No simulations. The only computations are the kernel checks of §5, run after the plan is accepted.

**Authorization.** Three owner records, by `amaybaum`, quoted only where their text appears:
- **#914 comment 7453478218, 2026-12-06.** Approves the programme: "I authorize all five parallel research threads: ... #1059 — Born-law selection." and "I explicitly authorize writing and building Lean modules within each thread's independently accepted bounded plan." It also says: "Preserve all existing deferrals, suspensions, physical sourcing requirements and scientific evidence boundaries, including the #868 physical construction block and the #1059 deferrals."
- **#914 comment 7453648060, 2026-12-06.** A record by the coordinating session, under the owner's account, of the owner's proposal text that the approval at c.7453478218 adopts, quoted verbatim there: "**#1059 — Born-law selection:** investigate mathematical conditions for probability-law selection. Preserve all existing deferrals and suspensions."
- **#1059 comment 7453643987, 2026-12-06T07:23:48Z.** The owner decision for this thread: "I authorize the #1059 Born-law investigation to proceed following independent plan acceptance, without waiting for the O1 decision." Its conditions are quoted verbatim in §8.

Earlier authorization of the bounded exponent investigation, at #914 comment 7447093116 (`amaybaum`, 2026-12-05): "Authorize both parts, including the bounded exponent investigation under #1059(a) and O5." and "Preserve any dependence on non-monomial operations, normalization assumptions or complex matrix kinematics."

**Goal link (§A.47).** #1059 (Foundational), part (a), the exponent; #914 row 1e. For one stated finite model (§3), the unit decides:
- how many nonnegative counting inputs force a linear map that keeps a power readout normalized to be monomial;
- whether that number is sharp, and how it depends on the exponent.

It does not decide (a), which stays open with its status unchanged.

**Accountable Issue.** #1059.

***

## 1. Question

OI's native preparations are counting laws: a fibre $K$ of a finite carrier, read through a deterministic record map, gives an outcome law with entries in $\tfrac1N\mathbb Z_{\ge0}$, where $N=|K|$. Consider the following hypothetical setting:
- such a law $\mu$ is encoded at exponent $p$ as the phase-free vector $\mu^{1/p}$;
- a linear map $A$ acts on it;
- the result is read by the power rule $x\mapsto|(A\mu^{1/p})_x|^p$.

**Q.** If the output is a probability law for every counting law of denominator $N$, what does this force on $A$, given $p$?
- (Q1) For which $(p,N)$ must $A$ be monomial, so that it produces no interference?
- (Q2) Is that bound on $N$ sharp, and does it grow with $p$?
- (Q3) Which weaker sufficient conditions also force it?

Q concerns a mathematical condition. It does not propose that the encoding, the map or the readout is physical.

## 2. What exists (§A.19 search)

Searched: `papers/`, `book/`, `verification/` (programmes and audits), `verification/lean`, and `verification/lean-mathlib/OIBridge`, for Born, exponent, Gleason, measure, dictionary, monomial, p-norm and rpow.

**Manuscript.**
- Main:18 and Main:290: the Born dictionary is part of the definition of $Q_{\rm fb}$, and the equivalence "does not select the quadratic exponent".
- Main:568 and check 6 (`equivalence_recovery_probes.py`, a Python probe, not a kernel result): the supplied unitaries are permutations, so the table is the same for $|U|^p$ at every $p>0$.
- Main:212: "The ancilla is not optional for this framework's own processes."
- Main:278–282: one-step uniform-prior marginals are doubly stochastic, and are exactly realizable when rational.

**Records on `main`.**
- BORN-SRC-1 (#914 comments 6567852459, 6567870091, 6567879365). Obligations (a)–(d) are open. BORN-1 is prior art (Logiurato–Smerzi arXiv:1202.2728; Aaronson quant-ph/0401062; Masanes–Galley–Müller arXiv:1811.11060). The reviewer's C4 shows that, for a general readout $f$, one non-monomial unitary does not fix $f$.
- BORN-MIX RESULT (`verification/programmes/oi-qm/born/born-mix-1059-20261205/RESULT.md`), a model-reviewed paper derivation, not established:
  - B-a: NOT-BEARING;
  - B-b1: presupposes the 2-norm;
  - B-b2 (`RESULT.md:142`): all-state $\ell^p$ preservation by a non-monomial linear map forces $p=2$. Its proof uses only the signed inputs $e_k$, $e_l$, $e_k\pm e_l$, for every $p\ne2$, with complex $A$.
- RELEV-AUDIT (`verification/audits/physical-realization/relev-audit-914-20261206/RELEV-AUDIT.md`) §3 (C): no transfer to the exponent, since the fibre-Gram object presupposes $p=2$.
- JOINT-REASSESS (`verification/audits/physical-realization/joint-gaps-914-20261206/JOINT-REASSESS.md`) G2b and F-4: exponent and measure meet only at W6; a sourced P6, the all-state P7 and W6 are absent.

**Literature.** Aaronson, quant-ph/0401062 §2, read first-hand:
- For real amplitudes and $p\ne1,2$, a linear map preserving $\|\cdot\|_p$ on all vectors is generalized diagonal.
- For even $p$ the proof is a formal-polynomial identity, and finitely many inputs determine it.
- For odd $p$ the proof passes through nonnegative inputs.
- At $p=1$ on nonnegative inputs the admissible maps are the stochastic matrices.

Banach–Lamperti characterize $\ell^p$ isometries on the whole space. Lyubich–Vaserstein (*Geom. Dedicata* 47, 1993) treat isometric embeddings $\ell_p^m\to\ell_q^n$; the non-trivial ones are the design-type $\ell_2\to\ell_{2k}$ embeddings, not $\ell_p\to\ell_p$ maps.

No statement restricted to nonnegative (phase-free) finite inputs, and no carrier-size threshold, is found in the corpus or in Aaronson, Banach–Lamperti or Lyubich–Vaserstein.

**Kernel.**
- No module defines a power readout with general exponent, a frame function or a noncontextuality predicate (BORN-SRC-1 F6, confirmed by grep at `4a2c1d9b`).
- `IsMonomial`, `SubstratumInterface.lean:50`.
- `hadamard` and `hadamard_not_monomial`, `C5Discovery.lean:156`, `:162`.
- `QfbData.born`, `QuantumRepresentation.lean:75`, and its normalization `QfbData.sum_born`, `:238`: the exponent-2 readout.
- `unif` and `IsProb`, `CanonicalMeasure.lean:106`, `:69`: the counting laws.

**Gap this unit addresses.** The step between P7's table form and its all-state form, restricted to the nonnegative inputs a finite carrier supplies. With signed inputs, six per pair suffice (B-b2). Without signs, the question is how many counting inputs suffice.

## 3. Setting and hypotheses

Fix $m,n\ge1$, a real $p>0$ and a carrier bound $N\ge1$. Let
$$\mathcal P_N^{(p)}=\{\mu^{1/p}:\ \mu\in\Delta_n,\ N\mu\in\mathbb Z_{\ge0}^n\}.$$
A linear map $A:\mathbb C^n\to\mathbb C^m$ is **$(p,N)$-admissible** if $\sum_x|(A\psi)_x|^p=1$ for every $\psi\in\mathcal P_N^{(p)}$.

| Id | Hypothesis | Status | Mathematical | Physical | Empirical |
|-|-|-|-|-|-|
| H0 | The record weight of outcome $x$ is the power readout $\lvert(A\psi)_x\rvert^p$, a function of one modulus on one context | open | consistent | none sourced. Aaronson fn. 6 motivates the power form by multiplicativity; that is not a source | none |
| H1 | A linear map $A$ acts on the encoded preparation | open | consistent | none sourced: the native step maps are permutations (Main:568) | none |
| H2 | Phase-free encoding $\mu\mapsto\mu^{1/p}$, the restriction of W6 to nonnegative amplitudes | open | consistent | none; W6 is open (BORN-MIX §5) | none |
| H3 | The output is normalized on $\mathcal P_N^{(p)}$: the restriction of P7's all-state form to phase-free counting inputs | open | consistent | the native counting pushforward is normalized; that the readout of $A\psi$ is such a pushforward is W6 again | none |
| P6 | Some acting $A$ is non-monomial | open | consistent | BORN-MIX §4 candidates only (GR §3.3 (iv); layer-flow executability), none a source | none |

**How results are stated.**
- Every result is a conditional theorem within this finite model, stated as "H0 ∧ H1 ∧ H2 ∧ H3 ⇒ …". The exclusion reading of T1 also carries P6.
- T1 holds for complex $A$; the T2 witnesses are real. No result depends on complex matrix kinematics, and each result states which field it uses.
- All of H0–H3 and P6 stay open, and none is adopted as a physical premise. That a hypothesis yields a result is not physical support for it (§A.29).

## 4. Targets

**T1 (finite-input exclusion).** Let $p=2r$, with $r\ge2$ an integer, and $N\ge2r$. Then every $(2r,N)$-admissible $A$ has columns with pairwise disjoint supports. For a square $A$ with nonzero columns this makes $A$ monomial; that corollary is one-directional.

*Proof sketch, to be kernel-checked.* Fix columns $a,b$ and the face inputs $\mu=(k/N)e_1+((N-k)/N)e_2$, $k=0,\dots,N$.
1. $G(s,t)=\sum_i(s^2\alpha_i+2st\beta_i+t^2\gamma_i)^r-s^{2r}-t^{2r}$ is a real binary form of degree $2r$, where $\alpha_i=|a_i|^2$, $\beta_i=\mathrm{Re}(\bar a_ib_i)$ and $\gamma_i=|b_i|^2$. It vanishes at $(s_k,t_k)=((k/N)^{1/2r},((N-k)/N)^{1/2r})$.
2. Dehomogenize at $t=1$ with $x=s/t$. The polynomial has degree at most $2r$. Its leading coefficient $\sum_i\alpha_i^r-1$ vanishes by the $k=N$ input. It has the $N$ distinct roots $x_k=s_k/t_k$, $k<N$. With $N\ge2r$, `Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero` gives $G\equiv0$.
3. The $t^2$ coefficient of $G(1,t)$ is $\sum_i[r\alpha_i^{r-1}\gamma_i+2r(r-1)\alpha_i^{r-2}\beta_i^2]$. For $r\ge2$ every term is nonnegative, so $\alpha_i\gamma_i=0$ for each $i$. In Lean this coefficient is taken as the second derivative at 0, or by a dedicated `coeff 2` lemma for $(c_0+c_1X+c_2X^2)^r$.

*Label, fixed now.* T1 is a finite-input form of Aaronson's even-$p$ argument, obtained by binary-form interpolation, and is recorded as known mathematics. The unit claims novelty only for threshold, sharpness and weaker-condition results (T2, T3).

**T2 (sharpness and the threshold; discovery).**
- (i) Kernel-check the closed-form family $A_r=\begin{pmatrix}x&x\\ y&-y\end{pmatrix}$, with $x^{2r}=X$ and $y^{2r}=1-X$, at $N=2$ and $N=3$ for every $r\ge2$.
  - $N=2$: $X=2^{-(2r-1)}$.
  - $N=3$: $X=(1-(s-t)^{2r})/((s+t)^{2r}-(s-t)^{2r})$, with $s=(1/3)^{1/2r}$ and $t=(2/3)^{1/2r}$; this $X$ lies in $[0,1]$.
  - $A_r$ is real, invertible and non-monomial. At $p=4$ this makes $N\ge4$ sharp.
- (ii) Decide the cells $p=6$, $N\in\{4,5\}$, over $\mathbb C$ with $m$ unrestricted.
- (iii) State, with no expectation, the question: is the forcing threshold $2r$ for every $r$, or bounded independently of $r$?

**T3 (weaker sufficient conditions).**
- (i) *Point-set form.* T1 with the counting grid replaced by any $2r+1$ pairwise non-proportional real points $(s,t)$ with $s^{2r}+t^{2r}=1$. This shows that the carrier enters only through the number of distinct ratios it supplies.
- (ii) *Fewer points.* Whether fewer than $2r+1$ well-chosen points force disjointness for some $r\ge2$. At $r=2$, four arbitrary points are not decided by the grid witnesses. This is the point-set version of T2(ii)–(iii) and is labelled by the same rules.

**T4 (controls as theorems).**
- At $p=2$, `hadamard` is $(2,N)$-admissible for every $N\ge1$ and is not monomial, so $r\ge2$ cannot be dropped.
- At $p=1$, every column-stochastic real matrix is $(1,N)$-admissible for every $N$.

**T5 (can the hypotheses be weakened or derived from existing OI results?).** This is a source check on `main`, with no new physical assumption. Each of H0–H3 and P6 is labelled DERIVED (from a stated OI result), WEAKENED (replaced by a weaker stated condition, with a proof) or STAYS-OPEN.
- H0 against OI's product carriers. Counting is multiplicative on product fibres, and a continuous multiplicative readout is a power. This route needs a tensor encoding of amplitudes, multiplicativity of the readout and continuity, none of which is sourced. It would trade H0 for those conditions, not weaken it, so H0 is labelled STAYS-OPEN unless each of them is itself derived from an OI result on `main`. The trade is recorded, and none of its conditions is adopted.
- H1 and P6 against BORN-MIX §4. The native maps are permutations, for which T1 is vacuous.
- H2 against W6 (RECONCILE-18-2, BORN-MIX §5).
- H3 against the normalization of counting pushforwards (`unif`, `IsProb`; Main:278–282).

WEAKENED requires that the replacing condition be implied by H0 together with results on `main`, and that it introduce no new hypothesis.

A Lean statement is added for T5 only where a weakening is a theorem.

**Open, not targeted.** Odd and non-integer $p$ at finite $N$. T1's method does not extend to them, because $|\cdot|^p$ is not polynomial there. Aaronson's odd-$p$ route goes through nonnegative inputs, where $p=1$ admits stochastic maps, so these cases need a different idea.

**Exclusion, not derivation.** Under H0–H3, T1 excludes linear maps with overlapping column supports (monomial maps, for square $A$ with nonzero columns) at the even exponents $p=2r\le N$, $r\ge2$. With P6 added, it excludes those exponents on a carrier of size $N$. This is an exclusion result:
- it derives neither the Born rule nor $p=2$;
- it does not single out $p=2$ against $p=1$, or against odd or non-integer $p$;
- it sources none of H0–H3 or P6;
- it says nothing about OI's preparation measure.

Within this model, a physical reading of T1 would need sourced H0–H3 and P6, and H2 and H3 rest on W6. None is on record. The unit makes no claim about what a derivation by another route would need.

## 5. Lean propositions (exact signatures)

A new module, `BornExpThreshold.lean`, in this directory, namespace `OIBorn.ExpThreshold`. It imports Mathlib and `OIBridge.C5Discovery` (for `hadamard`) and is checked with `lake env lean` against the pinned Mathlib. No OIBridge file is changed. Reading OIBridge is not a write, so S5 is not triggered. `hadamard` is used as `OIBridge.C5Discovery.hadamard`. The import loads `CoherentLift` transitively, and no object of it is used.

```lean
/-- The encoded two-outcome counting input of weight k / N, at exponent 2r. -/
noncomputable def encW (r N k : ℕ) : ℝ := ((k : ℝ) / N) ^ ((1 : ℝ) / (2 * r))

/-- T1, face form. -/
theorem disjoint_of_admissible_face {m : ℕ} (r N : ℕ) (hr : 2 ≤ r) (hN : 2 * r ≤ N)
    (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) :
    ∀ i, a i = 0 ∨ b i = 0

/-- T1, matrix form. -/
theorem disjointCols_of_admissible {m n : ℕ} (r N : ℕ) (hr : 2 ≤ r) (hN : 2 * r ≤ N)
    (A : Matrix (Fin m) (Fin n) ℂ)
    (h : ∀ μ : Fin n → ℕ, ∑ j, μ j = N →
      ∑ i, ‖∑ j, A i j * (((μ j : ℝ) / N) ^ ((1 : ℝ) / (2 * r)) : ℝ)‖ ^ (2 * r) = 1) :
    ∀ i j j', j ≠ j' → A i j = 0 ∨ A i j' = 0

/-- T2 (i): the family A_r at N = 2 and N = 3, every r ≥ 2. -/
theorem exists_nondisjoint_admissible_N2 (r : ℕ) (hr : 2 ≤ r) :
    ∃ a b : Fin 2 → ℂ, (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧
      ∀ k : ℕ, k ≤ 2 →
        ∑ i, ‖((encW r 2 k : ℝ) : ℂ) * a i + ((encW r 2 (2 - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1

theorem exists_nondisjoint_admissible_N3 (r : ℕ) (hr : 2 ≤ r) :
    ∃ a b : Fin 2 → ℂ, (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧
      ∀ k : ℕ, k ≤ 3 →
        ∑ i, ‖((encW r 3 k : ℝ) : ℂ) * a i + ((encW r 3 (3 - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1

/-- T4 control: the bound r ≥ 2 is needed (p = 2, every N ≥ 1). -/
theorem hadamard_face_admissible (N : ℕ) (hN : 1 ≤ N) (k : ℕ) (hk : k ≤ N) :
    ∑ i : Fin 2, ‖((encW 1 N k : ℝ) : ℂ) * OIBridge.C5Discovery.hadamard i 0
      + ((encW 1 N (N - k) : ℝ) : ℂ) * OIBridge.C5Discovery.hadamard i 1‖ ^ 2 = 1
```

The T2(ii) cells, at $r=3$ and $N\in\{4,5\}$, are stated in whichever form survives the attempt. That is either `∃ m, ∃ a b : Fin m → ℂ, (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧ …` or its negation for every `m`; Lean decides which. Signatures for T3 follow the same pattern, with a point family `pt : Fin (2 * r + 1) → ℝ × ℝ` in place of `encW`.

**Kernel names used.** `hadamard` is used by import, in K-quad and T4. The following are cited, not imported:
- `IsMonomial` and `hadamard_not_monomial`, for the square-matrix corollary;
- `QfbData.born` and `QfbData.sum_born` (`QuantumRepresentation.lean:75`, `:238`), the exponent-2 readout that T4 shows survives every $N$;
- `unif` and `IsProb` (`CanonicalMeasure.lean:106`, `:69`), the counting laws that $\mathcal P_N^{(p)}$ encodes.

**Mathlib.**
- `Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero` (`Roots.lean:722`, with an injective root family);
- `Real.rpow_inv_natCast_pow`, which needs `0 ≤ x` and `n ≠ 0`; rewrite `1/(2*r)` as `((2*r : ℕ) : ℝ)⁻¹` to use it;
- `Real.rpow_natCast`;
- `Polynomial.derivative`, for step 3.

The intermediate value theorem is not needed.

## 6. Controls (filled before any label)

| Control | Required outcome | Voids |
|-|-|-|
| K-mono | The identity and one permutation-with-phase matrix are $(p,N)$-admissible at every $p$ and $N$, so T1's hypothesis is satisfiable | T1 |
| K-quad | `hadamard_face_admissible` is proved for every $N\ge1$: T1 fails at $r=1$, so its proof must use $r\ge2$ | T1 |
| K-thresh | `exists_nondisjoint_admissible_N3` at $r=2$: `hN` cannot be weakened to $2r-1$ at $p=4$ | the p = 4 sharpness statement of T2(i) |
| K-lin | One non-monomial column-stochastic $2\times2$ matrix is $(1,4)$-admissible | T4 |
| K-face | The $k=0$ and $k=N$ instances of `h` are the column normalizations, proved as lemmas before T1 uses them | T1 |
| K-axioms | `#print axioms` on every labelled theorem shows only `propext`, `Classical.choice` and `Quot.sound` | all |

## 7. Outcome labels and decision rule (fixed in advance)

**Labels.**
- PROVED: a kernel theorem with the stated signature, or a stronger one, with K-axioms green.
- WITNESS: a kernel theorem exhibiting a non-disjoint admissible pair at the cell.
- FORCED: a kernel theorem that every admissible pair at the cell is disjoint.
- OPEN: neither, within the stop bounds.
- REFUTED: a kernel counterexample to a stated target.

**Rules.**
- T1, T3(i), T4 and each T5 weakening that is a theorem are labelled PROVED, REFUTED or OPEN (S2, S4).
- T2 cells are labelled one by one.
- The sharpness verdict at $p=6$ is generated from the cells $N=1,\dots,5$:
  - SHARP if every cell is WITNESS;
  - NOT-SHARP at $N_0$ if cell $N_0$ is FORCED;
  - otherwise OPEN.
- Cells 2 and 3 come from T2(i). Cell 1 follows from the $N=2$ witness, since the $N=1$ grid is contained in the $N=2$ grid.
- Verdict text is generated from the labels, and only over green controls.

**Productivity test (§A.31), fixed now.** The unit counts as a gem if and only if either:
- a cell with $4\le N\le2r-1$ is decided (WITNESS or FORCED), or
- a threshold statement for all $r$ is proved, either way.

T1 together with T2(i) alone is ELABORATING.

## 8. Owner conditions and clearance

**Owner conditions** (#1059 comment 7453643987, verbatim) and where each is met:

| Condition | Where |
|-|-|
| "Record all results as conditional mathematical theorems within the specified finite model." | §3, How results are stated; §10 |
| "Keep all three hypotheses open. None is adopted as a physical premise." | §3. All of H0–H3 and P6 stay open; draft 1's three hypotheses are now H1–H3 |
| "Leave obligation (a) open and its scientific status unchanged." | Goal link; S7; §10 |
| "Do not decide O1 or adopt a formal target for obligation (d)." | The O1 row below; S7 |
| "Investigate whether the proposed bound on N is sharp, including counterexamples and weaker sufficient conditions." | T2, T3 |
| "Explicitly distinguish exclusion of nonmonomial dynamics for alternative exponents from a physical derivation of the Born rule." | §4, Exclusion, not derivation |
| "Preserve all existing deferrals and suspensions outside this bounded scope." | The table below |
| "Where feasible, investigate whether the mathematical hypotheses themselves can be weakened or derived from existing OI results, without introducing new physical assumptions." | T5 |

**Clearance from deferred and suspended items.**

| Item | Why the unit does not touch it |
|-|-|
| #1082 measure analysis (paused); C-1 of `PREREG-C1.md` (unfrozen, unrun) | No measure is selected: $\mathcal P_N^{(p)}$ ranges over every counting law of denominator $N$. No hidden-sector law, branch or prior is chosen. `PREREG-C1.md` and its branch are neither read nor changed. This C-1 is distinct from BS-PLAN's C1 census, preserved through #1784 |
| PUR C2, C-MENU computations, E-1, R-SEL D2 correction | No menu, calibration, purification, preparation-across-settings or selector object is used, and no computation other than the §5 kernel checks |
| #1395, #1280, #1660 dispositions | Not read for decisions; nothing is disposed of |
| Coherent-evolution selection (suspended) | $A$ is an arbitrary linear map, quantified over, not an evolution of OI; the constraint on it is a statement about a hypothetical map class given $p$. The unit does not ask which evolution OI realizes and uses no `CoherentLift`, fibre-Gram or relating-evolution object. RESULT.md does not read T1 as a constraint on OI's relating evolution |
| BS-NL C2 (deferred) | Not used |
| O1 | The setting (a modulus-only power readout normalized on a finite, unsourced input set) is a mathematical object chosen for this question. It is not proposed as, ranked against, or offered as evidence for any O1 option, and RESULT.md does not compare it with them. No status of (a) is recorded; (a) stays "open, and kept on the list pending O1". The unit proceeds under the owner's authorization of the bounded exponent investigation under (a) (#914 comment 7447093116), of this thread (comment 7453478218), and to proceed without waiting for O1 (#1059 comment 7453643987) |
| O3 | The "compatible with records" branch is not used |
| O5 | BORN-1 (L1, L2, C2) is cited, not re-derived. T1 is labelled known mathematics (§4) |
| (b), (c), (d) | Not addressed. (c) is blocked on O-INS and is not entered |

## 9. Stops

- **S1.** A control of §6 fails: the labels it voids are not issued, and the unit reports.
- **S2.** A proof needs a hypothesis outside H0–H3 and P6 (a phase on the inputs, the full form of W6, a measure selection or a dense operation set). Stop and report the hypothesis; add nothing.
- **S3.** Continuing would touch an item of §8. Stop.
- **S4.** Resources: one file check above 20 minutes or 4 GB, or more than 3 days of Lean work without a new label. Stop and report the partial state.
- **S5.** A shared OIBridge definition is needed. Send the exact text to the coordinator; write nothing under OIBridge.
- **S6.** Before any novelty claim for a T2 or T3 result, check the literature for finite-sample and design-type versions of the Banach–Lamperti and Aaronson arguments. If the result is found, record it as known.
- **S7.** A result appears to bear on (a)'s status, or a sentence would describe a result as supporting or narrowing a target for (d). Report it as a conditional result for the owner, change no status, and write no such sentence.

## 10. Deliverables and review

- `BornExpThreshold.lean` and `RESULT.md` in this directory, on branch `research/bornsel-lean-1059-20261206`.
- RESULT.md records:
  - each theorem's exact statement as a conditional theorem within the §3 model, with its label;
  - the hypotheses each carries (H0–H3, and P6 where an exclusion reading is given);
  - the field it uses;
  - what remains open.
- It states that (a) stays open and its status is unchanged.
- One independent non-author review of the result precedes any landing. Landing is a separate owner decision (§A.46 item 8).
- No manuscript, ledger or status surface is changed. A result bearing on Main is reported to the coordinator for §A.25 handling.

## 11. §A.42 item 8 trace

| Reference | Used by | Classification |
|-|-|-|
| #914 comment 7453478218 (`amaybaum`, 2026-12-06) | authorization | provenance; quoted |
| #914 comment 7453648060 (`amaybaum`, 2026-12-06) | thread direction | provenance; quoted |
| #1059 comment 7453643987 (`amaybaum`, 2026-12-06T07:23:48Z) | authorization, conditions (§8) | provenance; quoted |
| #914 comment 7447093116 (`amaybaum`, 2026-12-05T22:50:01Z) | authorization of the exponent investigation; dependence-preservation condition (§3) | provenance; quoted |
| #914 comments 6567852459, 6567870091, 6567879365 (BORN-SRC-1) | §2 status of (a)–(d), O1, O3, O5, prior art, C4 | provenance; the statements used are quoted. The obligations' status on `main` is Main:18, :290 |
| #1059 body and comments | scope, deferrals | provenance |
| BORN-MIX `RESULT.md` | §2 (B-a, B-b1, B-b2 at :142, P6, P7 forms, W6); T5 | on `main`; model-reviewed, not established; context and a T5 source, never a premise (§A.46 item 7) |
| RELEV-AUDIT, JOINT-REASSESS, RECONCILE-18-2 | §2 context; T5 | on `main`; context only |
| Main:18, :212, :278–282, :290, :568 | §2, T5 | on `main` |
| Kernel names of §5 | reuse | on `main` at `4a2c1d9b` |
| Aaronson quant-ph/0401062 §2; Banach; Lamperti; Lyubich–Vaserstein 1993; Logiurato–Smerzi; Masanes–Galley–Müller | §2, §4, S6 | external literature, independently checkable |

No off-`main` content supports any target.
