# Critic K2 on direction 5
Programs: `g1.py`, `g2.py`; 31 s.

## Verdict
**Theorem: CORRECT** as stated on Z^d. q = 2^16 covers windows up to 19 cells along one axis. The torus size must be added. The bound can be lowered for small windows.

## 1. Proof, line by line
- **Transport (T): correct.** Exactly three pairs count. The left change may be arbitrary, wraps included.
- **Lemma N: correct.** The control cell reaches lag 2(s−1), or 2(s−1)+1, at slice s. So it enters only the last map, through one neighbour. The run count is right: at most j+1 runs, at least N/3^(j−1) values, hence q ≥ (j+1)·3^j + 4.
  *One reason to add:* for even D the control cell lies at distance D·e1 from the left cell. A doesn't depend on it because ℓ(δ) ≤ ℓ(Δ) − 1 < D. "Minus nothing else" doesn't say this.
- **Section 4: correct.** To the author's question: yes. The changed p_{m+e1} reaches the tip's path in backward map r only if 2r ≥ D−1. So the first j−1 maps are untouched. Each forward step makes the first wrap one step older. The y-cells and the tip's own first map don't change, because Δ ≠ e1.
- **Time-dependent part: correct.** For "kept by F^k", centring the times improves the condition to Q(w + 2⌊k/2⌋).

**Independent check.** For random states my program builds the whole argument as an explicit whole-number combination of "E(Fc) − E(c)". It then compares window patterns one by one with the wanted interaction. This is exact and holds for every E (d = 1, D = w−1).

| q, w | runs | exact | left wraps split |
|---|---|---|---|
| 10, w = 4 and 5 (at the bound) | 1,400 | 1,400 | 19 |
| 31, w = 6 and 7 (at the bound) | 680 | 680 | 8 |
| 112, w = 8 and 9 | 190 | 190 | 1 |
| 65,536, w = 18 | 16 | 16 | 0 |
| *must fail:* 10, w = 5, wrap treated as a unit step | 300 | 294 | 6 (the 6 failures) |
| *below:* 7, w = 4 | 2,000 | 1,951 | 49 without a route |

In 700 runs or more I forced the tip to wrap. "One step older" held every time. The case w = 19 at 65,536 ran out of time.

## 2. Hypotheses
- **Torus.** Not mentioned in the report. Sufficient: side ≥ 2w+1 along the chosen axis and ≥ 2W+1 along the others (W = window size there). Then no two vectors in the proof coincide, and no influence comes round.
- **Densities** may differ from cell to cell: correct.
- **Values.** Real isn't needed. Any abelian group works in which only 0 is killed by q: complex numbers, vector spaces, values mod 3. For values mod 2 with q = 2^16 the interaction A still vanishes, but the last line fails: undecided here.
- **Small q: "q = 5 is open too" is too pessimistic.**
  - *w ≤ 3: q ≥ 5 is enough.* Step 1 and (T) need only q ≥ 4. In the case Δ = e1, one of b = 0, 1 is always flat, and b+3 ≤ 4. **This is sharp:** my q = 4 example lives on every even ring. An exact rank test with cell-dependent densities (w ≤ 2) finds it: 1 quantity for q = 4 on ring 6; 0 for q = 5 on rings 5 and 6, and for q = 6.
  - *w ≤ 5: q ≥ 8 is enough.* For D = 3 at least two values remain. The only non-adjacent pair is {q−1, 0}, and it does harm only if q ≡ 1 mod 3. For D = 4 at least three remain. (2,500 runs at q = 9 and 2,500 at q = 8, all exact.)

## 3. Corollary: every such wave loses strength
**Theorem′.** Same hypotheses, E complex, E∘F = kE with k ≠ 0. Then E is constant, and zero if k ≠ 1.
*Proof.* (T) becomes A(Fc)[…] = k·A(c)[…]. D_pp = D_yy, step 1, the case Δ = e1, Lemma N and section 4 ask only whether differences vanish. E∘T satisfies the same equation with 1/k, so Lemma N′ holds. Hence all interactions vanish, E is constant, and C = kC. ∎

**Corollary.** Torus as in section 2; ⟨·⟩ is the even count over all states. Let h be any complex function of a window at most w wide along one axis, κ an allowed wave vector, and
M(c) = Σ_n e^{iκ·n}(h at n − ⟨h⟩), M not identically zero. If q ≥ Q(w), then
**|⟨M\* · M∘F⟩| < ⟨|M|²⟩.**
*Proof.* F is one-to-one on a finite set, so ⟨|M∘F|²⟩ = ⟨|M|²⟩. Equality in Cauchy–Schwarz gives M∘F = kM with |k| = 1. Theorem′ (cell-dependent densities e^{iκ·n}h) makes M constant. Its mean is zero, so M = 0: contradiction. ∎

- *After t ticks:* the same if q ≥ Q(w + 2⌊t/2⌋). (E_s = M∘F^{−s} repeats after t up to a factor; use the time-dependent theorem.)
- *At q = 2^16:* **every κ, every window up to 19 cells along one axis.** My earlier statement covered κ = 0 and two cells.
- *Closed sets:* if finitely many such sums evolve linearly among themselves (common window), all are constant. (F acts as a unitary operator on them, so eigenvectors span the set.) So no such readouts obey an exact linear wave equation.
- *Control:* the q = 4 quantity keeps strength 1 for ever.

**Limits.** Exact statements only. No size of the loss is given; it may be tiny, and may tend to zero for large tori or long waves. Even count only: at 2^16 this means typical values of order 2^15, not weak disturbances of a quiet state. Restricted sets of starts aren't covered. Nor are products of sums or unbounded windows.

## 4. Scientific meaning
For the rounded rule at 2^16, no real quantity that adds up over cells and reads at most 19 cells along some axis is exactly conserved, apart from constants. An energy in this rule would have to be approximate, wider, not additive, restricted to special starts, or of another kind; the theorem says nothing about how good an approximate energy can be, nor about other rules.

## New and important?
The method (follow the extreme pair) is known from proofs that spin chains have no local conserved quantities (from memory). Going round the wraps and the explicit bound seem new for this rule. Important inside the programme, because it now covers its actual alphabet; modest outside.

## Required changes
1. State the torus size.
2. Replace the q = 5 sentence; Q = 5 for w ≤ 3, 8 for w ≤ 5.
3. Add the reason in Lemma N.
4. Add Theorem′ and the corollary with its limits.
