# Second check 14: repair of direction 19
Start 17:07 UTC. No programs. Proof in `PROOFS.md` (S0–S7). One author, unreviewed.

## 1. Is K2 right?
**Yes** (recalculated): R0's stress is the minimal one plus G = −(c⁴/4)(∂ᵢ∂ⱼ − δᵢⱼLap)x². I had dropped the term. As h·G it spoils the next order at relative k⁰. R3 was false for the rule as written.

K2 is also right that "2M₀N" needed the linearised M₀, that starts and centring weren't shown, and that a second copy makes any rule reversible.

## 2. The repair
**Source.** With n = (c²/4)x², add c²(DᵢDⱼ − δᵢⱼLap)n to T. Its divergence is exactly zero, so the linear constraints stay exact.

**Rule.** "2M₀N" is replaced. Two copies take turns: each moves by the free rule plus kicks computed from the other. This is one-to-one without linearising anything.

**Proof at order ε⁴, in short:**
- *Starts:* they exist on the infinite net; both constraint orders are solved by potentials.
- *Both copies:* started equal, they receive equal kicks and agree through ε⁴.
- *Unknown higher fields:* they drop out of the constraint error exactly.
- *Centring:* time reversal and point reflection allow only odd weights (3, 5, …) in k. So no relative order k appears.
- *Leading weight:* it is Einstein's constraint identity, hence zero. Here the repair is needed.
- *Remainder:* relative order k².

**Not done:** the kicks are fixed by a placing prescription, not printed term by term. Nothing was run.

## 3. What I would sign now
> **(Proved on paper, unreviewed.)** *Import general relativity's second-order terms, with lapse 1 and equal speeds, and place them centred on the net. Then there is a one-to-one, finite-reach rule with fractions, using two copies of the state. For smooth starts that satisfy the constraints, its four constraints fail at order ε⁴ by at most C·k²·(k³U²) per tick. U is the fields' size, and k³U² the size of the single terms. These errors add up like t in the vector constraint and up to t² in the scalar one, besides growth of U.*

This is a statement about the expansion in wave strength. It isn't convergence at finite strength, and it isn't evidence for OI. In substance it is a difference scheme for Einstein's equations.

**Argued:** relative k⁴ with longer reach.
**Conjectured:** validity up to T_g with wave laws for lapse and shift.

**Withdrawn:**
- R3 and its rule as written in direction 19;
- "now supported" lifetimes, and C10's 5 and 500 T_g;
- the planar test as support for the *rule*. It checks an identity at one instant;
- reversibility as an achievement.

**Next:** print the kicks, then run the rule in three dimensions with a tensor wave.
