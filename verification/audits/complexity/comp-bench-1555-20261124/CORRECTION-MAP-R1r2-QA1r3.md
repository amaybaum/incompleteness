# Correction map: FEASIBILITY-R1 r1 → r2 and ADDENDUM-QA1 r2 → r3

**Review.** Independent review of `FEASIBILITY-R1.md` and `ADDENDUM-QA1-r2.md`: ACCEPT WITH CHANGES
(ChatGPT, relayed by the owner, 2026-11-24). Accepted by the reviewer: the scoped BLOCKED conclusion,
and the absence of an established dependency on the A1 retirement. Instruction: apply B1–B5 and the
F-1..F-8 dispositions; for Q-A1, narrow the X8 finiteness wording and restrict the
"unchanged classifications" statements; preserve the originals unchanged.

**Files.** The originals are unchanged:
- `FEASIBILITY-R1.md`: sha256 `3f597efa2a701e66c6d391aef101654c8f13d7edb7d389a282369c0de4e62f1a`
- `ADDENDUM-QA1-r2.md`: sha256 `c4d8a1aa7d211f3d44b20714fe6cbd24e1a7541ebc2add339b847919efb8f5c5`

The revised records are `FEASIBILITY-R1-r2.md` and `ADDENDUM-QA1-r3.md`. The diffs are
`R1-r1-to-r2.diff` (fourteen hunks) and `QA1-r2-to-r3.diff` (four hunks). Line numbers are
old → new. The outcome label, the eligibility verdicts per mechanism and the Q-A1 classifications are
unchanged.

