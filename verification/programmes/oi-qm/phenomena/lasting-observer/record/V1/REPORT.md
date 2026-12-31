# V1: opponent of the surface limit

## 1. Answer
The theorem is right, and it says what the text says. It holds more widely than claimed: for odd ticks, for any outside, and for the raw rounded rule (now in Lean).
As an inequality for general laws its constant cannot be improved, and a fixed message can reach the order surface/d for ever. In the rounded rule only thin layers (2 to 7) stay readable in our tests, far below the limit.
It rests on the errors: unbiased, independent, on every cell, not foreseen. Bias gives a volume term (exact, Lean). Errors that are only ignorance of the outside do **not** satisfy the assumption for large regions; for d < 0.15 the limit is then empty. That is the main correction to its reading.

## 2. Verdict per point
| Point | Verdict |
|---|---|
| Lean against text | agrees. `world`: the observer reads border values of the current tick, writes, then the error hits; the outside sees the observer's current slice, errors included, with one tick delay. b = outer neighbours (both parity halves; one half alone has half of 2b) |
| Rounded rule on a finite world | was missing, now [Lean] `rounded_surface` (any q, any wiring, every tick), `rounded_surface_two` (q = 2, sharp factor, even ticks); second check on the raw 4×4×4 torus, 72 cases, exact laws [finite] |
| Odd ticks | hold, one factor (1−d) weaker in the dying term [Lean, for the factor 1−d] |
| Finite outside | can be dropped [proof 3.1] |
| Constant | sharp for general laws [proof 3.2]. The "about 40 %" of the first checkpoint counts one slice of two: a simple pipe with one border cell reaches 77 % at d = 0.3 [exact law, L = 10] and **81 %** for small d [exact sum formula] |
| Lasting message | yes for general laws, two schemes [proof 3.3]; in the rounded rule only thin layers [numerical, 3.4] |
| Depth | below depth s almost nothing: ≤ (1−d)^s · 2n ln 2 [proof 3.5]. The logarithm is needed for the core as a whole, not for a single cell |
| Known? | short combination of known steps (data processing with contraction; learning at most ln of the border alphabet). We know no source for this form. "Possibly original as a formulation", not as a method |

## 3. Statements and proofs
**3.1 Any outside.** Fix T. What the observer meets is the law of c_t given the past of v. Such a behaviour is a mixture of finitely many strategies "past → border value". Take these as a finite E with the mixture weights (and start (u,v)) in f. The observer's law up to T is the same, so the theorem applies, also to infinite, random or continuous outsides.

**3.2 The constant is sharp.** Let κ = (1−d)². Split each slice into L blocks of m cells. Every second tick (per slice) the block that has aged longest is reloaded: the outside, which has seen it, sends k bits that make k known combinations of it zero; a fixed permutation maps the result onto the 2^(m−k) lightest words. After reloading the mean bias is ≥ ρ = 1−2r/m, r = largest weight used, and k ln 2 ≤ m h(ρ) + O(ln m), h(ρ) = ln 2 − H((1+ρ)/2). After j errors each cell keeps bias ρ(1−d)^j. Knowledge is at least the sum over cells, so ≥ 2m Σ_j h(ρ(1−d)^j) ≥ mρ² κ/(1−κ) as L → ∞, while 2k ln 2 ≤ mρ²(1+O(ρ²)) + O(ln m). For m → ∞, ρ → 0, mρ²/ln m → ∞ the ratio to κ/(1−κ)·2k ln 2 tends to 1. (The aged block is not exactly uniform; the difference is ≤ m(1−d)^L.) Price: n/b must grow. m = k = 1 is the simple pipe, 81 %.

**3.3 Lasting messages (general laws, free reversible logic inside).**
- *Outside knows the message.* The pipe is reloaded with a code word again and again. Ages are known, so ordinary coding across many border cells keeps about 0.81·b/d bits readable at every even tick, for ever, with small error.
- *Outside never learns it.* Two slices of n cells each hold a linear code; the outside sees only the syndrome and sends it back (b = n − K bits); the observer applies the matching correction. K = b(1/H₂(d/2) − 1) per slice for best codes: 67 % of the limit at d = 0.3, 43 % at 0.01, falling like 1/ln(1/d). The life is finite but exponential in b. The syndrome record depends on the errors only, so **what is exported is independent of what is kept** (checked exactly for the Hamming code). This bears on B2.

