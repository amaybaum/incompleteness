# Critic K2 on direction 18
Own program `o1.py`, 0.6 s. The rest by hand.

| Claim | Verdict |
|---|---|
| Theorem 1 (1A, 1B), corollary | CORRECT |
| "Weak disturbances always stay few particles" | CORRECT, with a condition |
| Theorems 2, 3 | CORRECT, given the recalled theorem |
| Real-valued law | CORRECT; not "one speed" |
| "A finite-alphabet version is missing" | It is easy, see 3 |

## 1. One function per link
I rederived 1B in full, including the case without coupling. d ≥ 2 enters through the third neighbour.

The hypothesis is strong: "every push takes every whole value" excludes clipped, bounded and steeper pushes (slope 2, 3, …). So write: "*Link rules whose pushes take every whole value* can't do it", not "wave rules".

## 2. Weak disturbances
The proof needs a minimum cost κ per non-empty cell. An energy with free non-empty states escapes; D13's clip rule in one dimension is an example. "Weak" means *small total energy*, not small height.

## 3. Exact energy with coherent waves
**Checked:**
- *Spreading theorem:* what is needed is even spreading of vectors of equal length for n ≥ 5. I also only recall it. The matching argument is then complete.
- *One-to-one, local, fixed rule:* yes, one table for all cells, then shifts. It can be run backwards.
- *Isotropy:* inherited from the linear law, for long strong waves only.

**A better example than the Weyl walk.** Take **six** numbers per cell, one per direction. In each cell replace a by v − a, where v = ⅓Σa; then each number moves one cell in its direction. Then exactly

> v″ = S/3 − v_before: **OI's own unrounded law** (derived by hand; checked to 10⁻¹⁵).

The cell map is the reflection ⅓J − 1, so Theorems 2 and 3 apply (n = 6). The linear law has full cubic symmetry and speed 1/√3. The Weyl walk needs eight numbers and lacks full cubic symmetry.

**How strong must waves be?** Own test on complete shells, up to 960 vectors, with an actual one-to-one map:

| Length² | 1 | 3 | 5 | 7 | 9 |
|---|---|---|---|---|---|
| relative error (rms) | 0.82 | 0.41 | 0.30 | 0.27 | 0.26 |

The *absolute* error stays near 0.7–0.8, so it resembles rounding. If errors in different cells are independent, a wave of length |a| per cell loses about 0.6/|a|² of its energy per tick *(argued)*. It then lasts about 1.7·|a|² ticks: 10⁴ for |a| ≈ 80, 10⁹ near the 16-bit limit. The heat now comes *out of the wave*.

**Finite alphabet.** Use the values −q/2 … q/2 − 1 and permute only vectors of equal length inside this box. Σa² then stays exact. Waves are coherent only while |a| < q/2.

**Symmetry.** A table with *full* cubic symmetry can't follow the reflection everywhere. A cell with contents (a,a,b,b,b,b) must keep this pattern and 2a² + 4b². For infinitely many lengths that leaves only sign changes.

**Strict limits.** Existence only; no explicit table for large lengths. Two of the six linear modes are waves; four stand still. Fixed strength and unlimited time stay open.

## 4. The real-valued law
**Energy: correct.** Old and new contents are the two roots of one quadratic equation. The bound for E ≥ 0 is right.

**One speed: only for weak waves.** On a slowly varying background X the local speed is 1/√(K + γX²), and the γ-term acts like a mass. Hidden noise therefore lowers the speed. K also sets the speed, so two kinds agree only if K is supplied equal.

## 5. For the owner
> *If the update rule may change, an exact, never negative energy is available on whole numbers, together with waves that follow OI's present unrounded law ever better as they get stronger. The price: six numbers per cell instead of two; a large table that somebody must choose, known to exist but not written down; weak signals that behave as particles, not waves; and slow loss of strong waves into noise. This removes one obstacle, the missing exact energy. It gives no gravity, no variable distances and no reason for one common speed, and nothing in OI's premises selects it.*

**Recommended next step:** an explicit table for six numbers, and a simulated wave: does it last about |a|² ticks?
