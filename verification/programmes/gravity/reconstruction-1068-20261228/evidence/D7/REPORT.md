# Direction 7: "energy generates the motion" for laws with ticks
Start 16:04 UTC. Processor time 0.4 s. Proofs: `PROOFS.md`; sheet sealed in `SEALED.txt`. One author, unreviewed. "Known" is from memory and provisional.

## Answer
1. **A definition without hidden freezing exists for real cells with a pairing**, and it is simply the flow. For whole-number cells only a weaker, central one works, and only for linear rules.
2. **OI's selected rule has no generator.** Rounded: no additive energy at all (L2). Unrounded: it isn't the time-one map of *any* flow, local or not (Theorem 3).
3. **Place-by-place pushes that commute "up to relabelling" can't give a momentum constraint on a net with real ticks:** they commute exactly (Theorem 7). With direct coupling of matter (D4's U) no energy then passes between places (Theorem 8).
4. **With whole ticks the required algebra can appear, but it is only a labelling convention** (Theorem 9). It is no evidence for gravity.

So in the classes treated D4's structure can't hold exactly on a net, at best approximately for long waves.

## 1. The definition
| Candidate | small ticks | excludes other kept quantities | no hidden freezing | Verdict |
|---|---|---|---|---|
| All exchanges that keep E (N's S) | yes | yes | **no** (K1) | rejected |
| All **canonical** maps that keep E commute with T | yes | yes | yes | **chosen**; equals "T is the flow of E, for a time that depends on E only" *(Theorem 1, locally)* |
| Product of exact local kicks | yes | yes | yes | names an E that in general isn't kept |
| Response to local tick lengths | yes | yes | yes | needs a family of laws; one T doesn't fix it. Energy at fixed ticks isn't kept in general *(known: Lee; variational integrators)* |
| Exchange with a clock variable | yes | yes | yes | same as the flow for real clocks; for whole ticks it returns the heights of the net |
| **Central:** next − previous = field of E | first order | yes | yes | works on whole numbers; see below |

**Central generator** *(Theorem 6, proved)*. For every linear canonical rule, over any number system, E = Ω(z,Tz) is additive, kept, of finite reach, and gives next − previous exactly. For kicked nonlinear rules it exists, in the natural coordinates, only if the kick is linear.

**When does a flow generator exist?**
- **Theorem 2** *(proved; known in substance)*. A law with an isolated blinking state (period ≥ 2) has none. Nonlinear laws typically have such states *(argued)*. For small smooth steps an approximate generator remains *(known)*.
- **Theorem 3** *(proved)*. In OI's unrounded rule, x'' = (1/3)Σ neighbours − x, the states that repeat after two ticks form a plane: constant plus chessboard. One tick **reflects** this plane. A flow can't reflect.
- **Theorem 4** *(proved, computed)*. The obstruction isn't universal. With x'' = x' + (1/6)Σ neighbours − x, the flow generator exists, is real, positive and has exponentially small tails, although massless waves move. *So the culprit is the second wave at the net's shortest wavelength.*
- **Theorem 5** *(proved; linear homogeneous laws)*. If both the tick map and its generator have strictly finite reach, nothing propagates. A strict top speed per tick and a strictly local generator exclude each other. Exponential tails are the least price.

## 2. Is there a freezing theorem?
- *Flow definition:* yes. If E depends only on the shell for all states of free cells, its field vanishes inside. The interior stands still. This is the published argument for tick laws that have a generator. **It says nothing about OI's rule, which has none.**
- *Central definition:* a weaker one. The interior returns after two ticks, z(t+2) = z(t), for ever. It may blink; nothing passes. This also holds for whole numbers.
- *Real motion with readable E* needs constrained states or an E that doesn't generate.

## 3. Local pushes
**Theorem 7.** *Hypotheses:* finite net; real tick lengths; energy h_x at each place; on the allowed states the two orders of any two pushes differ at most by a relabelling (a permutation, which may depend on the state); states without symmetry are dense among the allowed ones. *Claim:* the pushes commute exactly there.
*Why:* a continuous path in a discrete set of relabellings can't leave the identity.
If *all* states are allowed, nothing propagates at all (7a).

**Theorem 8.** Add D4's U (matter reads the responding field at its own place, undifferentiated; the partner field likewise) and reversible kinds of matter; allowed set connected and fixed by the h_x and the responding field. Then **no kind passes energy from place to place.**
On continuous space the same argument forced one common speed (D4, Theorem 1). On a net it forces standstill, because there is no momentum constraint to absorb the flow.
*Escape:* give up U. Then heights or a rest frame remain as a field: D4's trap, without protection of one speed.

**Theorem 9** *(proved; known type)*. Whole ticks, also with changing connections: if two possible pushes never disturb each other, cells can be named by what made them. Then pushes commute exactly. Any other way of carrying labels gives a commutator that is a relabelling and nothing more.
*Example (computed):* on a flat two-dimensional light-cone net, push slices along their own normal, rounded to whole cells. The two orders shift labels by up to 4,007 cells; the formula of general relativity gives 3,699; the largest difference is 8.8%, within the sealed limit. **So a flat, gravity-free, fixed net shows the "right" algebra.**

## 4. What this means for OI
| D4's missing item | Can a deterministic local rule supply it? |
|---|---|
| 1. Generator | **Selected rule: no**, rounded or not. Other linear rules on real cells: yes, with exponential tails. Nonlinear laws: typically only approximately |
| 2. States without place and tick labels | Can be declared for any rule. Exact consequences: none (T9) or standstill (T7, T8) |
| 3. Distances as variables | Can be supplied, as changing connections. Not derived |
| 4. Second differences of them in the energy | Can be written down where an energy exists. Not in the selected rounded rule |

- The published locality theorem (1409.2509) can't be applied to OI's selected rule, nor can D4's theorems: both start from a generator.
- That isn't a way to gravity: energy as a universal source is missing too.
- **What remains open:** an *approximate* generator for long waves, with a stated error. The unrounded rule has one away from the short waves (central energy ~ sin ω against ω).

## What this doesn't show
- Nothing about approximate commutation for long waves. Theorems 7 and 8 are exact statements.
- Relabellings that mix cells continuously, or cells created within a real tick, aren't covered.
- Theorem 5 covers linear homogeneous laws only.
- Theorem 3 needs even sides or the infinite net.

## Strongest objections
- Definition 1 needs a pairing. OI doesn't supply one; second-order rules with a symmetric neighbour rule have it.
- Theorem 7 uses that permutations are discrete. Whoever expects continuous shifts only after averaging may not mind.

## Failed attempts
Not found: a meaning of "local tick length" for a single whole-number map; a nonlinear Theorem 5.

## Recommended question
**How well can a deterministic local rule keep an additive energy, and the push algebra, for long waves?** Give the error as a power of (cell/wavelength), with rounding included.
*Shown wrong as a route* if rounding noise makes the error of the energy flow, or of the commutator, stay finite as wavelengths grow.
