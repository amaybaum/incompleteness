# Direction 1: can the total energy be its own source under a local law?

## Answer
**Yes, it exists, and it isn't a relabelling. But only with declared inputs, and with the wrong sign or an unstable field.** In continuous space and time I give a whole class of such laws. The exact condition is simple: *the clock of every place can be moved separately.* If energy is positive, like bodies repel. If they attract, one vector field per link has waves of negative energy. General relativity escapes through a field with more components. Causal boundaries in the attracting world **violate** the first law.

Proofs: `PROOFS.md`. One author, unreviewed. No novelty claimed: the static attracting case is Einstein's theory of 1912, and gauged clock shifts are close to known gravity theories.

## 1. The empty solution, excluded first
For any law with any link field D, h := div D/κ is "conserved" and "its own source". So the question is empty as worded. That was the gap in my old Theorem 2, which I don't use. I therefore require:
1. h is defined on *all* states, also those violating the constraint, and its sum **generates the motion** there;
2. κ ≠ 0, D is an independent variable, and h contains D;
3. div D − κh is constant in time at every place.

The empty solution fails 1: its sum is a surface term and moves nothing. General relativity meets 3 on its allowed states only, and there needs its momentum constraint too.

## 2. When does one law define h, its current and D' together?
**Theorem 1** *(proved; Hamiltonian laws of finite range).* Condition 3 holds on all states **if and only if** the law is unchanged when any one cell is moved along its own energy flow while the link variables A at that cell shift. A is the **clock offset** between neighbours, and D is its partner. *Objection:* this is Noether's theorem. Its value is that it names what must be built in.

**Theorem 2** *(proved; also checked symbolically in d = 2, with a failing control).* Every law made from fields, their rates, D_i = ∂_i − A_i∂_t and the rate of A has the property. With kinetic term (s/2κ)Ȧ², div Π = h − const(x) at all times, where Π = D/κ. The field's energy sκΠ²/2 is part of h, and matter loses or gains what the field gains or loses.

Run in d = 1 (three kinds, one of them radiation; sealed sheet; κ = 0.004):

| | s = +1 | s = −1 |
|---|---|---|
| total energy | 17.994 → 17.994 | 16.601 → 16.601 |
| matter alone | 17.281 → 17.111 | 17.281 → 17.514 |
| total momentum | unchanged to 6 decimals | same |
| spread of h − div Π at the end, 256 / 512 / 1024 points | 0.6 / 10⁻³ / 10⁻⁷ | 0.9 / 4·10⁻³ / 2·10⁻⁷ |
| the two massive lumps | move apart | approach |

**A necessary condition in this class:** signal speeds must be bounded. If energy grows like momentum squared, the law has no solution for fast waves, however small the offset *(proved)*.
**It stops working** when offsets × speed reach 1, after a time ~1/|Ȧ|. Clocks must then be re-synchronised *(argued)*.

**On a net:** with ticks an exact finite-range version is easy, but only as a **relabelling**: each cell keeps an additive energy store. One natural genuine construction fails with finitely many continuous variables per cell. It needs a strict signal delay inside the cell *(proved for that construction only)*. A genuine tick law is **unresolved**.

## 3. Relabelling or genuine?
- *One dimension.* Maps M' = M + e·f(M) commute for all e exactly when f is affine; then M = Φ(sum of fixed charges). The coordinator's claim holds as a theorem *(proved)*. A term M² doesn't commute: bodies must exchange energy when they pass, or can't pass.
- *Two or more dimensions.* The exponential substitution makes **empty space** linear, not the sources. Each body then counts with a factor set by the field at its place. In the attracting static world

 **E = Σ m_i √N(x_i)**, N = rate of the clock at x_i.

 So the total depends on the arrangement. Every isotropic self-source with a(0) ≠ 0 in Δu = κρ − a(u)|∇u|² is genuine *(proved to first order in κ, d = 3)*. Several components aren't needed for that.

