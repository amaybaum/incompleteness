# S1: special starts

**Answer.** Yes. In two or more dimensions the basic rule drives every start with independent cells to the even count, unless each cell's pair of values is confined to a coset of a proper subgroup. This holds along **all** times, including those near powers of q, and for all q. It also holds for short-range correlated starts, and for *any* start to which some independent noise is added. For independent cells no waves remain at any wave number. In the two gaps I found a wave with one speed in all directions only with that speed written into the start; broad classes are excluded, not every case. A device can't make one that a window of its own size sees for long. I recommend stopping approach 1 in this form.

## Results (proofs in PROOFS.md)

| | Statement | Status |
|---|---|---|
| A | The number N(T) of starting cells on which a local quantity depends (its character) tends to infinity for all T, all q, d >= 2 | proved on paper |
| A' | For prime q: N(T) >= c log T/log log T | proved on paper |
| | N(T) grows like a power: lowest values 16, 80, 400, 2000 for q=3, d=2 (exponent about 1.4); 1.4 to 1.9 for d=3 | exact calculation, small T |
| 1 | Hence every window tends to the even count, for all the starts named above | proved on paper |
| 2 | Independent cells: even the *sum over all distances* of the correlations tends to zero. For correlated starts or added noise this is shown only distance by distance, or under an extra decay condition | proved on paper |
| 3 | The only unchanged law with these mixing properties is the even count | proved on paper |
| C | If the earlier slice is exactly fixed, there are exceptional times, only O(log T) many (complete list for odd prime q) | proved on paper |
| B | Whole-number starts that never wrap have perfect order along net directions. Their frequencies are linear in k. No such start other than zero is mixing | proved on paper |
| B2 | If such a start consists of independent parts with finite dependence range, squares and all other local quantities show only rigid sliding | proved on paper |
| D | A device of width W in an even-count environment has no effect on any window of its size after 3W/2 ticks | proved on paper |

## Published theorems and exceptional times

- [HST] Theorem 2 gives randomisation only at most times, and its extension to Z^d is only asserted. Theorem A replaces it with a complete proof.
- [HST] Theorem 3 (failure along all times) needs commuting coefficients. In two-slice form ours don't commute. The relation at T = q^m links three moments.
- **Among independent cells, only confined starts have exceptional times.** Example: earlier slice exactly 0, present slice random. At T = q^m (q prime) a local quantity is exactly the sum of 2d starting values at distance T along the axes. Calculated: 4 cells at all T = 3^m, against 2,344 for the ordinary value at T = 81.
- *A wave there?* No: echoes at 2d points along the axes, at rare moments. A little noise in the earlier slice removes them.

## How long can a start last?

- *Rare noise* of density rho: until N(T) is about 1/rho. At rho = 0.003 the sliding pattern had fallen to 0.39 after 20 ticks and to 0.16 after 40 (simulated, agrees with the exact formula).
- *Small values:* grow about 5.83-fold per tick for d = 3. With q = 65,536 they wrap after about 6 ticks.
- *Extrapolated:* a range of wavelength^3.5 in d = 3 needs rho below about wavelength^-6.

## Exactly excluded

Starts with independent cells not confined to a coset (uniformly in the cell); Markov fields of finite range where every pair value stays possible; any start plus such noise; never-wrapping starts that are mixing or made of independent parts as above.

**Not excluded:** confined starts at the exceptional times; long-range ordered starts without noise; never-wrapping starts with *dependent* parts; correlations at three or more moments. Starts that avoid wrapping only for a limited time are open.

## Best counterexample

Four sliding patterns in d = 2, scaled by 1, 3, 9, 27 (Example E). The local product of the four contains an undamped wave with exactly omega = c|k|, for any c one likes. So a no-go for *all* unchanged laws would be false. But the start supplies c, each state holds one direction, other frequencies are present, and noise destroys it.

## Criteria

| 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|
| missed | only by hand | only without any noise | missed as exact local sum | missed | open | missed (linear) | **missed** | good | good |

## Failed attempts and predictions

- One simulated value (0.351 against 0.382) missed my stated tolerance. A new sealed run with 24 repetitions agreed within 2 standard errors in all six cases.
- My first idea, that small correlations at each distance exclude waves, was wrong: ordinary waves spread too. Corollary 2 therefore sums over all distances.

## Strongest objection

Real starts might have noise-free long-range order. The theorems don't forbid this. But the start must then carry the wave, its speed and its order, and arbitrarily weak noise erases them. The theorems concern the infinite net; finite nets return after their period.

## Second round?

No, not for approach 1. Worth doing: have a critic check Theorem A (steps 2 to 4) and C, and put Theorem A into Lean.

*Used: 4.8 processor seconds, three sealed sheets. All controls behaved as required.*
