# D3. Two carriers, one junction, anonymous clicks
Taken over from H/H2: complex one-carrier fields, square rule. K1's corrections are respected; nothing here uses time-independent finite worlds.

## Answer
Anonymous, conserved clicks don't force a pair effect: they leave exactly one free number, the exchange visibility v between -1 and 1. **Any v≠0 already gives CHSH>2 between two laboratories using only sources, junctions and counters.** v=+1 is forced if steady-source fields add at the counters AND carriers come one by one.

## Results
1. **Classification.** *NECESSITY + REPRESENTATION; proved on paper, conservation identity checked symbolically.* Assume each source separately obeys the one-carrier pair rule, clicks are anonymous, two clicks are conserved, weights are nonnegative. Then the pair rule holds for the joint alternatives "straight" and "exchanged" with visibility v, one constant for all places: v=1 boson-like, v=-1 fermion-like, v=0 separate carriers, anything between a fixed mixture. If each source always delivers regardless of the other, then v=0.
2. **CHSH.** *NECESSITY and SUFFICIENCY of v≠0 for two independent sources; proved, values exact.* Each source feeds both labs. Runs with one click per lab: maximum 2 sqrt(1+v^2). **All runs counted: 1+sqrt(1+v^2)**, i.e. 2.414 for v=±1. In this arrangement the bound 2 sqrt2 is nothing but nonnegative counts. For v=0 every two-source experiment of this kind has a local description.
3. **Selection loophole.** *Proved; deterministic case in Lean.* Selecting "one click per lab" is unsafe in general. If the total is two in every run for every setting pair, no lab's count can depend on its setting even in the hidden description, so the selection is safe. Scoring all runs avoids the question. With lossy counters only that score is safe: it needs efficiency above 0.906.
4. **UNEXPECTED: waves that add + exact grains exclude locality.** *SUFFICIENCY; proved on paper, algebra exact.* Suppose (Z1) steady-source fields add, (Z2) pair counts depend only on the total field at each counter, (Z3) sources feeding separate places click independently, (Z4) a weak random-phase source is a mixture of definite numbers of carriers whose one-carrier part can be produced alone. Then v=+1, hence CHSH>2. No joint field is assumed. Classical waves satisfy Z1-Z3 and are local; separate carriers satisfy Z4 and are local; both together aren't.
5. **Limit.** *Proved.* Exchange isn't full interaction: junctions can't turn two independent carriers into a pair with one carrier in each lab for certain (rank 2 versus 4).

## Which extra fact gives everything?
- For CHSH>2: only v≠0, "one source's presence changes the other's success where they overlap".
- For all pair motions: a further process, e.g. an occupied place shifting the phase of another. Literature, not derived here: for v=+1, counting plus spare carriers and later adjustments suffice (Knill, Laflamme, Milburn); for v=-1 they don't, a joint occupancy reading is needed.
- *PHYSICAL ENFORCEMENT:* none found from being inside the world. Result 4 replaces "why exchange?" by "why grains AND adding fields?"

## Counterexample worlds
| World | Satisfies | Fails |
|---|---|---|
| Separate carriers, v=0 | all of result 1's premises | CHSH>2; Z2 |
| Unseen label, 0<v<1 | all of result 1's premises, CHSH>2 | v=±1 |
| Classical waves | Z1-Z3 | exact grains; CHSH>2 |
| Setting-dependent clicking | anonymous clicks | conserved total; shows a false 4 |

"Equal certain counts mean the same state" doesn't by itself select v=±1. It does if a count can check "one in each place" without disturbing the exchange part (PROOFS V); an absorbing count escapes.

## Attack
- **Where the work is done.** Z2 is strong: it says counters see one common field, whichever source it came from. That is close to assuming boson statistics, and Z4 is close to assuming quanta. The gain is that each has a separate experimental meaning and a local world satisfying it.
- Result 1 uses complex fields and all junctions U(d). For real fields an extra term is possible; not analysed.
- X2 concerns weights, not probabilities per delivered pair. If true probabilities had to be quadratic for all overlapping sources, v would be 0.
- Bell statements assume free settings, separated regions, sources fixed beforehand. A violation excludes local hidden descriptions; it doesn't show the whole of quantum theory, and nothing follows for worlds with state-dependent links.
- More than two carriers: not treated. From memory, order-independent statistics for arbitrary numbers are classified by Thoma's theorem as bosons/fermions with an unseen random label: argued only.
- Known, from memory: Bell tests from independent sources (Yurke, Stoler 1992); counting all runs (Popescu, Hardy, Zukowski 1997); safe selection under conserved number (Blasiak and others); simulating single photons with phase-random light: known. S_all=1+sqrt(1+v^2) and result 4 as a derivation: don't know, ingredients known.
- Lean covers only: count independence, the bound 2 for selected runs and for all runs over deterministic strategies, and a loophole strategy. Results 1, 2, 4, 5 are paper with exact algebra checks.

## Failures
Forcing v≠0 from anonymity plus conservation: refuted by v=0. Forcing v=±1 from complete counts alone: refuted.

## Most valuable next step
Weaken Z2: suppose pair counts depend on the total field only up to an error e, and grains are exact only up to a double-emission rate p. Find the region of (e,p) in which no local description exists. That would turn "waves + grains" into one testable inequality.
