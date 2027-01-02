# Critic K2 on direction 15
Own programs `m1`–`m6.py`, 4.7 s. "Allowed" = the start satisfies the four constraints. "Shift" = h → h + D_iu_j + D_ju_i.

| Claim | Verdict |
|---|---|
| P1 rule, constraints | CORRECT |
| P2 waves | CORRECT; "grow slowly" and "OI's own law" need changing |
| P3 | CORRECT |
| P4 one speed | CORRECT proof; inputs understated |
| P5 no exact match on a net | gap, repaired below |
| "An exact source on a net can't be ordinary waves" | **WRONG** |
| P7 | CORRECT |

## 1. The rule
**Confirmed** in whole numbers, from both kinds of start: 25 ticks undone exactly; finite reach; constraints as in P1.
Rounding inside the curl is harmless because div curl = 0, an identity.

**Waves.** Exactly two travelling pairs. They are transverse and traceless in κ = 2 sin(k/2) at *every* k, not only for long waves.

**"Can grow slowly" is too mild.** The other eight eigenvalues are 1, in blocks:

| Start | Largest block | Growth of h |
|---|---|---|
| allowed | 2 | like t, as a pure shift |
| free | 4 | like **t³** (computed: ×8 per doubling) |

**Energy.** The h/6 rule keeps a local quadratic energy. On allowed starts it is ≥ 0; on free starts it can be negative. So runaway and ghost appear only on free starts. As V′ = V exactly, a violation never fades.

**Gauge freedom: more than claimed.** With h/6 there are four exact finite-reach symmetries per cell: the three shifts, and p → p + inc(δ·n) for any n(x), after which h drifts by a pure shift. These are the linear forms of moving places and clocks. The rule as written fixes the gauge. Rounding breaks both kinds, except for special multiples.

**Cubic symmetry.** Exact for h/6. **Broken by the program's rounding** ⌊(h+3)/6⌋: a quarter turn flips the sign of off-diagonal parts, and ties round differently. Sign-symmetric rounding repairs it (checked).

**Fractions are needed.** h′ = h + …, f = a·h gives speed √(2a) and stable waves only for a ≤ 1/6. So "OI's own law" is a **choice of a**: the largest stable value.

**That choice is a bad one once rounded** *(computed, 16³ cells, height 300, length 16, weak noise)*:

| | Heat per cell: t = 100 | 300 | 600 |
|---|---|---|---|
| a = 1/6 | 4,900 | 143,000 | 887,000 |
| a = 1/7 | 5,000 | 14,100 | 27,700 |

Wave energy: 9,000 and 7,700. The long wave itself stays intact.
- At 1/7 the heat grows steadily, by about 45 per tick (random residues at 1/6 predict 44). OI's rule gains 2/27 in the same units: 600 times less.
- At 1/6 it accelerates and gathers in blinking short waves, where the two frequencies merge.
- Heat passes the wave's energy after 4 to 6 periods. The report tested one.

## 2. The programme's theorems
- **Whole-number linear laws:** consistent. For a = 1 short waves grow; a = 1/6 isn't whole; rounded, the law isn't linear.
- **Rounding theorem:** no conflict. It covers one number per cell and a rounded neighbour sum. Here the vector constraint at each place *is* an exact additive kept quantity of a rounded rule, but not an energy. Whether an exact energy exists is undecided; the natural one heats.

## 3. One speed from collisions (P4)
The proof holds.
- **It assumes boost symmetry in another form.** Keeping ΣE·v means that the centre of energy moves uniformly: the conserved quantity of boosts. Replace "No boost symmetry is assumed" by "it enters as the kept energy flow".
- **F8 is partly avoidable.** The proof needs v = ∂E/∂p and kept Σp. If E = a·ω and p = a·k with a different a per kind, one c still follows. A different ratio of E/ω to p/k per kind breaks it.

## 4. On the net
**P5's gap:** E² needn't be periodic, because frequencies count only modulo 2π. In one dimension pure movers have E² = k² exactly.
*Repair (d ≥ 2, finite-reach linear rule).* If ω = √(c²k² + m²) on an open set, analytic continuation makes e^{iω} an eigenvalue for all k. Shift k₁ by 2πn: the same finite matrix would need infinitely many eigenvalues. ∎

**The headline fails.** P5 excludes only waves that *collide richly*. Free waves are exact sources. For OI's unrounded one-number rule, total energy, uniform motion of its centre, total flow and Σx∧P are all kept exactly (finite lumps, exact fractions, d = 2 and 3; the rounded control fails). A local symmetric stress should then exist *(argued)*.

> *Changed statement:* "Free net waves can be an exact source of the linear constraints. Waves with P4's collisions can't. Whether matter that *feels* h can is open."

So the first obstacle is back-reaction.

**P7** covers only symmetries acting linearly on matter.

## 5. What it is
**Supplied:** twelve numbers, their directions, both constraints, the coefficients, allowed starts.

> *Fair statement:* "This is a staggered leapfrog scheme for linearised general relativity in a fixed gauge, the counterpart of Yee's scheme for light. Linear Regge calculus uses the same double curl (from memory). It shows that net, ticks, reversibility and rounding are compatible with exact linear constraints. OI's rule has one number per cell and none of this structure. This isn't evidence for OI."

Possibly new, and neat: exact constraints under rounding.

## 6. The decisive question
Not quite. Violations are stored for ever: a momentum error e gives V = Σe, and the scalar constraint sums it again. So "bounded for ever" nearly means exact *(argued)*.

> *Better:* "Is there a one-to-one, finite-reach rule in which matter feels h and the four constraints, with matter's and the tensor's own energy included, hold exactly at second order? If not, for how many ticks, as a function of wavelength, do they hold?"

*First test:* one free wave as source, coupled back once. For OI a prior question remains: why would its cells carry a tensor?

**Required changes:** the source headline; t³ growth and negative energy; symmetric rounding with a < 1/6; the boost remark; P5.
