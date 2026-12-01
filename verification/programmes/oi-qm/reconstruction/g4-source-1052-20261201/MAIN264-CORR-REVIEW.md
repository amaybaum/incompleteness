# Review: Main:264 correction on PR #1702, commit 395ad12abe42 (against its parent)

**Scope.** Read-only. The diff of `papers/Main.md` replaces the single-cycle parenthetical and the "not aware of a structural feature" clause. `Main.tex` and `Main.pdf` are regenerated. The book has no mirror of the passage. The only other hit is a frozen audit snapshot, correctly left unchanged.

**Verdict: ACCEPT WITH NITS.**

## 1. Is the text mathematically correct? Yes, every item checked by hand
- **Existence.** A generator `Ĥ = iA` with `A` real antisymmetric exists iff `U_φ ∈ SO(N)`, iff φ is even.
- **Principal branch.** It is that generator exactly when φ has no cycle of even length.
- **Inheritance.**
  - The spectrum is symmetric about 0 (`KĤK = −Ĥ`).
  - The dilated generator is the same operator.
  - For a real symmetric `ρ_H`, `Tr_H[(1⊗ρ_H) iA]` is again i·(real antisymmetric), so `Ĥ_eff` inherits the symmetry under any real hidden prior.
- **(G2).** It fails for ≥ 3 levels: either `{−e, 0, e}` gives `ω_{e,0} = ω_{0,−e}`, or `±a, ±b` gives `ω_{a,−b} = ω_{b,−a}`.
- **The 9-cycle.** Re-derived in G4-REVIEW's re-review: `Ĥ_eff = iA′` with `A′₀₁ = A′₁₂ = −c₁` and `A′₀₂ = −c₂`, spectrum `{0, ±√(2c₁² + c₂²)}`, and `c₁ > 0`.
- **The section reference.** "(§3.2)" for the interpolation is right: Main:276 lies in §3.2.

## 2. Does it meet the owner's terms? Yes
- It includes the odd-cycle counterexample.
- It states the dependence on the branch.
- It acknowledges the obstruction for real generators.
- It says "a non-real branch can avoid this symmetry", which does not generalize to complex interpolations.
- It claims no impossibility.
- It keeps the lemma conditional: "applying to a substratum under an interpolation for which its conditions hold".

## 3. Minimal and consistent? Yes, with two nits
- **N-1 (low). "A real generator".** The phrase reads naturally as a real (symmetric) Hermitian matrix. The object meant is `Ĥ = iA`, a purely imaginary generator whose flow `e^{−iĤt}` is real. The kernel path `driveQ` uses real symmetric gate generators, which do *not* have a symmetric spectrum, so the misreading is live.
  - Suggest: "A generator from a real logarithm forces failure", or "a generator with real flow".
- **N-2 (low). "Condition (G4) has the standing of G2."** G2 now carries branch dependence and failure under real generators. (G4) shares that only from four levels on. At three levels (G4) follows from (G1), so it holds; for n ≥ 4, `ω_{a,−b} + ω_{a,b} = ω_{a,−a}` violates it. The next sentences describe (G4) only as genericity, so a reader may carry G2's n ≥ 3 failure over to (G4).
  - A minimal fix is a clause such as "a real generator violates (G4) when Ĥ_eff has four or more levels".
- **Follow-up, not a defect of this commit.** GR:589's "hold for all but a measure-zero set" (G4-SOURCE audit F1) is now in sharper tension with Main:264. The phrasing in the coverage LEDGER's `MAIN:L-phase-locking` entry may also need a sync. Leave both to the authorized propagation step (§A.25).

## 4. Register (§A.32 and §A.33): clean
- No meta-commentary, reader instruction, self-assessment, capitals emphasis or revision-history phrasing.
- The refuted claim is removed, not tagged.
