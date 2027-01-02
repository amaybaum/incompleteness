# Stream B: energy and gravitational coupling

## Baseline
No world on record passes T1–T5. The rounded rule was excluded only for polynomial densities (integer version). Strongest open question: has it any real local energy?

**Answer in short.** For the integer version of OI's rounded rule: no, of any form. No world passed T1–T5. The least addition I could name is a flux constraint with four further conditions. Necessity is shown for parts of it only.

## Results

### 1. Rounding destroys every additive conserved quantity
**Theorem 1.** Rule on Z^d, d ≥ 1: x' = ⌊(S x + r)/c⌋ − x_before, S = sum over the 2d neighbours, whole-number values, any integers c ≥ 3 and r. Let E be a sum of densities of one finite range: *any* functions, with values in any abelian group, possibly different from cell to cell. If F conserves E, then E is constant.
- OI's rule is c = 3, r = 1, d = 3.
- *Mechanism.* Take the two farthest-apart cells whose values interact in E. Conservation forces such a pair to be carried along at one cell per step in every background. A rounding step can swallow a unit change. Whether it does is set by a value so far away that the pair can't depend on it. So the pair's interaction is zero.
- *Sharpness.* Without rounding (c = 1), Σ(p²+y²−p·Sy) is conserved.
- *Status:* proved on paper (`PROOFS.md` §1), not yet checked by anyone else. *Level:* impossibility for a stated class. No input F1–F9 is used; whole-number values and the rule are test-world restrictions.
- *Gain over Theorem R:* residue-dependent and all other non-polynomial densities, any d, any c ≥ 3.

**Theorem 1b (finite rule).** c = 3, r = 1, values mod q, every q ≥ 6 (so also 2^16). Real densities whose window has at most 2 cells along one axis, and any finite size along the others: only constants. *Proved on paper.*

**Theorem 1c.** d = 3. For each range there is a q beyond which every conserved real density has constant total on configurations in a central window of values. The bound isn't computed. *Proved in outline.*

**Independent check** (exact rank modulo a prime; full rank there implies full rank over the reals; world fixed in `SHEET-1.md`). "Excess" = conserved densities beyond the trivial ones.

| Case | Excess |
|---|---|
| Rounded, d=1, 2 cells, q = 4, 5, 6, 7 | 0 |
| Rounded, d=2, 2 cells, q = 4, 5 | 0 |
| ⌊s/2⌋ (d=1: q = 4, 5; d=2: q = 5) | 0 |
| ⌊2s/3⌋ (d=1: q = 4, 5) | 0 |
| Control, no rounding, d=1, q = 3, 4 | 4, 6 |
| Rounded, d=1, q = 2 and 3, 2 cells | 2, 2 |
| Rounded, d=1, q = 2 and 3, 3 cells | 7, 8 |

(The excess at q = 2, 3 is an upper bound, since the rows are sampled.) Very small alphabets may thus be exceptions; the finite theorem needs its bound on q.

*Strongest objection.* For q = 2^16 and windows of 3 or more cells along every axis, the question stays open outside 1c. Approximate, non-additive, infinite-range and sector-only quantities are not excluded. Isolated patterns that last for ever aren't in conflict: they are conserved only on special starts.

### 2. What a flux field must couple to
**Theorem 2.** Any local law with a link field D, where (a) D changes by a finite-range current, (b) div D = ρ holds always, with ρ a finite-range scalar function of matter and D. Assume (U): the only scalar densities with a finite-range current are energy h, constants and pure divergences. Then ρ = κh + λ + divergence, with *one* κ for all kinds of object, radiation included.
- A shift of h by a constant is absorbed in λ. The flux measures the energy above that of the empty state. This covers T4.
- *Self-source.* If ρ contains matter only, then κ = 0 or the field has no energy. If the field carries energy, it must be its own source.
- *Rounded rule.* If matter follows the integer rounded rule by itself, no localised pattern has a net flux, neither gravity-like nor charge-like.
- *Status:* proved on paper. *Level:* conditional; within its hypotheses it forces only the *producing* half of T3. The constraint is a supplied input (T5 not passed). It doesn't say geometry depends on energy, but it is added for the sake of an effect at a distance.
- *Necessary condition.* With a second conserved scalar number N, ρ = κh + μν is allowed for every μ. Then T3 can fail. (U) is thus the point that carries universality.
- *Strongest objection.* (U) is strong. In nature baryon number is conserved to high precision, so (U) looks false there, and something further must forbid μ. I also give no world that satisfies (a), (b), (U) and has back-reaction.

