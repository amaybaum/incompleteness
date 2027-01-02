# Direction 9: how good is energy for long waves of the rounded rule?
Start 16:11 UTC; processor time 24 s. Three sheets sealed (`SEALED.txt`). Proofs: `PROOFS.md`. One author, unreviewed. A = amplitude, λ = wavelength, ω = angle per tick ≈ 3.6/λ, V = cells.

## Answer
**Rounding heats, steadily and without limit.** Residues act as independent kicks: every active cell gains 2/27 of an energy unit per tick. Total energy is good only for t ≪ 178·A²/λ² ticks. The wave itself survives far longer than its energy balance.
**Empty space doesn't stay cold.** Any sufficiently strong packet ignites the space around it; the created energy grows like the volume reached × time.
So for long waves the free wave equation is a good approximation of OI's rule. **Conservation of total energy isn't.**

## 1. Identity and worst case *(proved)*
- Exactly: E′ − E = Σ ε(x′ − y), ε = residue/3 ∈ {−1/3, 0, 1/3}. The local balance has exactly this error per cell.
- |√E(t)/√E(0) − 1| ≤ t/(3A sin ω).
- Guaranteed good for n periods if **A ≫ nλ²/2π**.

## 2. What really happens
**Rates per cell and tick** *(simulated)*

| Case | Predicted | Measured |
|---|---|---|
| OI's rule, d = 3 | 0.0741 | 0.0741, 0.0725 |
| OI's rule, d = 1 (plane waves) | 0.0741 | 0.0750, 0.0715, **0.0591** |
| Odd bond rounding (D6 T6), d = 3 | 0.444 | 0.443, 0.447 |
| Bond rounding, d = 1 | 0.148 | 0.144, 0.146, 0.150 |
| Unrounded | 0 | 0 to rounding error |

The value 0.0591 misses my 10% limit. It belongs to the largest wave (A = 1,000), which itself lost 0.9% of its amplitude; that accounts for the gap.

**Exponents**

| Good for one period | Needs |
|---|---|
| guaranteed (worst case) | A ≫ λ²/6 |
| total energy, real behaviour | A ≫ λ^1.5/10 |
| energy in waves longer than λ | only the threshold below: lasts about 25A² periods |
| the same, bond rounding | about A²λ² periods |

**Small waves can't move.** Rates are whole numbers. Below **Aω ≈ 1/2, that is A ≈ 0.14λ**, the start rounds to a wave without the right motion. Then three things happen *(simulated, d = 1)*:
- it stands still for ever, if all cells round to rest;
- under OI's rule even A = 1 usually breaks up and heats (e from 0.02 to 94 in five periods at λ = 273);
- under bond rounding it breaks up but often stays cold.

Above Aω ≈ 1 the wave follows the linear rule.

**Is bond rounding better?** For long waves yes: momentum is kept and the heat per wave falls like k² *(confirmed in three of four bands; the longest band, with few waves, gave 1.8 times the prediction)*. In total energy it is worse, by 2d.

**Ignition** *(simulated)*. A resting packet of height 100 in exactly empty space:

| | Energy at start | Later |
|---|---|---|
| d = 1, 4,000 ticks | 4,752 | 608,000 (OI's rule), 1,517,000 (bond) |
| d = 3, 60 ticks | 197,000 | 532,000 |

In d = 3 the gain is 0.99 × (2/27 × heated volume × time).

## 3. The long run
**Theorem** *(proved)*. On a finite box without wrap, every orbit of both rules either repeats exactly (up to adding a constant and a chessboard), or its energy grows beyond every limit, forwards **and** backwards in time. So whole numbers allow no thermal state.

**With wrap at q.** Wrap enters when |x| reaches q/2. Noise spreads with variance 0.0562·t in three dimensions *(predicted; 0.0548 measured, zero waves removed)*. The wave's end came at

> t* ≈ (0.23 to 0.30)·q² *(side 64, q = 24 to 48, A = q/8)*

Values were then evenly spread *(side 24)*.
- *Corrected prediction:* my first test, on side 24, didn't give a constant t*/q² (0.19, 0.16, 0.06). In a finite box two waves without restoring force add 2/27·t³/(3V) each. Then t* ~ (q²V)^(1/3) once V ≪ q⁴.
- *Not every start ends there:* still states never change, and one-to-one laws return. "Ordinary starts look evenly spread after t*" is computed, not proved.

**Lifetimes together**

| What ends | Ticks |
|---|---|
| Total energy (heat = wave energy) | 178·A²/λ² |
| Energy of waves longer than λ | 42·A²·λ |
| The wave itself (wrap; large net, A ≤ q/8) | ≈ 0.25·q², independent of λ |

For A = q/8 the first is 2.8·q²/λ². So for λ above about 4, heat exceeds the wave's energy **before** wrap ends the wave.

**What it means for "approximate energy, hence approximate gravity"**
- The energy error does compete with the source. After 178A²/λ² ticks the created heat per cell equals the energy density of the wave. It is positive on average, and even throughout the heated region.
- A source must count *all* energy to be universal. Counting only long waves helps the balance, but isn't universal, and needs an observer who can ignore the heat.
- An even background could be subtracted. Its fluctuations over a region of size λ are smaller by about λ^1.5 *(argued)*. But ignition makes the background uneven: heated inside the signal cone, cold outside.
- Long waves here are free: approximate energy without interaction.
- **Verdict:** at fixed A the total-energy error grows with λ. The route through total energy **fails** for the selected rule. Long-wave energy alone stays good for about 25A² periods.

## 4. Is there a whole-number rule with exact energy and interacting waves?
**Yes, provisionally** *(proved, not simulated)*. Two kinds on a chain; even and odd cells take turns. Each value is reflected, x → left + right − x, but only if the interaction energy between the kinds stays the same; otherwise it rests. Energy is additive, of finite range, never negative and exactly kept; the law is one-to-one; without interaction it is the exact wave rule. Heating without limit is impossible. *Price:* turns mark places and times; the speed is set by hand; blocked moves can create frozen regions; interaction works only by refusing moves. In three dimensions the reflection needs division by 3, so most moves are refused, and it is unknown whether good long waves survive.

## Strongest objections
- Independence of residues is computed, not proved.
- Specially arranged starts may stay cold.
- Lifetimes were tested for q ≤ 128; q = 2¹⁶ is extrapolation (about 10⁹ ticks).

## Next question
Does an exact-energy whole-number rule in three dimensions carry long waves with one speed? *Wrong* if refused moves destroy every wave within one period.
