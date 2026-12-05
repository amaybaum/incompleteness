# ENERGY-INV (#873): stage S2 checkpoint (CK-A, CK-B, CK-C)

## 0. Header

- **Frozen plan.** `ea0c350bf7c1adeaf9216efc8524f55fed72d226` (PLAN rev1, EVIDENCE rev1).
- **Base.** D is `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`. Line numbers are at D.
- **Stage.** S2 only: authority, freeze and re-pin, and sources. No derivation of S4, no control run of S3 and no label is recorded here.
- **Status.** Writer's checkpoint. Nothing here is established on `main`, and no premise is adopted (§A.50 item 6). E3 stays closed under decision N.

## 1. CK-A: authority

| Record | Author, time | Content, quoted |
|---|---|---|
| #873 c.7287260174 | `amaybaum`, 2026-11-30T18:03:09Z | "Authorize lightweight planning for ENERGY-INV and LAT-EXP, with independent plan review and separate execution approval." "E3 remains closed under decision N. H-GROW remains excluded, and the general #1169 restriction remains in force." |
| PR #1688 c.7287880046 | `amaybaum`, 2026-11-30T18:27:33Z | Records the independent non-author delta review of rev1 at `ea0c350b` against rev0 at `24f48bee`: "**ACCEPT**". Optional nit carried at freeze: "Any later amendment naming symmetry charges under T4b(ii) goes through the CK-B amend-and-re-review path." |
| #873 c.7288015351 (mirrored at PR #1688 c.7288015893) | `amaybaum`, 2026-11-30T18:33:07Z | "Approve execution of both ENERGY-INV and LAT-EXP at their independently accepted plan commits." "ENERGY-INV — Approved at `ea0c350b`." The OQ rulings follow this table. "The central scientific objective is to determine whether the underlying dynamics possesses a physically meaningful conserved energy, rather than merely a mathematical invariant." "No new physical premise is adopted, and E3 remains closed under decision N." |
| #1014 c.7287618500 | `amaybaum`, 2026-11-30T18:17:04Z | SUBSTATE-1 accepted at `e2fbc164`: "Preserve the precise scope of AW-E and the no-gap theorem." "No new premise is adopted." |

**Owner rulings on the plan's questions** (#873 c.7288015351, quoted):
- "OQ-1 — Scope: Accept the scope recorded on #873."
- "OQ-2 — Dimensions: Three dimensions as the primary target, two where the argument transfers, and one for controls only."
- "OQ-3 — #1169 restriction: Keep the investigation on the substratum side. No gravitational coupling mechanism is authorized."
- "OQ-4 — Computation: Approve both bounded exact computations E1 and E2, locally, without CI."
- "OQ-5 — AW-E: Use the accepted SUBSTATE-1 result within its precise scope. Do not generalize its theorem."
- "OQ-6 — Location: Accept the existing directory and branch."
- "OQ-7 — SM:292: Re-check and report the inconsistency. No manuscript correction is authorized yet."

**Lane and writer.** The same record assigns lane 3, "writer the plan writer", with checkpoints S2 to S5 committed in order and each stage stopping for the coordinator.

**CK-A: met.**

## 2. CK-B: freeze and re-pin

**The frozen files.**

| File at `ea0c350b` | Blob | SHA-256 |
|---|---|---|
| `PLAN.md` | `8bd04b8da67b774be026dc53a40630c6db764c89` | `74fe50176c415fd55e6d43b13fe40e8d50c88b5560a8aa39f68cc06d786a604e` |
| `EVIDENCE.md` | `871c6c062a51ba8e74e4467d2fa1a21242abc3e9` | `8ebadf1099b2f911a6ee1f2f1dea7c5f6b64c480d2835040ce47b5dfd06f8093` |

- **Branch.** At 2026-11-30T18:36:25Z the repository API reports `research/energy-inv-873-20261130` at `ea0c350bf7c1adeaf9216efc8524f55fed72d226`. Its history from D is linear: D, then `24f48bee` (rev0), then `ea0c350b` (rev1).
- **`main`.** At the same time the API reports `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`, which is D.
- **Cited lines.** Because `main` equals D, every line the plan cites is unchanged: SM:292, :294, :296, :298; Main:298, :370, :738; GR:58; Sub:135. The same holds for the cited records on `main`: R1-INF RESULT :66 and :212–:245; G3-HOM RESULT §1.2; ct3 :32; C-ENV REPORT Node 4 and PRESERVATION §3; G3-W1 RESULT; O-ACC2 EVIDENCE :58–:70.
- **Amendment.** None is needed.