### 3. Attraction and universality pull apart
**Theorem 3** (static, quadratic nearest-neighbour fields on Z³).
- *Flux field with positive energy:* source fixed by Theorem 2, but like sources **repel**.
- *Flux field with negative energy:* like sources attract, but at fixed sources the energy is unbounded below.
- *Scalar field with positive energy:* like sources attract, but nothing fixes the source. Every local ρ gives a conserving law, so T3 is a free choice for each kind.

So no field in this class gives attraction, an energy bounded below and a forced universal source together. *Status:* proved on paper; the ingredients are textbook knowledge. *Level:* impossibility for this class. *Objection:* the class is small. General relativity escapes it: the attracting part is fixed by constraints, and only the other parts are free waves with positive energy.

### 4. The outside can't know the energy if starts are free
If the state outside always determines the energy inside, the allowed states can't be a free product of inside and outside. *Proved, one line; known in substance from record 01.* So for an effect that reads the energy at *every* moment, a restriction on starts is necessary. Effects that arrive later by signals aren't covered.

## Mechanisms tried, including failures

| | Outcome |
|---|---|
| **B0** rounded rule | No additive energy (integer rule). It fails T1 at the first step. Finite rule: Theorems 1b, 1c |
| **B1** colliding particles with rest states | Argued only, not run. Energy by counting is conserved, but free starts leave the outside blind (result 4). With record 01's surface registers the outside knows, but nothing is attracted. Fails (iii) |
| **B2** local time steps as variables | **Fails, proved** for actions where neighbours couple through positions only. Each cell then keeps its *own* energy for ever, so there is no radiation. Energy can move only if the action contains clock differences between neighbours: that is a supplied clock coupling |
| Shorter proof of Theorem 1 | Failed in one case; replaced by the transport argument |
| Single flat step in G (c not constant) | Not settled for the shortest range; the theorem is stated for ⌊(s+r)/c⌋, c ≥ 3 |
| Full finite-q theorem | Not reached: changes can wrap round the alphabet |

No gravitational effect of a test world was calculated.

## Least addition
OI's rounded rule can't be the energy-carrying law on its own (integer version). In the class "local law plus flux field", an effect with T1–T5 needs:

1. another matter law, with a real local energy (needed: Theorem 1);
2. a flux constraint, or another restriction of starts (needed only for a reading at every moment: result 4);
3. no other conserved scalar number, or a reason why it doesn't act as a source (needed for a *forced* ratio: Theorem 2);
4. the field's own energy inside its source (needed if the field carries energy: Theorem 2);
5. attraction without collapse: the attracting part fixed by the constraint, not free (argued from Theorem 3);
6. one ratio of inertia to energy (not studied here; belongs to the stream on limiting speed). The *responding* half of T3 also needs it.

Items 2–5 resemble the constraint structure of general relativity. That is a warning: together they come close to supplying the conclusion. I don't claim this list is sufficient.

**Inputs from F1–F9:** none in Theorem 1 beyond the test-world restriction. The flux and scalar fields of results 2 and 3 are put in for their distant effect, which is close to F2 and F6; those results are conditional.

**Stopping rule.** Met for B0 in its integer version: no candidate energy. The general question is unresolved.

## Recommended deeper question
**Is there a local law whose flux constraint has the *total* energy as source, its own field energy included, and which preserves this constraint exactly, with real back-reaction on matter?**
- *Why:* Theorem 2 says every universal flux coupling with an energetic field must have this form. An example would give the producing half of T3 for a reason, and a proof of impossibility would close this route.
- *What would show the idea wrong:* a proof that a constraint div D = κh(matter, D) with h truly dependent on D is never preserved by a finite-range law on a lattice; or that such a law always keeps a second conserved scalar number, so that the ratio is free again.

**First for a non-author:** steps 3 and 4 of Theorem 1, especially "only three pairs contribute" and the independence of p_j.

Processor time: 21.9 s. Lean: not used.
