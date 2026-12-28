# Direction 19: long waves that feed and feel the tensor
Start 17:01 UTC; 0.34 s of processor time; sheet sealed; proofs in `PROOFS.md` (R0–R6). One author, unreviewed.

## Answer
**Yes, for long waves and at second order.** There is a one-to-one, finite-reach rule whose four constraints hold up to relative order k² *(existence proved, at fixed order in the wave strength)*. **It imports general relativity's vertex.** It is a test of possibility, not a derivation. Lifetimes beyond one gravitational time T_g remain unproved.

## 1. Does the continuum's answer transfer?
**Yes, by centred differences and averages.** In D15's gauge (lapse 1, shift 0) the matter law becomes

> ẍ = c²Lap x + ½(tr p)ẋ + c²[½∂ᵢ(tr h)∂ᵢx − ∂ᵢ(hᵢⱼ∂ⱼx)]

The h–h terms are the quadratic parts of the standard Hamiltonian (`PROOFS.md`). I didn't write out each term on the net.

**What is lost:**
- the product rule, and with it exact freedom of coordinates (relative error k²);
- equal behaviour in all directions, at the same order.

**One speed is needed now** *(proved)*. Free sources allowed any speeds. Once matter feels h universally, its speed must equal the tensor's. Otherwise the scalar constraint fails at order k⁰. Here both have c² = 1/3, because the tensor's coefficient was chosen so.

**The gauge matters:**
- *D15's gauge:* resting matter makes h grow like t². The expansion ends after a free-fall time, before T_g.
- *Any other lapse and shift:* the linear constraints stay exact on the net *(proved)*. With wave laws for lapse and shift, the expansion should reach about T_g *(argued)*.

## 2. The rule
Let M₀ be the exact rule for free sources (C10) and N the vertex terms, centred. Then

> u(t+1) = M₀²u(t−1) + 2M₀N(u(t))

- It is one-to-one for *any* N *(proved)*. It costs a second copy of the state. So reversibility alone forbids nothing.
- For smooth starts that satisfy the constraints, the false source per tick is at most C·k² times the single terms of the law *(proved through second order)*.
- Errors add up like t (vector constraint) and t² (scalar).

**Test** *(fields depending on one direction, continuous ticks, full vertex)*. Fall of the constraint error per doubling of the wavelength, last step:

| | Scalar | Vector |
|---|---|---|
| two-point differences | 3.95 | 3.98 |
| four-point differences | 15.8 | 15.6 |
| matter 1.2 times faster than the tensor | 0.98 | 3.95 |

These match the sealed predictions. A side prediction about amplitude failed for the scalar constraint.

**Relative order k⁴** is reachable with longer reach *(argued; supported by the test)*. The exact source exists for every symmetric finite-reach wave law *(proved)*. But matter's law must then change: OI's own law already misses at order k².

## 3. Lifetimes
- *Now supported:* a vector error of about (k²/2)(t/T_g), up to about T_g and in a suitable gauge *(estimated)*.
- *Not supported:* the 5 and 500 T_g of C10. They lie outside the expansion.
- The scalar constraint may fail earlier.

## 4. Supplied
The tensor, its constraints and directions, the whole vertex, equal speeds, the gauge, a second copy of the state, fractions, smooth starts with their 1/r fields. OI supplies only matter's free law, unrounded.

## 5. Where it stopped
- The full rule wasn't run in three dimensions, nor with its ticks.
- Nothing is known about growth of short waves or of the difference between the two copies beyond this order.
- Rounding isn't covered.

**Next test:** the ticked rule in three dimensions, two wave packets, up to T_g.
