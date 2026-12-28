# Direction 15: spin-2 waves emerging on a net
Start 16:44 UTC; 0.3 s of processor time; sheet sealed; proofs in `PROOFS.md`. One author, unreviewed. Gu–Wen, Lee and 1704.05071 at abstract level only.

## Answer
**The linear theory works on OI's kind of net.** There is an explicit one-to-one rule, even in whole numbers with rounding, that keeps all four gravitational constraints exactly. Its two waves obey OI's own unrounded law.
**It breaks at the first interacting step.** An exact source on a net can't be ordinary waves, and places can't slide exactly.
Everything specific to gravity is supplied.

## 1. Does it avoid the missing items?
At **linear** order, yes. The energy is local, additive and lives in the bulk; it isn't a surface term. So neither the published locality argument nor our freezing results apply.

At the **next** order the tensor's own energy must be a source. Then the total generator becomes a surface term. If far-apart local quantities still commute and the clock stays the same, the published argument applies: exact universal coupling means no motion inside. So a moving world has either approximate universality or another notion of place.

*Free cells* remain a problem at every order: states that violate the constraint exist. A rule can keep the constraint, not enforce it. (In Gu–Wen, as I recall, violations cost energy.)

## 2. An explicit rule
Per cell two symmetric tensors h, p: diagonal parts on corners, the others on middles of squares.

> h′ = h + 2p − δ·tr p  p′ = p − inc(f(h′))

inc is the double curl. Choose f = h/6, or h/6 **rounded**.

| Property | Status |
|---|---|
| One-to-one, finite reach | proved |
| Three divergence conditions and the scalar one kept exactly, for **any** f, rounding included | proved; checked in whole numbers |
| f = h/6: exactly two travelling waves, 2cos ω = (2/3)Σcos k, **the law of OI's unrounded rule at every k** | proved; eight other modes don't travel, though they can grow slowly (checked at five k) |
| ω = ck | only for long waves; along an axis the speed is lower by the fraction k²/36 |
| Rounded: a wave of height 300 and length 16 | after one period amplitude 0.999, phase error 0.001 |
| Control: rounding *after* the double curl | constraints fail, as predicted |

*Lesson:* rounding needn't destroy a constraint, if it acts inside the curl. *Limits:* full shift symmetry holds only for fractions; with rounding only shifts by multiples of 6 survive. Heating wasn't tested and must be expected (direction 9).

**Supplied:** twelve numbers per cell, their link to directions, the coefficients, and starts that satisfy the constraints. Self-interaction through curvature is possible with exact constraints, but isn't universal gravity.

## 3. Sources
**What the constraint demands** *(proved)*. Energy, energy flow (momentum), a symmetric stress, and thereby centre and angular momentum, all exactly kept. That is stronger than an additive energy. The selected rounded rule already fails at the first item.

**Does this force one speed?**
- *Not by itself.* Contact gases from record 01 keep energy and its flow exactly, with top speeds 1 and 2.
- *With waves that really collide, yes (proved).* Suppose energy flow = E·∂E/∂k, every pair of kinds collides, and all outcomes with equal ΣE and Σk occur. Then for every kind **E² = c²k² + m², with one common c.** No boost symmetry is assumed, and no quantum theory of the tensor.
- *That the tensor wave has this same c* follows only if its own energy counts too.

**On a net this can't be exact** *(proved for analytic wave laws)*. E² is periodic in k; c²k² + m² isn't. The misfit is of relative order k².

**Sliding** *(proved for one number per cell)*. The interacting symmetry must carry matter along. No finite-reach shift rule on a fixed net closes under commutators. Several numbers per cell, and changing nets, aren't covered.

**For 2030 and 873.** The implication is usable in one direction: *exactly conserved energy flow plus rich collisions gives one speed.* It would replace "one speed" by a condition on collisions. The cost: a universal ratio between energy and wave number (F8), a kept energy and wave number, a symmetric stress, and the tensor field itself. OI supplies none of them. On a net the result is at best a long-wave statement, and errors of order k² would act as false sources, which excite the forbidden modes. Whether they stay small wasn't studied.

## 4. Verdict
**Open in the linear theory, blocked as an exact interacting theory in the classes treated, unexplored as an approximate one.** Nothing here shows that OI has such waves. Supplied are the tensor, its constraints, the start, and the coupling. The known lattice models show the same pattern: linear waves appear, full gravity doesn't (recalled).

**Decisive question:** can matter on a net be coupled so that violations of the constraint stay bounded for long waves, vanishing with k, without tuning? *Wrong* if errors of order k² build up in the scalar constraint, or if different kinds need separately tuned speeds.

## Strongest objections
- The rule is linearised general relativity written on a net.
- P4 assumes that packets act as bodies with E(k), and every outcome occurs.
- P7 uses the simplest matter.