**CK-B: met.**

## 3. CK-C: sources before first use

### 3.1 Literature read

| Key | Source read | Status |
|---|---|---|
| P02 | M. Pivato, "Conservation Laws in Cellular Automata", arXiv:math/0111014v2 (published in Nonlinearity 15, 1781–1793, 2002) | Read first-hand: §1 (Proposition 3, Corollary 4), §5 (Proposition 9), §6 (Propositions 11–12) and §7 |
| KT15 | J. Kari, S. Taati, "Statistical Mechanics of Surjective Cellular Automata", arXiv:1311.2319v3 | Read first-hand: §2.1 (Lemma 2), §2.3 (Proposition 4), §2.5 (Proposition 13), §4.1 (Propositions 37 and 40, Example 38) and §4.2 (Theorems 41–42) |
| HT91 | T. Hattori, S. Takesue, Physica D 49, 295–322 (1991) | **Not read.** The publisher refused access. Under PLAN §4.1 no step rests on it |
| FKT11 | E. Formenti, J. Kari, S. Taati, Natural Computing 10 (2011) | **Not read.** No open copy was found. Not used |
| T87 | S. Takesue, PRL 59, 2499 (1987) | **Not read.** Not used. It was planned only as T4b background |
| Secondary | G. Caterina, B. M. Boghosian, arXiv:0807.3046v1 | Read. It reports that HT91 gives finitely many linear conditions for additive conserved densities in one dimension, phrased as discrete current laws. This is a secondary report about HT91, not a substitute for reading it, and no step rests on it |

### 3.2 The current theorem (T3) and the dimensions it covers

- **HT91.** It is not read, so its current theorem is not confirmed. The secondary report places it in one dimension.
- **P02, Propositions 11–12.** These cover X = ℤ only. For φ ∈ C(F; ℕ), a single-site density, the flux ~I_z depends only on a|_{B+z}, a finite-range current. With Proposition 5's recoding, this extends to real single-site densities.
  - Single-site in P02 means a function on the alphabet A. A density of range r ≥ 1 on the full shift is not directly of that form: its block presentation is a subshift, not a full shift, and P02's Proposition 3 changes single sites freely.
  - §7 states that the displacement construction "is inapplicable to the case X = ℤ^D, D ≥ 2".
- **KT15, §4.1.** This works over ℤ^d for local observables on strongly irreducible shifts of finite type. It defines local conservation as f∘Φ − f ∈ K(X, σ) (equation (51), a continuity equation with local flows h_i), and states: "If X is a full shift, it is known that every conserved local observable is locally conserved. The proof is similar to that of Proposition 4." No proof is given in the text.
- **Finding.** In every dimension, the existence of a finite-range current is a published statement (KT15) but not a proof read here. In one dimension it is proved for single-site densities (P02).
- **Consequence under PLAN §2.3 (T3).** Wherever a T2 density is found, T3's current is constructed directly (E2), and its range and non-uniqueness are reported. Otherwise T3 is UNDECIDED for that density. KT15's statement is recorded as literature support only.

### 3.3 Conservation on tori against the infinite lattice

**What the sources state.**
- **P02, Corollary 4 and Proposition 9 (1) ⇔ (2).** For a single-site φ, for any discrete abelian X: conservation on finite-support configurations is equivalent to conservation on every finite quotient X̃ in which B⁽²⁾ = B + B maps bijectively. For X = ℤ^D and B = [−B…B]^D, this includes the M-periodic configurations for any M > 4B, and conservation is equivalent to conservation on them.
  - Conservation there is defined on configurations of finite support relative to a vacuum, after the constant shift of Proposition 5.
  - The range-r caveat of §3.2 applies here too.
- **KT15.** Conservation means ∆_f(Φx, Φy) = ∆_f(x, y) for asymptotic pairs. Proposition 37 makes it equivalent to (Φπ)(f) = π(f) for every shift-invariant probability measure π.
- **HT91.** Not read.

**What the plan needs.**
- PLAN §2.2 defines conservation on every torus, and Lemma P makes the threshold L₀ irrelevant. Neither D1 nor E1 depends on the infinite-lattice equivalence; PLAN §4.1 already states this for E1.
- The equivalence is needed only to apply a literature statement about the infinite lattice to a torus-defined density. At present that is KT15's current statement (§3.2), which is not used as proof.