**Shorthand.** "Theorem W's hypotheses" is written out in full in r2 (`MECH-1:467–478`): odd prime
`q`; the R-W identification; any finite protocol of N or N+NNB, adaptive or not, including
recombination of unregistered meters and reuse; every ancilla law with a quantum state as its R-W
image, covering P2 ready laws, the uniform carrier source and stabilizer mixtures. r2 adds the
further conditions its proof uses: P1 registration and P3 arming, H-PREP, and the `−v` sign
(#1193).

## 1. B2 verification against MECH-1 at `9deb6956`

The reviewer's reading is **confirmed**. Quotes from
`verification/programmes/oi-qm/reconstruction/mechanism-1-20261107/DESIGN.md`:

- **The criterion** (`:317–319`): "O2 Quantum capability. Pass iff no fixed product basis makes
  every available reversible encoded operation monomial, **or** the quarter phase is available."
  It must also pass C-COMP (`:320–321`).
- **The basis** (`:625–635`): "Let the **sector-adapted product basis** have, as each cell's position
  slot, its `E`-sector encoded slot ... So every available reversible encoded operation of
  bipartite N is monomial in this basis."
- **The counterexample** (`:637–640`): "**A different basis gives a different answer.** In the
  colour-blind basis, where every cell's position slot is `z`, the odd-tick edge step
  `z_1 += k x_2, z_2 += k x_1` is a CP Clifford that is **not** monomial. This is why O2 is stated
  without reference to a basis."
- **The verdict** (`:646–648`): "**Verdict for O2 within N (bipartite, odd prime `q`, adaptive):
  fails** under the basis-free criterion. The native reads are phase-sensitive, but every available
  reversible encoded operation is monomial in the sector-adapted basis."
- **The operational form** (Corollary S, `:593–597`): "No active cell ever has a determined mixed
  functional `a z + b x` with `ab ≠ 0`. The phase gate `P` ... is therefore unavailable." Lemma S
  assumes "`q` prime, a bipartite armed coupling graph, and any process of N, record feedback
  included" (`:578–580`). Lemma G (`:599–621`) gives `U(E_C) ⊂ E_C`, so `U = w(a)·μ(A ⊕ A^{−T})`.

So r1's "not monomial in the native read basis" was basis-dependent. The supported obstruction is
"no available operation escapes the common sector-adapted monomial representation" under the
stated conditions. r2 restates the ingredient through the first disjunct of O2, the mixer. The
second disjunct, the quarter phase, is a separate phase-gate route (B3). The operational
experiment is derived [W] from Corollary S and Lemma G.

## 2. FEASIBILITY-R1 r1 → r2

| # | Finding | Old lines | New lines | Change | Reason |
|---|---|---|---|---|---|
| 1 | header | 3–5 | 3–7 | Review standing, r1 hash, "applies B1–B5 and F-1..F-8" | instruction |
| 2 | B2 | 42–47 (§0 item 2) | 44–51 | Ingredient restated by MECH-1's basis-free O2 criterion with C-COMP; operational one-line form | the r1 definition could change with the basis |
| 3 | B2, F-1, B1 | 48–59 (§0 item 3) | 52–66 | "monomial in one common product basis, the sector-adapted basis"; Proposition C(d) restricted to Theorem W's hypotheses (in full); "decided on paper" replaced by "cannot supply a complexity-theoretic advantage", with objectives 2 and 3 not excluded and not assessed | basis precision; preserve the hypotheses; separate the three objectives |
| 4 | B4 | 60–65 (§0 item 4) | 67–75 | Exclusion of M0 holds whatever its memory; `Main:584` is a construction-specific bound, not a simulation lower bound; "no established advantage"; finite-`b` outcome-law bound open | construction bound, not a lower bound |
| 5 | B2, B3 | 66–76 (§0 item 5) | 76–91 | Layer-flow failure is not the impossibility of every interference mechanism; adds Corollary S (any prime `q`); Lemma G stated in the sector-adapted basis, with the colour-blind counterexample; the quarter-phase exclusion is a phase-gate result, not a mixer result | precision of the obstruction; S versus H |
| 6 | B1, F-2 | 100 (E6 row) | 115 | E6 recast as a foundational-track scope condition with "under its stated hypotheses" | E6 is a scope, not a theorem |
| 7 | B1, F-2 | 102–104 | 117–131 | E6 paragraph recast; new "Scope of the round" separating objectives 1–3; Round 1 assesses objective 1 only, not the applied-simulation track | three objectives distinguished |
| 8 | B4 | 153 (M0 row) | 180 | "whatever its memory cost"; "construction-specific capacity bound ... not a lower bound on simulation" | as #4 |
| 9 | B2, F-1 | 155 (M2 row) | 182 | Lemma G as the common sector-adapted monomial representation; colour-blind quote; Corollary S; Proposition C(d) "under Theorem W's hypotheses" | as #2, #3 |
| 10 | B2, B1 | 184 (§4 table, M2 E6) | 211 | "fails (foundational scope)"; monomial in the common sector-adapted basis; under Theorem W's hypotheses | as #3 |
| 11 | B2 | 196–197 (§4 bullet 1) | 223–227 | Mixer absence stated in the basis-free sense; the obstruction is the common monomial representation | B2 |
| 12 | F-3, B1, B3 | 198–206 (§4 bullet 2) | 228–240 | Theorem W's hypotheses in full; "no experiment ... can decide MATCH versus ADVANTAGE" narrowed to "no complexity-theoretic advantage (objective 1)" within those hypotheses; objectives 2 and 3 not excluded | F-3 disposition |
| 13 | F-8 | 214–215 | 247–248 | [W] note restricted to objective 1 and Theorem W's hypotheses | F-8 disposition |
| 14 | B2 | 221–227 (§5 Statement) | 254–276 | Basis-free statement quoting O2; colour-blind counterexample; the unavailable rung-1 experiment specified (sector-determined preparation, reversible sector change or mixed functional, phase setting, reversible recombination, phase-dependent read), with Corollary S and Lemma G as [R] and the derivation as [W]; preparation and read choices do not count as recombination | the definition no longer depends on representation |
| 15 | B3 | 237 (X1 row) | 286 | Scope: "one layer flow at `t = 1/2`, not every interference mechanism" | B3 |
| 16 | B2 | 242 (X6 row) | 291 | Corollary S at any prime `q`; Lemma G in the common sector-adapted basis; colour-blind counterexample; lines `:578–606`, `:625–648` | B2 |
| 17 | B3 | 243 (X7 row) | 292 | Lemma G1 (bears on mixing) separated from Lemma G2 ("a phase-gate exclusion, not a mixer exclusion"); "under the stated encoding conditions" | X7's exact scope |
| 18 | B3 | 244 (X8 row) | 293 | Corollary S holds with feedback; a positive X8 result must be checked against the full rung-1 operation set (mixer, phase, recombination, C-COMP, C-CP) | X8's exact scope |
| 19 | B3 | 249–250 (§5 scope) | 298–300 | Native form excluded in X7 only through Lemma G1, not through its quarter-phase clause | as #17 |
| 20 | F-4 | 258–259 | 308–310 | "of N or N+NNB at odd prime `q` ... under Theorem W's hypotheses" | F-4 disposition |
| 21 | F-5, B1 | 272–274 (§6) | 323–328 | "under Theorem W's hypotheses"; "excludes a complexity-theoretic advantage"; foundational-track verdict, objectives 2 and 3 not assessed | F-5 disposition |
| 22 | B2, F-7 | 279–281 (§6 item 1) | 332–335 | "operation set meeting MECH-1's O2 criterion"; adds "or through a mechanism not yet found within the existing dynamics" | F-7 optional addition; B2 |
| 23 | F-6, F-7 | 283–285 (§6 item 2) | 336–339 | Layer-0 revision named "one route, not a necessary one"; Proposition C restricted to Theorem W's hypotheses; "settled on paper" replaced by "no complexity-theoretic advantage (objective 1)" | F-6 and F-7 dispositions |
| 24 | B4 | 302–305 (AW-B2) | 356–360 | "costs more than the state-vector baseline" replaced by a construction resource bound, not a simulation lower bound; finite-precision bound open | B4 |
| 25 | B5 | 321–327 (AW-B6) | 376–390 | Physical Bell locality, simulated communication (a centralized simulator reproduces Bell correlations), computational efficiency, practical benchmarking advantage and asymptotic consequences kept apart; BQP-P5's implication stated with its hypotheses H1–H4 and as asymptotic only | B5 |
| 26 | B5 | 330–332 (AW-B7) | 393–397 | A bearing on option (II) or on complexity conjectures only when their asymptotic and accuracy conditions are met; outperforming existing algorithms on particular hard circuits does not by itself contradict them | B5 |
| 27 | F-8, B4 | 365–366 (§9) | 430–434 | The `O(K·4^n·b)` figure is a construction bound only; uninformativeness restricted to objective 1 under Theorem W's hypotheses; adds the [W] derivation of the unavailable experiment | F-8 disposition |

Dispositions of F-1 to F-8:

| Item | Rows above |
|---|---|
| F-1 | 3, 9 |
| F-2 | 6, 7 |
| F-3 | 12 |
| F-4 | 20 |
| F-5 | 21 |
| F-6 | 23 |
| F-7 | 22, 23 |
| F-8 | 13, 27 |

## 3. ADDENDUM-QA1 r2 → r3

| # | Item | Old lines | New lines | Change | Reason |
|---|---|---|---|---|---|
| 1 | header | 5–8 | 5–11 | r2 and r1 hashes; the review standing of r2 and r3; companion record `FEASIBILITY-R1-r2.md` | instruction |
| 2 | Q-A1 item 2 | 81–83 (§0 item 6) | 84–88 | "no other row of this addendum would change" becomes "Among currently established results, no other row is expected to change"; the A1-09 census is INCOMPLETE / UNCLASSIFIED, so a row resting on an untraced dependency could change | restrict to established results |
| 3 | Q-A1 item 1 | 166–167 (§4) | 171–173 | "X8 is open for reasons unrelated to finiteness" becomes "The A1 dependence of X8 is unclassified, because the relevant theorem is not established"; heading qualified "as far as current results establish" | X8 finiteness wording |
| 4 | Q-A1 item 2 | 217 (§5) | 222–224 | "only rows whose scope would widen" restricted to currently established results; noted as not exhaustive | restrict to established results |

The X8 classification row (r2:147) already reads "**Unclassified** (open question)" and is
unchanged.

## 4. Reviewer statements not confirmed from the sources, or adopted without a source

- **B2:** confirmed (§1 above). One addition beyond the reviewer's wording: MECH-1's O2 criterion
  has a second disjunct, "**or** the quarter phase is available" (`:318–319`). r2's ingredient
  uses the first disjunct (the mixer), because rung 1 needs a mixer; the quarter-phase disjunct is
  covered by X7, Lemma G2.
- **B5, "a centralized simulator can reproduce Bell correlations":** not taken from a repository
  source. It is a standard fact: a single classical program holding both wings' settings can
  sample any no-signalling joint law. Adopted as a general statement [W/LIT2], not a corpus
  claim.
- **B1, "stabilizer results do not exclude the latter two objectives":** adopted as a scope
  statement. No corpus source addresses algorithmic or engineering improvements in stabilizer
  simulation, so r2 asserts neither their existence nor their absence.
- **Reviewer's summary of what is established, blocked and open:** consistent with r2. "Alternative
  encodings" (open) matches r2 §5's "encodings outside the stated frames". "Practical simulation
  improvements" (open) matches the new scope paragraph. No conflict was found.
