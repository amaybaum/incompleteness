# Critic K1 on direction 21

Sections 1–3 checked by hand, plus all characters for q = 2 in small boxes (`k26.py`, 0.1 s).

| Claim | Verdict |
|---|---|
| Fronts, Theorem A, Theorem 1 | CORRECT for all q ≥ 2, d ≥ 2 |
| Theorem 2 | CORRECT, infinite net |

## 1. Attempts to break it
- *A tick with v = 0; zero divisors:* both harmless.
- *Boxes:* one box must cover p **and** y.
- *Constant:* 3W is safe, not sharp: for q = 2, d = 2 the last returns are at tick 1 (W = 2) and 3 (W = 3).

## 2. What Theorem 2 means
**The reading is right:** in the even count no local density has waves, sound or slow diffusion in its correlations. Nor in the linear response to weak local unevenness. Exact gliders have no weight.

**Stronger, for the present field alone** *(proved)*: a function of y, even a product over any finite region, has zero correlation with every such function at **every** later tick. By the lemma, u never returns to 0.

**Ways out**
- *A visible past:* seeing a region of width W for τ ticks isn't enough. After 3(W + 2τ) more ticks it says nothing about that region.
- *Uneven starts:* they need order across many cells: gliders, small whole numbers before wrap, or both slices known everywhere.
- *Non-local quantities:* products that spread with the rule, exp(2πiE₂/q), windows growing at least like t/3.
- *Finite tori:* returns possible after about L/2 ticks.

**REPORT section 4 must change.** "A real energy might arise after averaging" fails for local sums in the even count.

## 3. SM section 4.1
**Excluded** (infinite net): getting the normalised wave operator from an even average over hidden contents, for finite-range sums or for the present field alone. Not even approximately: waves keep correlations. With the present field visible, Lemma 1c's canonical projection gives zero, not A/(2d).

**Not excluded:** Lemma 1c(iii), which concerns a linear real model; Theorem 1a; structured starts, which Lemma 1c allows; non-local observers. SM calls the link unproved.

## 4. The statement I would sign
> *Basic rule x′ = (sum of the 2d neighbours) − x_before mod q, any q ≥ 2, d ≥ 2, on Z^d.*
> *(a) If a sum E of real or complex terms of one finite range obeys E(Fc) = kE(c) + b with k ≠ 0, E is constant.*
> *(b) In the even count, two functions, each reading p and y in some box of width W, are exactly uncorrelated from 3W ticks on. So are sums of them, at every wavelength.*
> *(c) Hence in the even count no local sum carries waves or diffusion, and the normalised wave operator can't arise for such quantities.*

**For the owner:** *If all hidden states count equally, OI's basic rule soon erases every trace that local quantities could show, so light-like waves must come from special starts or non-local quantities, and nobody has shown how.*

**Next question:** which start, unchanged by the rule, keeps long waves in all directions?