**3.4 Rounded rule** (`helper.cpp`, second program in check.py; 32×32×L slab, all values of the slab with errors) [numerical].
- Outside = the same rule without errors, prepared with stripes or 8×8: the slab melts, for thickness 10 and more within about 1/d ticks. Stripes L = 10, d = 0.001: 47 % wrong after 400 ticks. No knowledge is kept.
- Outside = a perfect helper that acts only through the two border layers: 5 layers at d = 0.001 stay at 6–8 % wrong for 80,000 ticks (about nine times the time in which a closed slab forgets everything) and keep about 300 bits of a fixed message that the helper knows.
- Thicker slabs melt: from about 6 layers at d = 0.01, 8 at 0.003, 12 at 0.001, 16 at 0.0003, 24 at 0.0001. This grows much more slowly than 1/d; with longer runs still thinner slabs may melt. The share of the limit reached is at most a few per cent and falls with d. A better helper is not excluded. Whether the rounded rule can reach the order surface/d is open.

**3.5 Depth.** Let the law be local (one step per tick) and W a set whose s-neighbourhood N_s(W) lies in the observer, s even. Then J(W) ≤ (1−d)^s · 2|N_s(W)| ln 2 at every t ≥ s. Proof: W at time t depends only on N_s(W) at t−s and the errors inside; replace everything outside by a fixed schedule and use the first noise theorem. A single cell knows less than ε below s ≈ (1/d)·ln(4(2s+1)³/ε), whatever n is. The core as a whole can hold ε down to about ln(b/(εd))/(2d): pipes running through it do it. In a world where **all** cells have errors the same line gives J(W) → 0 for every observer and every size.

**3.6 Which assumptions carry it.**
| Assumption | Without it |
|---|---|
| reversible for given border | false: majority voting, no outside, keeps 71 % of the volume after 1,000 ticks (15 cells, d = 0.1) [exact] |
| independent errors | false: all cells flipped together keeps n−1 of n bits for ever [exact]. True general form: any error K on whole slices with J(Kf) ≤ κJ(f), κ < 1 [Lean `area_general`] |
| unbiased errors | false as stated. Value replaced by one drawn from a law π: add **2n·J(π)**, J(π) = ln q − entropy of π [Lean `area_biased`]; reached with b = 0 by the law "rest". Biased errors are themselves an outlet for entropy (compare work on fault tolerance with non-unital noise, from memory) |
| all cells hit | n₀ clean cells: count them as outside (b grows by those that are read) and add at most 2n₀ ln 2 [proof] |
| errors not foreseen | false: at d = 1 an outside that foresees the errors and sends their parity leaves ln 2 inside, stated bound 0 [exact]. If it learns each error at once, but not before, only the constant changes: (1+κ)/(1−κ)·b ln 2 [proof, short] |

## 4. The reading
1. **An observer is not limited as such.** Clean parts counted as "itself" have no limit; the limit is for the part with errors. If all of the world has errors, the surface does not help and everything is forgotten (3.5).
2. **Errors as ignorance.** Suppose the exact rule runs and the "error" is only the unknown border value. A tick brings at most b ln 2 of uncertainty, since the new slice is a function of the old ones and the border. Independent errors on n cells need n·H(d/2). So n ≤ b ln 2/H(d/2). The limit says more than "at most 2n ln 2" only if n > bκ/(1−κ). For d < 0.150 no n does both. So the limit cannot be derived from the rule plus ignorance of the outside. It needs errors that arise in the volume: added noise, or unseen cells inside, which then count as border.
3. J counts all order, also a known background. For a message use `record_costs`; with reading error p: ln N ≤ (mean J + ln 2)/(1−p) [proof, Fano].
4. "What stays is surface/d" is an upper limit, not a value: the surface alone keeps nothing without a suitable helper.

## 5. Suggested wording
> An observer has n cells and reads b outer neighbour cells. Every value written in it is replaced by a uniformly random one with probability d, independently and unforeseen by the outside. For given border values its law is reversible. Then, whatever the outside is or does, the knowledge inside is at most (1−d)^t·2n ln 2 + κ/(1−κ)·2b ln 2, κ = (1−d)², t even. For general laws the constant cannot be improved, and fixed messages of this order can be kept for ever. For the rounded rule the bound holds, but whether it can be approached is open. If errors prefer some values, a volume term 2n·J(π) is added. The errors are an added assumption. For small d they cannot come from ignorance of the outside alone.

Replace "A pipe … reaches about 40 % of the limit" by "81 %"; delete "a finite outside" from the assumptions; do not write "an observer cannot hold more".

## 6. Weak points of this report
3.2 and 3.3 are paper proofs; the coding step in 3.3 is standard and not written out; the logic inside is not local. 3.4 uses one greedy helper, one background, S = 32, one or two seeds. No web search was done.

## 7. Next step
A better helper for the rounded rule (thickness against d), or a proof that growing groups cap the thickness. Files: World.lean, Biased.lean (made by mkbiased.py from Area.lean), lean.sh, lean.log, helper.cpp, depth.log, message.log, slab.cpp, slab.log, check.py, check.log.
