# Critic K2 on stream A, first report
Programs: `k1.py` to `k4.py`, 3.3 s. "GR" = general relativity, G = c = 1. "Relation" = dE − work = Kκ dA.

## Overall
Most of the algebra holds. But results 1 and 2 test **one local move**, with energy *and* area readable nearby. The packet's first law compares settled horizons. GR itself fails the local test. So these limit a class of bookkeeping, not the first law. No mechanism was found, as the report says.

## 1. Price theorem (P1): CORRECT WITH A CHANGED STATEMENT; part (c) WRONG
**Holds:** finitely many patterns give finitely many (dE, dA). **Missing in the report:**
- *κ → 0 with size* is a hypothesis. Result 1 says "all large horizons" without it.
- *Area must be a finite-range count.* Whether a cell belongs to a closed causal boundary depends on whether signals ever escape. One cell that plugs a hole can enclose a whole cavity: dA is unbounded for a unit change. GR's event horizon isn't readable nearby either.
- *Which energy?* The total E is conserved, so a real move of the closed world has dE = 0. E must mean the hidden part's energy; the split isn't defined.

**(c) is false for composite transfers.** "Must change about R contacts at once" needs energies in whole multiples of a unit. Take steps 1, √2, √3: one bump with dA = 4 plus label flips. For R = 100,000 some 700 flips give dE = 4/R within 0.1%, with net dA = 4 instead of ~100,000 (`k1.py`). Many small moves may also add up, so "at once" is unproved.

**Exact statement:** *Let the hidden part's energy and the boundary count be finite-range sums over finitely many states, and κ_n → 0. Then no neutral move of fixed radius with dA ≠ 0 obeys the relation for large n. If all energies are multiples of d₀, each transfer with dE ≠ 0 that obeys it has net |dA| ≥ d₀/(Kκ).*

**Is it stronger than the known gap result?** Hardly. Record 03, B/PROOFS Q9(iii), already has: finite alphabet, energy step ≥ g for every R. X/REVIEW-B, line 19, added that an average price can fall. Only the signed, unbounded energies are new.

**Mean-curvature energy:** the theorem covers the lattice count, but not averages; the layer price 2/(b+c) is real. For the smooth energy c∫H dS the local price is 2cK_G/H (K_G Gauss curvature), so c/R on spheres, with finite range and no rim. The report never examines this form of A1. Uniform on a closed convex surface, it forces roundness (known theorem): one parameter remains.

**GR fails the local test:** a horizon settles only over a time ~1/κ, so one local move can't be compared.

## 2. "κ must be readable at places of neutral exchange" (P2): WRONG as worded
The bold sentence omits the hypothesis that dE and dA depend only on the nearby state.

**Counterexample: GR.** Put a hole of mass m inside a shell of fixed radius L and rest mass μ. Everything inside the shell is the same for each μ. Yet κ in the outer clock differs: 0.2500 for μ = 0 and 0.2105 for μ = 3 (m = 1, L = 20). Both obey dM = κ dA/8π exactly (`k1.py`; the control with the inner clock fails, 0.842). The energy of the same infall changes instead.

**Exact statement:** *κ must be readable there, or the energy of the same local change must depend on the distant state.* P2's tail version says this, and GR lies in that branch.

**The corollary on uniform surfaces is WRONG as worded.** c∫H dS on spheres is uniform and of finite range, and gives E = 2 × price × A: exactly the pattern called "excluded". It holds only if the local densities depend on Q/A alone. The proof assumes this as f(NA,NQ) = N f(A,Q).

## 3. Flat space (P3)
**3a: CORRECT, but a restatement.** κ dA = dE∫H G dS is a one-line identity. For spheres it reads 8πR·G(R) = 1/K. The inverse distance is therefore the relation solved for G. Changes needed:
- "Energy anywhere inside" is true only for the first small addition to a round, uniform state. After that the surface isn't round and κ isn't uniform. G is also needed at all distances from y to S, not just at R.
- **The work term is not independently measured.** `w2.py` solves the relation for Φ. Packet 2.A asks for a separately measured potential. So only neutral transfers are tested.
- One coupling for all energy is supplied (F2/F6).