## 4. Attraction needs more than one vector field
**Theorem 4** *(proved; quadratic static field energy of finite range, cubic symmetry, one component per link, d = 3).* If distant like sources attract with a 1/r tail, long transverse waves have negative energy, and the energy is unbounded below with the constraint kept.
*Reason:* finite range forces one number at long wavelength for both the radial and the transverse part.
**Dropping the transverse part costs locality** *(proved)*: a curl-free D must react far away at once when matter inside moves differently.
*General relativity passes:* a symmetric tensor allows two independent numbers. So "space that responds" is needed for a **stable, local, attracting** self-source, not for self-source as such.

## 5. Tests T1–T5

| | Result |
|---|---|
| T1 | passed; device not modelled |
| T2 | passed: total momentum conserved |
| T3 | *Producing* and *responding* both equal energy, with the same κ, for every kind, radiation included *(proved for weak waves in a uniform field)*. In the run the lumps' accelerations agree with the field averages within 2–6%. *Resistance* = energy/c² needs one limiting speed: **supplied** |
| T4 | passed: a constant only changes the constant of the start |
| T5 | **not passed.** The offset field, its kinetic term, κ and s are supplied |

**Second conserved scalar:** preservation allows the source h + μν for every μ *(proved by example)*. One ratio survives only because condition 1 demands the generator as source. So universality is still not forced by conservation.
*Level:* compatibility, conditional. *Inputs:* flat space and continuous time (part of F5), the field term (F2/F6 in kind), one limiting speed in the examples (F5).

## 6. Freezing, reading, distant clock
- *Reading:* the surface flux gives the inside energy exactly at every tick, while matter moves. So the exact form of N's recommended question has a positive example for s = +1 (reciprocal, one-to-one, positive), but the starts aren't independent: D is adapted to matter.
- *F3* doesn't act: its free interior is missing. *F7* doesn't act in its present form: with fixed flux all allowed states have the same energy.
- **Freezing returns by definition:** if clock offsets are declared unobservable, every remaining interior quantity stands still *(proved)*. Motion exists only relative to a place's own clock.
- **Distant clock: yes.** Adding dm costs dE = N·dm, and N depends on distant matter. A ball inside a shell of mass 40 (κ = 0.5): price 0.818660, N averaged over the ball 0.818660; without shell 0.953930 for both. This is what K2 says general relativity uses.
- *The strength of the self-source is fixed by this:* only a = ½ gives price = N. Computed ratio 1.024 (a = ¼), 1.000 (½), 0.954 (1).

## 7. Causal boundaries: the first law fails
In the attracting static world N = w² with w harmonic in empty space. So **every** smooth static boundary with w = 0, of any shape, has dN/dn = 0. For round ones E = 8πb/κ and A = 4πb²: dE ≠ 0, but K·κ_surface·dA = 0. **No K works** *(proved)*. Finite matter at rest doesn't form such a boundary.
*Meaning:* a total energy that feeds itself and knows the distant clock is **not enough** for the first law. This is a counterexample.
*Remark, no evidence:* with a = 1, the flux would obey the relation with K = 1/(8πG). But that flux is no longer the price of matter. In general relativity stresses are sources too, and space responds.
*Honesty:* the values for a = ½ were estimated before sheet 1, and those for a = 1 before sheet 2.

## Failed attempts
- A genuine self-source on a finite-range net in continuous time: blocked as in section 2.
- Boundary with finite κ_surface at a = ½: impossible.

## Recommended question
**Does stability alone force responding space?** That is: must every local law with a genuine self-source, attraction and energy bounded below carry a symmetric tensor whose stresses are sources too? And do its static boundaries then have κ_surface ≠ 0 with the first law?
*It would be shown wrong* by a stable, local, attracting self-source with a vector or several scalars only, or by a tensor one whose settled boundaries break the first law.
**First for a critic:** section 4 (does the matter part of h rescue the sign?) and Theorem 2's condition 1.
Processor time: 17.8 s.
