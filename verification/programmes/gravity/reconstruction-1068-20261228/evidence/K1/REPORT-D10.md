# Critic K1 on direction 10 (a protected speed in three dimensions?)

Programs: `k16.py`, `k17.py`, `k18.py` (21 s). "Paper": derived here. "Recalled": from memory.

| Claim | Verdict |
|---|---|
| T1, whole-number speeds | CORRECT; two hypotheses to add |
| T2, half-turns plus three-fold turn | Proof CORRECT for spinors; the wording in REPORT is WRONG |
| T3, partner shifts the speed | CORRECT; "the partner isn't light" is incomplete |
| Section 4, interaction in noise | CORRECT, confirmed independently; K not final |
| T5(a) blindness, T5(b) protection | CORRECT |
| "No weaker rule will do" | WRONG |

## 1. T1
**The proof is complete.** I checked each step: on an axis the half-turn splits U; each entry divides a unit, so it is a unit; the second half-turn pairs them.

**Add two hypotheses.**
- The phase must be an exact symmetry of the *whole* tick. Otherwise F′(0) needn't be complex-linear.
- "Differentiable" excludes finite and whole-number cells. So T1 says nothing about OI's actual rule, only about a real-number version.

**Not empty.** The Weyl walk belongs to the class: all three half-turns hold to machine precision, m = (1,1,1).

**What it is worth.**
- "In the quiet world, at any interaction strength" is true by definition: only F′(0) counts there.
- c = 1, 2, 3 … are all allowed. *Equal* speeds need the reach bound. Then T1 says "everything moves one cell per tick along each axis". The programme's question for stream C had excluded exactly that reason.
- Bounded content clashes with OI's own picture, where a large hidden part is the rule.
- The walk has further light waves away from k = 0, also of the opposite handedness. All have speed 1.

## 2. T2
The proof is right: √3·m must be whole.

**But REPORT says "exact cubic symmetry and a moving two-component kind exclude each other".** *Counterexample:* the unrounded wave rule x″ = (1/3)Σ neighbours − x. Its state (now, before) has two components at one place and finite reach both ways. It has full cubic symmetry and c = 1/√3 in every direction (computed: 0.57735 on three directions). Here turns act trivially, and U isn't norm-keeping in the plain sense.

> *Changed statement:* a two-component kind **on which the turns act as on a spinor** can't move if the three-fold turn is an exact symmetry.

**No conflict with known walks.** The Weyl walk has only the half-turns. The published "isotropy" of that walk means this small group (recalled).

## 3. T3
**Correct.** I re-derived the 2×2 matrix, and the behaviour under point symmetries, tick reversal, phase and reach. The massless point stays exactly at k = 0.

**A missing point.** At k = (π,0,0) the walk has U = −1. There the *partner* −U⁻¹ is light. (Computed: two light waves, wholly partner, speed cos φ.) So this construction doubles the number of light waves. A symmetric rule that limits this number would exclude it.

**What follows.** No symmetry that acts only *within* a kind protects its speed once a partner **with the same phase label** is allowed. Symmetries that act on states, such as blindness, aren't covered. "No protection by symmetry" would be too strong.

## 4. Interaction in noise
**Formula:** re-derived; the first terms 7/16 and 13/32 agree. The noise of opposite handedness gives the same numbers.

**Own simulation** (full nonlinear world, response to a small plane wave; two cells behind the front, 6 ticks, divided by (gn)²):

| gn | x | y | z |
|---|---|---|---|
| 0.3 | 0.36(5) | 0.36(4) | 0.34(5) |
| 0.15 | 0.80(4) | 0.63(5) | 0.80(5) |
| 0.075 | 1.12(6) | 0.80(5) | 1.07(5) |
| formula | 1.09 | 0.91 | 1.09 |
| 0.15, opposite handedness | 0.74(6) | 0.66(6) | 0.76(6) |

So the missed margin was indeed higher order. The effect is real.

**K isn't final.** The terms change sign after about 20 (y) to 40 ticks (x, z), and stay so until about 80. From samples up to 89 ticks I estimate K ≈ 1.2 (x, z) and only **≈ 0.8** (y), instead of 1.29 and 1.04. The sign survives; convergence isn't proved. The clean claim is the one at fixed t.

## 5. T5
**(a) and (b) are correct,** and short: (a) is the fundamental theorem of calculus. (b) holds for a fixed number of ticks; long times and k → 0 needn't commute.

**But blindness isn't necessary.** Equal *responses* in every state is more than an equal *speed*.
- *Counterexample in d = 3 (paper).* Let C turn each kind by the other's size in the cell. Take F = C⁻¹AC. It is one-to-one, norm-keeping, of finite reach and fully translation-invariant. It isn't blind. Yet F^t = C⁻¹A^tC: contents arrive exactly as in the free walk, in every state. (It is free motion in disguise.)
- *In d = 1:* direction 8's opposite movers. Phases depend on the state, the speed doesn't (C4, 1a). So the report's "I have no example" overlooks one.

> *Changed statement:* blindness is **sufficient** for protection. It is equivalent to the stronger demand that slopes respond identically in every state.

**No single law has everything,** as the report admits: the norm-keeping example lacks full translation symmetry. So T1 and T5 meet only in a law that runs away in strong noise.

## 6. Comparison with C4
No contradiction. C4 finds the same two Weyl walks, and leaves d = 3 with interaction open. D10 closes part of it: **on-site phases don't protect the speed there.** C4's massive carrier contains a partner with the same labels. So T1 doesn't fix its speed; the shared step does.

## 7. For #2030
> For real-valued contents on a cubic net, a common speed can be fixed by counting, if spinor type, a short reach and a full list of contents are supplied; ordinary on-site interaction in noise still shifts it, and none of these conditions has been derived from OI.

**New?** T3 is simple and useful. T1 is close to known winding arguments (recalled).

**Biggest gap:** an interaction that really scatters, keeps the norm and protects the speed in three dimensions.
