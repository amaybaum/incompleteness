# Strand C, first attempt: one law, one complete experiment

**Short answer.** The linear XOR rule cannot do it: no additive law lets one part of the world decide what happens to another. A single three-way interaction is enough. I give a reversible rule, 5 bits per site, that repeats the whole cycle untouched from outside. Two premises go beyond OI: a non-additive law and a supply of known pulses.

## 1. What additive laws cannot do

*Setting.* States form an additive group; each tick is an additive map plus a constant, possibly time-dependent. Prepared bits are placed additively (each on its own sites).

**C1 (no decision).** The effect of a change `a` at any later tick is `U^t a`. It does not depend on the background or on any other prepared bit. So no register can hold "`h` if c=0, `r` if c=1". *Proof:* `F(s+a+b)-F(s+a)-F(s+b)+F(s)=0`; the choice `(1+c)h+cr` has the value 1 there. **Status: Lean** (`additive_effect_independent`, `no_affine_choice`). So nothing inside can choose or switch; "replace the outer bits by r" needs an outside hand.

**C2 (information form).** The bits are h, c and other bits w, with c independent of (h,w). The register is `Z = Ah+Bc+Mw`. Then `I(h;Z|c=0)=I(h;Z|c=1)`. *Proof:* `Bc` is a known shift. A random w can mask h, but c cannot decide this. **Proved on paper.**

**C3 (two-bit interactions are not enough).** All 24 one-to-one maps on two bits are affine. So a law built from such steps falls under C1. A decision needs a three-bit step or richer cells. **Lean** (`two_bit_affine`).

**C4 (no waiting memory in the XOR rule).** On the infinite lattice in dimension d ≥ 2, if two histories differ only inside one fixed ball at all later ticks, they are equal. So no finite pattern rests, oscillates or glides. *Proof:* a difference is itself a solution. If its size stays bounded, some shape repeats: `U^T s = x^a s` with s ≠ 0. Then `det(U^T+x^a)=0`, so `tr U^T = x^a+x^-a`, which has at most two terms. But `tr U^T = p^T +` lower powers of p, where p is the sum over neighbours. It contains `x_i^(±T)` for every i, so it has at least 2d ≥ 4 terms. **Proved on paper**. C4 fails for d=1 (gliders) and on a finite torus (recurrence).

*What additive laws can do:* copy onto a blank, undo a copy, delay, echo, mask; some have resting bits. But if the law is the same everywhere, no place is special as "apparatus".

*Strongest objection:* a preparer could store the product `ch` in the initial state. Then the preparer decided, not the law. "Additive" here concerns configurations, not quantum amplitudes.

## 2. A law that can: the cross rule

Square lattice. Each site has four movers E, W, N, S and one resting bit s. Each tick, at every site:
- `f = (E xor W) and (N xor S)`;
- if f=1, s flips and the movers go straight on;
- if f=0 and s=1, movers bounce (E↔W, N↔S);
- then every mover takes one step.

The rule is one-to-one, time-symmetric (**Lean**, `cross_reversible`; exact backward run checked), the same everywhere and in all four directions, and conserves movers.

**Apparatus** (D=3): register m=(0,0), mirror v=(0,-1), answer register a=(0,-2) (together the "observer region"); outside, relay b=(3,-2) and door d=(3,0). All start empty; two pulses crossing at v form the mirror.

**One run** (tick at the named site):

|Tick|Event|
|---|---|
|0|signal j meets a clock at a: answer recorded, s_a=j|
|1|a pulse reads a; at tick 4 it sets b=j|
|7|a pulse that passed b only if j=0 sets s_d=1−j|
|5→8|h leaves and reaches the door together with reference r|
|8|j=0: h bounces back, r is sent away. j=1: h leaves for ever, r comes in|
|11|the arriving bit meets a clock at m: s_m = j ? r : h|
|8, 9|b and d are undone|
|14, 15|a and m are reset; trapped clocks leave|

**Computed exactly** (`cross.py`, `t1`–`t5.py`):
- All 8 data, all 64 pairs and all 512 triples of runs are correct at period 15. Periods 1–14 fail.
- *Any number of runs:* lanes cross only inside a small box and movers on one line pass each other at empty sites, so waste never returns. At phase 2 the box is the same function of the current data in runs 2 and 3; induction gives the rest.
- *Route:* with D=6, flipping h changes the observer region at ticks 4–6, not at 7–15, and again from 16 if and only if j=0. Flipping s_a at tick 1 reverses the decision; removing or adding the passing copy of j then does not. So the memory decides.
- *Cost:* 5 active sites, 15 ticks, 12 known pulses per run, 2 once for the mirror.
- *Memory:* later resets keep it longer (tested to 44 ticks).

**Controls.** Leaving out any one of the 12 pulses breaks it (16–32 of 64 pairs survive). So do one-tick shifts, except setting b early, which uses the passing copy. Laws without the flip, without the bounce, or with an additive flip fail.

**More apparatus.** A mirror placed in advance at (7,0) returns the "lost" h when j=1, and an extra clock records it (r is then blocked). So the loss holds only while nothing stands ahead of h.

*Strongest objections:* the timing is written into the initial state by design. The model is classical. I do not claim it is the smallest.

## 3. The price of renewal

**C5.** In each run a record y_i is written in the apparatus A by carriers that then leave. The reset is a one-to-one map on A×S alone (S: the supply, starting in a known state) and makes A ready. If all record series occur, `(y_1,…,y_K) → final state of S` is one-to-one, so **K·r ≤ log2|S|** for r-bit records. *Proof:* run the resets backwards. **Proved on paper.** Undoing with a returned copy avoids the cost (b, d). For a and m the machine pays one bit each: the exit time of a clock.

**C6 (finite world).** Every orbit of a one-to-one law on a finite set is periodic. So no record lasts for ever, and endless new data are impossible. **Proved.** On rings of side 45–151 all prepared runs worked (1–8). Exactly one circuit after they made it, the same two pulses destroyed the mirror.

## 4. Irreversible laws

A step that sets s to 0 whatever it was resets without waste. C5, backward reconstruction and guaranteed recurrence are lost. But on a finite set, any law acts one-to-one on the states that survive for ever (`∩F^t(X)`). So a closed finite world gains no endless new data either. **Proved on paper**; no irreversible machine built.

## Status against OI

- Derived from OI: C6 for a finite whole; C5 for a one-to-one law.
- **Necessary for a record to decide what returns: a non-additive law** (C1). OI does not supply it.
- In a model only, with a supply of known pulses: the full cycle.

## Failed attempts

- My one-dimensional layouts: a register in state 1 blocks the line, and waste meets the supply.
- First ring test: supply longer than the ring; discarded.

Lean: `lib/OIBridge/LinearGate.lean` (copy in `C/`), no `sorry`.
