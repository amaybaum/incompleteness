# P8⁺ under #914: the one-sided separating condition for the native LCA at T, plan (rev 1)

**Standing.**
- Bounded plan, paper-only, model-written by the drafting agent. It authorizes, adopts and establishes nothing.
- It succeeds unit P8 (#914, PR #1675), whose report at `91165c7b` the owner accepted (#914 c.7280723092). P8 refuted the literal hypothesis of Pivato–Yassawi II Proposition 8 at T and left undecided the route its plan permitted for PROVED: P8⁺, with PY's `u₀` step reproduced (P8 REPORT §7.3, §8). This unit decides that route.
- Rev 1 answers the independent review of rev 0 at `6c8c2a28` (REVISE: required 1–3, three nits). It restates obstacles O1 and O2 from the case analysis (§3, §10), separates the consequence texts of rules 3(a) and 3(b) (§2, §6), scopes C-EX10⁺'s VOID criterion (§4), removes Lemma U from PROVED-P8⁺'s lemma condition, adds a VOID rule for inconsistent claims (§6), and cites link 2's H1 and H2 from P8 REPORT §1.6 (§2, §13). It also discloses the writer's planning-time hand checks at N = 3 and N = 4, unreviewed and to be re-checked in execution (§10). Rev 1.1 applies the two nits of the rev 1 acceptance (rule 1 wording; this summary). Nothing else changes.
- Authority: owner `amaybaum`, #914 c.7280723092 (recorded 2026-11-30T14:01:42Z; the owner's message 2026-11-30T14:00:15Z), quoted in EVIDENCE Standing. The record lists lane 2 as "P8⁺ (planning, then execution after independent acceptance, as for P8)" and keeps "E-ENUM remains unauthorized". The owner's outcome definitions and lane objective, quoted in EVIDENCE Standing, are cited from their #914 record: #914 c.7280910024 (owner `amaybaum`, messages of 2026-11-30T13:57:22Z and 14:00:15Z). Writer: Claude (same record).
- No new physical premise is introduced. P8⁺ is a statement in mathematics about the unchanged native rule, as P8 was (#914 c.7277927374). §A.29's support levels for physical assumptions therefore have no object here; the downstream physical readings (§2) keep the support levels their own records state.
- No manuscript, census, registry or Issue edit. No computation, enumeration, simulation or Lean.
- Base: `main` at `c5f36e50`. Inputs: EVIDENCE.md beside this plan; P8's PLAN and EVIDENCE rev 1.1 at `ab365e20` and REPORT at `91165c7b` (off `main`); A3-READ at `9ee5726e` (off `main`).
- Location: `verification/programmes/oi-qm/reconstruction/p8plus-914-20261130/`, branch `research/p8plus-914-20261130`.

**Goal link (§A.47).**
- #914 (Foundational) and #1059 part (b). Lane 2's objective, set by the owner: "Resolve Haar convergence."
- The unit decides whether P8⁺, the condition from which PY's proof of Proposition 8 derives diffusivity, holds for the native LCA at T (or a power), fails, or stays undecided.
- That decides, or leaves, the route to diffusivity of `F` at T on which A3's row C and the restated conditionals of RECFORM-2 (Q-B, SF-3) rest. MIX-PHYS is deferred until this unit reports (#914 c.7280802292).
- No outcome is expected (§10).

## 1. Objects (fixed now)

**Reused unchanged from P8 PLAN §1 (rev 1.1, `ab365e20`).**
- The LCA `F` at T `= (2, 1, 3)` on `𝒜 = (ℤ/2)²` over `ℤ³`; `M = [[0, 1], [1, Δ]]`, `Δ = Σ_j (T_j + T_j^{−1})`; `s_0 = 0`, `s_1 = 1`, `s_{n+1} = Δ s_n + s_{n−1}`; `S_n = supp s_n`; `E = {±e_1, ±e_2, ±e_3}`.
- The coefficient `g^{(N)}_m` of `F^N`: `diag(s_{N−1}(m), s_{N+1}(m))` if `|m|_1 ≡ N`, `antidiag(s_N(m), s_N(m))` otherwise (L0).
- The automorphism and whole-coefficient-zero tests (L0). The whole matrix must vanish at `w − v`, not one entry.
- The definitions of diffusive and V-separating, and Proposition 8, quoted from PY II §2.3. "Density 1" is natural density on `ℕ`.
- Reduction (b): diffusivity of `F^K` for some `K ≥ 1` implies diffusivity of `F`. It is checked before use, as P8 PLAN §1 requires (in Lemma U below).

**Shift convention (fixed now).** `(σ^u a)_n = a_{n+u}`, so `(F^N a)_n = Σ_m g^{(N)}_m a_{n+m}`. Execution checks this against PY II's text. For `F` at T the choice is immaterial (Lemma S); for Example 10 it is matched to PY's.

**The half-space.** `v ≻ 0` iff the first nonzero coordinate of `v ∈ ℤ³` is positive. `H = {v ∈ ℤ³ : v ≻ 0}`. `E⁺ = E ∩ H = {e_1, e_2, e_3}`.

**P8⁺(F^K) (the exact statement, fixed now).** For an integer `K ≥ 1`: for every finite `V ⊂ H` and every `R ∈ ℕ` there is a set `J⁺_K(V;R) ⊂ ℕ` of natural density 1 such that, for each `j ∈ J⁺_K(V;R)`, with `N = Kj`, there is `W ⊂ ℤ³` with `card W > R` satisfying both:
- `g^{(N)}_w ∈ Aut(𝒜)` for every `w ∈ W`;
- `g^{(N)}_{w−v} = 0` for every `w ∈ W` and `v ∈ V`.

**P8⁺ (the unit's target).** P8⁺(F^K) holds for some `K ≥ 1`. The report names the `K` used.

**Permitted reductions.** Only these, each checked where used:
- (a⁺) Cofinality: it suffices to construct the sets for an increasing sequence `R_k → ∞` and finite `V_k ⊂ H` with every finite `V ⊂ H` contained in some `V_k`, with no translation. A `V_k`-separating set is `V`-separating for `V ⊂ V_k`.
- (b) as above.
- (s) The symmetries of Lemma S.

Any other reduction needs its own proof.

## 2. Outcomes (preregistered; first match, §6; verdict text generated from what is shown)

The owner's definitions govern (quoted in EVIDENCE Standing): PROVED "Establishes the sufficient condition for Haar convergence"; REFUTED "Rejects P8 without necessarily rejecting Haar convergence"; INCONCLUSIVE "Leaves the question unresolved"; and "Any independently established convergence or non-convergence result should be reported separately." Three things are kept apart: proving P8⁺, refuting P8⁺, and establishing convergence or non-convergence independently of P8⁺ (the separate slot, §7).

- **PROVED-P8⁺.** A complete paper proof of P8⁺(F^K) for a named `K ≥ 1`, with every lemma of the route (§3) other than Lemma U at status PROVED and every control of §4 green. Lemma U's status governs link 1 only.

  Consequences, as a chain whose links each carry their own status in the report:
  - *Link 1, P8⁺ ⇒ diffusivity of `F` at T:* Lemma U. Holds only if Lemma U is PROVED; otherwise the report states PROVED-P8⁺ with link 1 open, and no consequence below is stated.
  - *Link 2, diffusivity ⇒ convergence to Haar:* PY II Theorem 3 [O] with H1 and H2 as re-read in P8 REPORT §1.6 (S1, exact algebra on the local map; S2, PY I Prop. 5 and 6 with the full-support marginal). For every Bernoulli start with parameter in `(0,1)` on both slices, `F^j_* β` converges to product Haar along a density-one set, and in Cesàro mean (P8 PLAN §2). Link 2 is a citation; it is stated as established only once #1675 is on `main` (§13).
  - *Link 3, downstream:* by citation of P8 PLAN §2 and P8 REPORT §0. A3 at T routes to row C; IL-A3 adds no non-Haar law; 𝒬's last entry closes (O-ACC2 S1⇐); RECFORM-2's Q-B and SF-3, restated conditional on diffusivity of `F` at T, become unconditional. Full-sequence convergence is not covered (P8 PLAN §9).
- **REFUTED-P8⁺.** For every `K ≥ 1`, an explicit finite `V_K ⊂ H` and `R_K` such that `{j : F^{Kj}` has no `V_K`-separating set of size `> R_K}` has positive upper density, shown completely. Or, rule 3(b) of §6, a non-diffusivity result established in the separate slot together with Lemma U PROVED, by contraposition; the verdict text then names that result as its source.

  Consequence, by the form shown:
  - *Rule 3(a):* P8⁺ is rejected. Diffusivity of `F` at T and convergence to Haar are not rejected; failure of a sufficient condition is not non-convergence. A3 stays undecided (row B), and RECFORM-2's Q-B and SF-3 stay conditional on diffusivity, which stays undecided unless the separate slot decides it.
  - *Rule 3(b):* "P8⁺ rejected as a corollary of the separately reported NON-DIFFUSIVE result. Convergence in density to Haar fails for every Bernoulli p ≠ 1/2; the Cesàro limit is undecided; A3 stays row B." The NON-DIFFUSIVE result keeps its own section (§7).

  A refutation for some `K` only (for example `K = 1`) is a lemma result reported under INCONCLUSIVE, since P8⁺ is existential in `K`.
- **INCONCLUSIVE.** Neither of the above. The report names the first open step. Consequence: nothing changes; A3 stays row B; the conditionals stay conditional. INCONCLUSIVE is never read as evidence against P8⁺, diffusivity or convergence to Haar.
- **VOID.** A failed control (§6, rule 1). Nothing changes, and the result is not evidence either way.

## 3. Route (preregistered)

**Reused lemmas, cited and not re-proved** (P8 REPORT at `91165c7b`, independently reviewed, accepted at #914 c.7280723092):

| ID | Statement | Source | Layer |
|---|---|---|---|
| L0 | `M^N` form, parity of `S_n`, coefficient form, automorphism and whole-zero tests | P8 REPORT §2 | exact algebra |
| L1–L3, L3′ | Doubling identities; Frobenius; `S_{2n} = E + 2S_n`, `S_{2n+1} = 2S_n ⊔ 2S_{n+1}`, no cancellation; membership tests | P8 REPORT §2 | exact algebra |
| Lemma N | Neighbour filling: for `k ≥ 1`, `z ∈ S_{k−1}` has some `e ∈ E` with `z + e ∈ S_k` | P8 REPORT §3 | exact algebra + paper derivation |
| Theorem R | For `N ≥ 1`, every automorphism site has a nonzero coefficient at `w − v` for some `v ∈ E`; cases (a)–(d) | P8 REPORT §3 | exact algebra + paper derivation |
| L5 | Density 1 of the `N` whose binary expansion contains a fixed word `r` times at positions `≥ L` | P8 REPORT §4 | paper derivation |

**New lemmas of this unit:**

| ID | Statement | Planned status | Layer |
|---|---|---|---|
| S | Symmetry. `g^{(N)}_{−m} = g^{(N)}_m`, and `g^{(N)}` is invariant under permutations and sign changes of coordinates. Hence `W` is `V`-separating iff `−W` is `(−V)`-separating, and likewise under the coordinate symmetries; P8⁺(F^K) is the same statement for `−H`, for any coordinate order of the lexicographic order, and under either shift convention | Due; short | exact algebra |
| U | Sufficiency, reproducing PY's `u₀` step. If P8⁺(F^K) holds for some `K ≥ 1`, then `F` is diffusive. Three parts: (U1) for nontrivial `χ` with support `U`, take `u₀` the lexicographic minimum of `U` and `V = (U − u₀) ∖ {0} ⊂ H`; a `V`-separating `W` for `F^N` gives `rank[χ ∘ F^N] ≥ card W`, the site character at `u₀ + w` being `χ_{u₀} ∘ g^{(N)}_w ≠ 1`; (U2) from density-one sets `J⁺_K(V;R)` for each `R` to one density-one set along which the rank tends to infinity; (U3) from `F^K` to `F`, using that `F` is invertible (`det M = 1` in `R`), so `χ ∘ F^r` is nontrivial for each `r < K` | Due; a reproduction of PY II's proof [O] in full | paper derivation |
| L4⁺ | Isolation for one-sided `V` (the core). For each finite `V ⊂ H` (by (a⁺), for a cofinal family `V_k ⊃ E⁺`) and each `R`, a finite constrained family of binary words such that every `N = Kj` whose expansion contains it has more than `R` sites `w` with `g^{(N)}_w` an automorphism and `g^{(N)}_{w−v} = 0` for all `v ∈ V` | OPEN | paper derivation |
| L6⁺ | Assembly: L4⁺ and L5 give P8⁺(F^K); with Lemma U, diffusivity | Citation + paper derivation | paper derivation |

Lemma U and Lemma S are written first, after the controls: if the sufficiency link fails, the verdict on P8⁺ does not bear on diffusivity, and the report says so before L4⁺ is attempted.

**Known obstacles (each binds L4⁺).** O1 and O2 are plan derivations from L3, L3′ and Lemma N, raised in the review of rev 0; execution re-derives them before use, and they carry no weight until then. Every cofinal family in (a⁺) eventually contains `E⁺`, so what binds every `V ⊇ E⁺` binds P8⁺.
- *O1, odd `N`: no site for `V ⊇ E⁺` [plan derivation].* Let `N = 2k + 1`.
  - Antidiagonal sites, case (a) of Theorem R: every automorphism site has `g^{(N)}_{w−v} ≠ 0` for every single `v ∈ E` (P8 REPORT §8).
  - Diagonal sites, case (b): an automorphism site has `w ∈ S_{2k} ∩ S_{2k+2}`, so `w = e + 2m` with `m ∈ S_k` and `w = e″ + 2m″` with `m″ ∈ S_{k+1}`. Parity forces `e″ = −e` and `m″ = m + e`. Then `w − e = 2m ∈ S_N` and `w + e = 2m″ ∈ S_N`, so the antidiagonal entry is nonzero at both `w − e` and `w + e`, and one of `±e` lies in `E⁺`.
  - Hence for `V ⊇ E⁺` no odd `N` has a `V`-separating site, and P8⁺(F^K) fails for every odd `K`, with `V = E⁺`, `R = 0` and the odd `j` as the bad set. Any PROVED route needs even `K`.
- *O2, even `N`: the remaining room for `V ⊇ E⁺` [plan derivation].* Let `N = 2k`.
  - Diagonal sites, case (d), `w = 2z`: if `z ∈ S_k`, then `−e + 2z ∈ S_N` for every `e ∈ E`, so the site binds like case (a) and is unusable. The other automorphism sites have `z ∈ S_{k−1} ∩ S_{k+1}`, and `g^{(N)}_{w−e_j} = 0` requires `z − e_j ∉ S_k` for every `j`.
  - Antidiagonal sites, case (c), `w = e + 2m` with `m ∈ S_k` (`e` unique, L3′): `w − e = 2m` has a nonzero diagonal entry, so `e ∈ −E⁺` is required; `w + e = 2(m + e)` has zero coefficient only if `m + e ∉ S_{k−1} ∪ S_{k+1}`.
  - These are necessary conditions for `V = E⁺`. Every other `v ∈ V` remains to be checked.
- *O3, what PY's example uses.* In Example 10, PY work with `F²` and diagonal sites at even exponents (case (d)), where the asymmetric `E = {1}` leaves room (P8 REPORT §7.2). At T, `E = −E` and Lemma N's `e′` can take either sign; whether the case (c) and case (d) room of O2 is nonempty for `V ⊇ E⁺` along a density-one set of even `N` is not known.
- *O4, the N = 3 witness.* At `N = 3` with `V = {e_1}`, `W = {±e_2, ±e_3}` is `V`-separating (P8 REPORT §8). These are odd-`N` diagonal sites (case (b)), and the forced vector for `w = e_2` is `e_2 ∈ E⁺`. The witness shows that room exists for some one-sided `V`; by O1 there is none at odd `N` for `V ⊇ E⁺`.
- *O5, G.* P8⁺ fails at G (C-G⁺). L4⁺ must therefore use `d ≥ 2` at a named step.
- *O6, cofinality.* `V_k` must eventually contain any finite subset of `H`, including vectors with negative later coordinates (for example `e_1 − e_2`). The whole coefficient must vanish at every `w − v`.

**Refutation routes (preregistered, so that REFUTED-P8⁺ is reachable).**
- *One-sided analogue of Theorem R.* Seek a fixed finite `V ⊂ H` (first `E⁺`, then `E⁺` together with short vectors of `H`) such that, for every `K`, every automorphism site of `F^{Kj}` has a nonzero coefficient at some `w − v`, `v ∈ V`, for `j` in a set of positive upper density.
- *Density failure.* Show that the separating sites that exist are bounded in number on a set of `N` of positive upper density, for every `K`.

**Size.** A lemma needing more than about 4 pages of new argument is OPEN, with the step named.

## 4. Controls (evaluated before any outcome; a failure gives VOID)

**Reused, green in P8** (P8 REPORT §1; same objects, so not re-run, §A.41): C-EX10 (L0–L3 reproduce PY's Example 10 coefficients), C-G, C-HAND, C-AUT, C-SPLIT, C-H12.

**New:**

| ID | Kind | Object | Known answer and source | VOID if |
|---|---|---|---|---|
| C-EX10⁺ | Positive control | PY II Example 10 at `p = 2`, `F²`, one-sided `V = (0 … 2V]` | P8⁺ holds there at even exponents: PY prove `F²` diffusive with diagonal sites satisfying "ϕ^{(2j)}_{2w} ≠ 0 ≠ ϕ^{(2j−2)}_{2w}" (PY II §4 [O], quoted in P8 REPORT §7.2) | A discrepancy traced to the unit's site test or to Lemma U. A discrepancy traced to PY's construction is a literature finding, reported, and the unit continues. Scope: the site test reproduces PY's equivalences (2) and (3) of Example 10, and one explicit instance (one `j`, a small one-sided `V`) is checked; Example 10 is not re-proved. Whether L4⁺ specializes to Example 10 is reported, not voided |
| C-G⁺ | Countercontrol | The native rule at G (`d = 1`), `V = {1} ⊂ H` | P8⁺ fails at G: every automorphism site `w` has `g^{(N)}_{w−1} ≠ 0` for every `N ≥ 1`, because supports fill whole parity intervals (P8 REPORT §1.2, which shows both `w ± 1`). Consistent with G not being diffusive (mover, A3-READ S3) | An argument of the report would also prove P8⁺ at G. The report names the step of L4⁺ that fails at G |
| C-R | Countercontrol | T with `V = E` | No `N ≥ 1` has a nonempty `E`-separating set (Theorem R) | A site construction of the report would also yield an `E`-separating site, that is, it does not use the one-sidedness of `V` |
| C-A | Countercontrol | Odd-`N` antidiagonal sites at T, `V ∋ e` with `e ∈ E` | Never `V`-separating (Theorem R case (a); O1) | The report uses such a site |
| C-W3 | Positive instance | T, `N = 3`, `V = {e_1}` | `W = {±e_2, ±e_3}` is `V`-separating (P8 REPORT §8) | The site test rejects it |

C-G⁺ and C-R are the decisive countercontrols. A proof that does not visibly fail at G, and visibly use the one-sidedness of `V` at T, is not accepted.

## 5. Skepticism pass (§A.31), required on PROVED-P8⁺ or REFUTED-P8⁺

Before either verdict, the writer records:
- that every site is checked against the **whole** coefficient at `w − v`, with both diagonal entries when `|w − v|_1 ≡ N`;
- that `J⁺_K(V;R)` is constructed for each `(V, R)` with natural density, and that `V` ranges over a family cofinal in the finite subsets of `H`, including vectors with negative later coordinates (O6);
- that only reductions (a⁺), (b) and (s) are used, each correctly;
- that Lemma U is reproduced in full, including (U2) and (U3), and that the shift convention used in Lemma U is the one used in the site test;
- that C-G⁺, C-R, C-A, C-W3 and C-EX10⁺ are green and the failing steps are named;
- for REFUTED-P8⁺: that the failure covers every `K ≥ 1`, and that the obstruction uses only necessary conditions of the automorphism property, in the direction P8 REPORT §7.1 records;
- that the conclusion is stated for T only.

## 6. Decision rule (first match)

1. **VOID** if a control of §4 fails, or if both PROVED-P8⁺ and NON-DIFFUSIVE (§7) are claimed: with Lemma U they are inconsistent, and Lemma U is a reproduction of PY's proof; the unit stops.
2. **PROVED-P8⁺** if §2's conditions hold and the §5 pass is recorded. The verdict text states the status of each link of §2.
3. **REFUTED-P8⁺** if (a) an explicit failure for every `K ≥ 1` is shown as §2 requires, or (b) the separate slot establishes non-diffusivity of `F` at T and Lemma U is PROVED; in case (b) the verdict text names the slot result as its source.
4. **INCONCLUSIVE** otherwise, naming the first open step, and listing any partial refutation (for some `K` only) as a lemma result.

Each verdict text states its consequence from §2 verbatim, for REFUTED-P8⁺ the text of the rule that fired. Under rule 3(a) and INCONCLUSIVE it states that diffusivity and convergence to Haar are not rejected and that A3 remains undecided (row B). Under rule 3(b) it states the rule 3(b) text of §2.

## 7. Separate slot: convergence or non-convergence established independently of P8⁺

Following the owner's instruction, any such result is reported in its own section of the report, with its own proof, evidence layer and status, and is never merged into the P8⁺ verdict. The one permitted connection is rule 3(b), stated in the verdict text as a derivation from the slot result. The unit does not pursue these results with the route budget; a result is recorded if the work on P8⁺ produces it, within the size limits of §9.

| Slot label | What it requires | Consequence, by citation |
|---|---|---|
| DIFFUSIVE-DIRECT | A proof that `F` at T (or a power) is diffusive by an argument that does not prove P8⁺ | Links 2 and 3 of §2. It does not prove P8⁺, which is sufficient and not necessary |
| NON-DIFFUSIVE | A nontrivial character `χ` and `R` with `rank[χ ∘ F^N] ≤ R` for `N` in a set of positive upper density (P8 PLAN §2, the REFUTED-DIFFUSIVITY form) | Convergence in density to Haar fails for every Bernoulli `p ≠ 1/2`; the Cesàro limit is not decided (P8 PLAN §2). With Lemma U, rule 3(b) |
| NON-HAAR-LIMIT-POINTS | Only with NON-DIFFUSIVE, and the inequality of P8 PLAN §2 (`µ̂_N[χ] ≥ 0` for all `N`, `≥ c^R` on a set of positive lower density) | No Cesàro limit point is Haar; A3 stays row B |
| OTHER | Any other convergence or non-convergence statement for A3 at T | Stated with its own scope |

## 8. Computation (not in this unit)

- Paper-only. E-ENUM remains unauthorized (#914 c.7280723092).
- **E-ENUM need, as a named obstacle only.** If L4⁺ stalls, the report names the specific combinatorial obstacle, for example: "for `V = E⁺` and even `N`, the joint sign pattern of the forced vectors of cases (c) and (d) along the binary expansion of `N` is not controlled". It then states what a bounded exact enumeration would inspect for that obstacle (the separating sites for `F^N` at `d = 3`, with `d = 1, 2` as controls, for `V = E⁺` and small extensions, for `N ≤ 2^k` with a preregistered `k`) and what it could and could not show: finite-range evidence that could guide L4⁺ or suggest a counterexample, never a proof of P8⁺ and never, by a finite-range absence of sites, its refutation. Any such enumeration needs separate owner authorization and its own preregistration; this unit does not start it.

## 9. Stop and size

- **Stop** at the first of: a failed control (VOID); Lemma U failing (reported; L4⁺ is then attempted only if the budget allows, and its verdict carries no diffusivity consequence); PROVED-P8⁺; REFUTED-P8⁺; the budget exhausted (INCONCLUSIVE).
- **Budget.** About 16 pages of argument; a single lemma at most about 4 pages of new argument. One plan review round and one acceptance, one argument, and at most two report reviews.
- **Evidence layer.** Every step is labelled exact algebra, paper derivation, citation [O] or conjecture. No kernel check. The report is a model-written paper derivation awaiting independent non-author review.

## 10. Disclosure

- No expectation is held on the outcome.
- Known in advance: O1 to O6, with O1 and O2 as plan derivations to be re-derived. The literal P8 fails at T for a local reason (Theorem R). For `V ⊇ E⁺`, cases (a) and (b) exclude every odd `N`, so any PROVED route needs even `K`; no `K` is preselected.
- Disclosed finite-range observations, not evidence (§A.22) and not enumeration under this unit: the reviewer of rev 0 reports that `E⁺`-separating sites at `d = 3` occur only at `N ≡ 0 (mod 4)` for `N ≤ 32`. Their absence at `N ≡ 2 (mod 4)` is an unproved finite-range observation. The drafting agent's unreviewed hand checks found no `E⁺`-separating site at `N = 3` (consistent with O1) and found `w = −e_1 + 2e_2` to be `E⁺`-separating at `N = 4`: a case (c) site with `e = −e_1 ∈ −E⁺`, `m = e_2 ∈ S_2` and `m + e = e_2 − e_1 ∉ S_1 ∪ S_3`, consistent with O2 and with the reviewer's observation. Execution re-checks them before any use.
- The P8 report found the anticipated distinguishing property (sparsity, `6^k` against about `8^k`) irrelevant to the obstruction (P8 REPORT §7.4). Sparsity is not assumed to help here either (§A.22).
- What P8⁺ leaves open even if PROVED: as P8 PLAN §9 records, it bears on PY's sufficient condition only, not on full-sequence convergence or on other rules.

## 11. What the unit does not establish

- No physical premise. P8⁺ is mathematics about the native LCA.
- PROVED-P8⁺ would not establish that H-PH is supported, that a record forms, that the stationary law is selected by the dynamics, or anything about non-A3 invariant laws (P8 PLAN §10).
- REFUTED-P8⁺ would not establish that `F` at T is not diffusive, or that A3 limits are non-Haar or fail to exist. INCONCLUSIVE establishes nothing.
- Nothing at `d = 2` beyond a diagnostic, nothing at G beyond the countercontrol, nothing for `q ≠ 2` or `α ≠ 1`, nothing about the rounded rule, R6, or Kari–Taati's conserved-density question. No manuscript changes.

## 12. Invariant to checkpoint (§A.41)

| Invariant | Checkpoint |
|---|---|
| P8⁺, `H`, the shift convention and the reductions fixed before any argument | §1 diffed between plan and report |
| Outcomes distinct; slot results kept apart except rule 3(b); failure never read as a negative | §2, §6, §7 verdict texts checked |
| Each consequence link carries its own status | §2 link statuses in the verdict text |
| Whole-coefficient zero, not one entry | §5 pass |
| The argument fails at G and uses one-sidedness at T | C-G⁺ and C-R name the steps |
| Positive control | C-EX10⁺ |
| P8 results reused, not re-proved | §3 table cites P8 REPORT sections |
| No computation or Lean | Branch diff: paper files only |
| No new physical premise | §11; the reviewer checks |
| Size within budget | Page count; lemma statuses |
| Off-`main` support traced | §13 table |

## 13. Off-`main` references (§A.42 item 8)

P8's branch `research/p8-914-20261130` (PR #1675) is not on `main` at the base. Each use is classified below. The gaps close when the cited records land on `main`; this unit's records do not land before them, or the citing claims are narrowed (§A.42 items 2 and 6).

| Reference | Attached to | Classification |
|---|---|---|
| P8 PLAN §1 at `ab365e20` | The objects, tests, definitions and reduction (b) reused in §1 | Support off `main`: a gap until #1675 lands. The P8⁺ statement itself is fixed in full here |
| P8 PLAN §2, §9, §10 at `ab365e20` | Consequence links 2 and 3; the slot's NON-DIFFUSIVE and NON-HAAR-LIMIT-POINTS forms; §11 | Support off `main` for the stated forms: a gap until #1675 lands |
| P8 REPORT §2–§4 at `91165c7b` | L0–L3, L3′, Lemma N, Theorem R, L5, cited as proved | Support off `main`: a gap until #1675 lands |
| P8 REPORT §1 at `91165c7b` | Reused green controls | Support off `main`: a gap until #1675 lands |
| P8 REPORT §1.2, §7.2, §8 at `91165c7b` | Known answers of C-G⁺, C-EX10⁺, C-R, C-A, C-W3; obstacles O1–O4 (O1 and O2 cite Theorem R's cases and L3′ as inputs) | Support off `main`: a gap until #1675 lands |
| P8 REPORT §7.3, §7.4 at `91165c7b` | The motivation for Lemma U; disclosure | Provenance: Lemma U is reproduced in full from PY II, and the disclosure uses no content as support |
| P8 REPORT §1.6 at `91165c7b` | H1, H2 in link 2 | Support off `main`: a gap until #1675 lands, and link 2 is not stated as established before then |
| A3-READ at `9ee5726e` | Origin of H1, H2 and of the mover at G in C-G⁺ | Provenance: link 2 rests on P8 REPORT §1.6's re-read, and C-G⁺'s known answer on P8 REPORT §1.2 |
| RECFORM-2 REPORT at `6796a9c3` | Link 3 (Q-B, SF-3) | Provenance for the consequence; a gap until it lands |
| #914 c.7280723092, c.7280089613, c.7277927374, c.7280802292, and the record of the owner's outcome definitions | Authority, outcome definitions, E-ENUM status, MIX-PHYS dependence | Provenance of authority |
| Review of rev 0 at `6c8c2a28`, including the reviewer's derivations and finite-range observation | Rev 1 changes; O1, O2; §10 disclosure | Provenance: O1 and O2 are re-derived in execution, and the observation is disclosed, not used |
| Pivato–Yassawi II, arXiv:math/0108083 | Definitions, Prop. 8 and its proof, Theorem 3, Example 10, reduction (b) | External; support |