**Hand sketch of the one direction that would be used** (to be written in full at S4 only if T3 is reached for a T2 density):
- Let x and y be asymptotic, differing inside a finite D.
- For L larger than the diameter of D plus twice the rule and window ranges, periodize both with period L.
- The difference of torus totals equals ∆(x, y) before the step and ∆(Fx, Fy) after it.
- So torus conservation implies conservation for asymptotic pairs.

**Finding.** The plan's torus-based definitions are consistent with P02 for single-site densities. For range r ≥ 1, the infinite-lattice equivalence is not taken from the literature read, and the plan does not need it except as stated above.

### 3.4 The trivial-space lemma

**What the sources state.**
- **P02.** Not treated. Its densities are single-site, so no coboundaries arise.
- **KT15.**
  - Lemma 2(b): C(X, σ), the closure of the span of the g∘σ^i − g, is the annihilator of the shift-invariant probability measures.
  - Proposition 13: ∆_f = ∆_g if and only if π(f) = π(g) + c for every such π.
  - §4.1 calls f "trivially locally conserved" when f − c ∈ K(X, σ), the local coboundaries. That a local observable with ∆_f = 0 is in fact c plus a local coboundary is covered for full shifts by the same "it is known" statement, without proof in the text.
- **HT91.** Not read.

**Finding.** The literature read gives the lemma only in closure form (KT15, Lemma 2 with Proposition 13). The local form, with the coboundary range that PLAN §2.2 fixes, is not taken from the literature. D1 proves it at S4.

**Hand sketch of the planned D1 argument** (not a result; written in full and checked at S4):
1. Expand ρ on the box W = {0, …, r}^d in characters χ_κ, κ ∈ ((ℤ/qℤ)²)^W.
2. On a torus with L > 2r + 1, the total is Σ over translation classes [κ] of C_[κ]·S_[κ]. Here C_[κ] sums ρ's coefficients over the translates of κ that lie in W, and S_[κ](s) = Σ_x χ_κ(σ^x s).
3. For distinct nonzero classes, the S_[κ] are sums over disjoint sets of distinct torus characters, so they are linearly independent and non-constant. Hence the total is constant if and only if C_[κ] = 0 for every nonzero class.
4. If C_[κ] = 0, then ρ minus its constant term is a combination of differences χ_{σ^y κ} − χ_κ with both supports in W. A monotone lattice path from 0 to y keeps every intermediate support inside the box, so each step is g∘σ_j − g with g of range r − 1 in direction j and r in the others. That is the §2.2 span.
5. Real coefficients: conjugate characters pair up.
6. Lemma P extends the statement to every L.

**E1 is unaffected.** Its certificate places the §2.2 generators inside the solution space by construction (PLAN §4.2). If the lemma failed at some window, E1 could report a spurious CANDIDATE, never a false NONE-AT-RANGE-r.

### 3.5 D2, re-derived by hand

**Setting.**
- Single-site characters are χ_(a,b)(u, v) = exp(2πi(a·u + b·v)/q), with dual patterns a, b in R = F_q[x_1^{±1}, …, x_d^{±1}] (q prime). A translation acts on a pattern as multiplication by a monomial.
- A = α Σ_j (x_j + x_j⁻¹) is invariant under x ↦ x⁻¹.

**Step 1, the dual map.**
- χ_(a,b)(F(u, v)) = exp(2πi(a·v + b·(Av − u))/q) = χ_(−b, a + Ab)(u, v).
- So F̂ = [[0, −1], [1, A]] on (a, b), with trace A and determinant 1, and F̂² = AF̂ − I.

**Step 2, the trace of the n-th power.**
- From Cayley–Hamilton, D_n := tr F̂^n satisfies D_0 = 2, D_1 = A and D_{n+1} = A·D_n − D_{n−1}. Also det F̂^n = 1.
- So det(F̂^n − μ) = μ² − D_n μ + 1. No diagonalizability is used.
- By induction, D_n = A^n + Σ_{k≥1} c_k A^{n−2k} with integer c_k.

**Step 3, the eigenvector condition.**
- Suppose κ ≠ 0 and F̂^n κ = x^y κ, with n ≥ 1. R is a domain, so this needs det(F̂^n − x^y) = 0 over its fraction field.
- That gives x^{2y} − D_n x^y + 1 = 0, so D_n = x^y + x^{−y}: at most two monomials, and one if y = 0.
- A scalar unit c·x^y gives the same bound.