**3b: CORRECT.** I re-derived it and checked it by a different method, also off the axis (`k3.py`, 5 decimals; the 1/r² control fails).

**A stronger result is provable.** *With G = 1/(8πKr) and the spheres' K, a smooth closed S with connected exterior obeys (\*) for all y inside only if S is a sphere.*
*Proof.* u = K∫_S H G̃ dS with G̃ = 1/(8πK|x−y|) equals 1 inside and is harmonic outside. The jump gives |∇u| = H/2 on S. Let P = |∇u|²/u⁴. Then div(u²∇P)/u² = 2|T|²/u⁶ ≥ 0, with T = u∇²u − 3∇u∇u + |∇u|²δ (identity checked exactly at two points). On S, ∂ₙP = |∇u|²(4|∇u| − 2H) = 0. After inversion infinity is an ordinary inner point. A non-constant P would have its maximum on S with ∂ₙP < 0 (Hopf). So P is constant, T = 0, and u = C/|x−a|. ∎ Probably known; unreviewed.

**The distorted cases never arise in this world by itself.** If all energy is inside and only the 1/r field acts, uniform κ already forces a sphere. (Suppose P isn't constant. As above H > 2κ on S, so Heintze–Karcher gives 3V ≤ ∫2/H < |S|/κ, but the scaling identity gives 3V = |S|/κ.) So l ≥ 2 needs outside sources or a second field, and their work was not booked.

**GR passes**, also for distorted static holes at fixed outside field, because space responds. So this is a verdict on fixed flat space only.

## 4. Local response rule (P5)
- **5a: CORRECT, a restatement.** −l₁ is *defined* as the price, so "l₁ = −Kκ" is the relation. The report admits this.
- **5b: CORRECT, and useful:** one price for all species follows from conservation and "no other label".
- **5c: CORRECT, not an origin.** "Constant coefficients in the boundary's own clock" is null-translation and boost symmetry (F5). "Doesn't contain κ" *is* "one K for every κ". The result is the linear focusing equation, which is Einstein's equation in one component (F2; record 01).
- **5d: price = τ₀ + Kκ is only a Taylor expansion.** Analyticity is assumed and K is a name for the slope. τ₀ = 0 gives the relation only to leading order, and K might be 0. **It is no derivation.** So "one measurable number" says too much.
- GR meets the rule, but hypothesis 1 excludes its holes with outside shells (a further label).

## 5. Worlds
- **World 1: INVALID as a law; the static counts stand.** Two chequerboard colours let diagonal neighbours flip together, but N couples them. The sealed rule doesn't conserve E: 11,607 → 32,029 in six ticks. With eight colours it stays 10,615 (`k2.py`).
- **World 2: formula CORRECT; not a world with small transfers.** The energy carrier is reflected. Weak pulses freeze no cell, at R = 50, 100 and 200 alike; freezing starts only above a threshold slope (`k4.py`). So it is a counterexample for static states only. The wall is a fair test: GR passes the analogous shell.
- **World 3a:** relation put in, as admitted. **3b: CORRECT:** K_eff = (1−r²/2)(1+r) with r = Q/A, two freely chosen functions. A is an idle copy number, so only one parameter matters.
- **World 4:** see 3.

P7 is CORRECT and textbook, for smooth variables.

## Novelty and importance
Price theorem: a small sharpening of record 03. Result 2: useful once corrected, since energy must know the distant clock. Flat space: a neat check, moderately useful. Response rule: a clean translation, no origin.

## Required changes
1. Add the missing hypotheses to results 1 and 2; correct (c).
2. State that GR escapes both by non-local energy and area.
3. Limit "excluded" for κ ∝ A^(−1/2) to energies without curvature terms.
4. Say that Φ was computed from the relation.
5. Repair world 1; call world 2 static.
6. Test settled-to-settled transfers next. The pulse test proposed for τ₀ is the first law itself.