**Step 4, counting monomials.**
- In A^n = α^n (Σ_j (x_j + x_j⁻¹))^n, the monomial x_j^{±n} arises only by choosing x_j^{±1} in every factor, so its coefficient is α^n ≠ 0 (α a unit).
- Every monomial of A^{n−2k} with k ≥ 1 has ℓ¹-degree at most n − 2, so none of them cancels x_j^{±n}.
- Hence D_n has at least the 2d monomials x_j^{±n}.
- For d ≥ 2 that is at least 4 > 2, a contradiction. So no nonzero dual pattern satisfies F̂^n κ = x^y κ, for any n ≥ 1, y and prime q, with α a unit.

**Method check (C-D2's known answer, verified by hand here; the S3 control is still run).**
- For d = 1 and α² = 1: t² − α(x + x⁻¹)t + 1 = (t − αx)(t − αx⁻¹).
- So F̂ has eigenvalues αx^{±1}, and F̂^n with α^n = 1 has monomial eigenvalues x^{±n}. The argument does not exclude d = 1, as required.
- d = 1 with α² ≢ 1 is not decided by Step 4. Under OQ-2, d = 1 is used for controls only.

**Agreement with C-ENV.** This agrees with C-ENV's Proposition 4.1 and Corollary 1.2 (REPORT.md Node 4) as a re-derivation. C-ENV is not cited as support.

**Not covered here.** D2 is the algebraic step only. The reduction from T2 densities to such κ is D1, at S4.

### 3.6 Other sources checked

- **KT15, Theorems 41–42.** As read here, they match R1-INF's citation in EVIDENCE S9.
- **KT15, §4.1 after Example 38.** It notes that cellular automata with non-constant invariant local observables have infinitely many independent conservation laws, which "has been suggested as the reason behind the 'non-physical' behavior" of such automata. This is background for T4b(ii); no step rests on it.

**CK-C: met, with these scope findings:**
- HT91, FKT11 and T87 are not read and not used.
- T3 rests on direct construction (E2), not on the literature (§3.2).
- The trivial-space lemma and the torus-against-lattice equivalence are not taken from the literature in local, range-r form. The first is proved in D1; the second is not needed beyond §3.3.
- D2 is re-derived (§3.5).

## 4. AW-E under OQ-5

- **Source.** SUBSTATE-1, accepted at `e2fbc164faf241989d47dad3eb6b42a0e2486755` (#1014 c.7287618500). Its CK-4.md marker AW-E states that a conserved additive energy with a nonconstant visible part coexisting with hidden influence on V "does not exist in this scope":
  - "the free linear wave map";
  - "the class 𝓔, with e_V constant on cells and E_B continuous or square-integrable";
  - "two-cell readouts (NG-R covers any two-cell interval partition)";
  - "NG-p only within its listed scope (p = 2; L = 3, 4, 5; the listed readouts and splits)".
- **Use.** T4e (report-only) cites that statement only within that scope.
  - NG-R concerns the continuum lift of the wave map and is not applied to the exact mod-q rule.
  - NG-p is cited only at p = 2, L = 3, 4, 5, with its listed readouts and splits.
  - No step generalizes either theorem.

## 5. Off-`main` trace (§A.42 item 8), S2

| Reference | Used for | Classification |
|---|---|---|
| `24f48bee`, `ea0c350b` and this checkpoint, on `research/energy-inv-873-20261130` | The unit's own plan and checkpoint | The unit's own records, off `main` until it lands; the landing carries them |
| SUBSTATE-1 at `e2fbc164` (PR #1684, not merged) | AW-E scope for T4e | Provenance; T4e is report-only and no label rests on it |
| GRAV-PHYS at `17cef481` | The origin of the gap | Provenance (EVIDENCE §4) |
| Owner and review comments (§1) | Authority | Provenance of authority, quoted with author and time |
| External literature (§3.1) | CK-C | Literature [O], read where stated; no step rests on an unread source |

## 6. Next

- **S3, controls.** These are committed in a separate commit before any label. Lemma P is written and hand-checked before any E1 run. E1 and E2 run locally under OQ-4.
- **No change to the frozen plan.** Under the carried provision, any amendment naming symmetry charges under T4b(ii) goes through CK-B's amend-and-re-review path.
