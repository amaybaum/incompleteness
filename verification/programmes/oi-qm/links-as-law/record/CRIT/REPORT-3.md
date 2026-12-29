# CRIT, card 3: check of ALT's bound for bounded plans
**Verdict: the proof is correct, and it covers more than ALT claims.** Checked step by step on paper; controls by program (1,500 random sets of four plans on two pairs: no violation).
| Step | Result |
|---|---|
| 2 root 2 - S = (‖r0‖² + ‖r1‖²)/root 2 | correct if the four questions have sharp answers (square = 1). For plans with spoiling questions or helpers it becomes "at least"; the bound is unharmed |
| Means in multiples of 2^(1-k) | correct: every end of a plan with at most k questions has chance 0 or 2^-j, j <= k, in every simple state. 1,489 random states: none off. CONTROL halfway question: mean 0.707 |
| 3 - 2 root 2 m = ‖(a1 + root 2 r0)t‖², then 2‖r0 t‖² >= g(m) | correct, also when the root is below 1 (both directions of the triangle rule) |
| Averaging over end states | correct: each end of plan b0 can be split into simple states t with b0 t = ±t; ‖r0‖² is the mean over this basis. b1 likewise with its own basis (sign of a1 reversed) |
| Numbers | k = 1: 2.5858; k = 2: 2.7809; k = 3 **and 4**: 2.8257; k = 5: 2.8279; k = 6: 2.8282. No bound reaches 2.8284, since 1/root 2 isn't a fraction |

**What it covers** (missing sentences for ALT's text)
- *Adaptive plans, unequal lengths:* yes. k is the longest branch of the *one* bounded question; the other three may have any finite length. By symmetry any of the four can be the bounded one.
- *Spoiling questions, blank helper cells, coins:* yes, by one more step. Each question then is already decided, a fair coin, or a new simple question on the halves. So the plan is a mixture of sharp plans with at most k questions; S is an average, and the bound holds for each. All tested ends had the form 2^-j times a sharp simple answer (0 exceptions).
- *Other shared simple states, mixtures, third parties:* yes. A pure simple state of two sides is full pairs plus local cells up to local simple contacts (known; from memory: Fattal and others 2004). Everything else simple is a mixture of these.
- *Not covered:* decisions by a cell whose digit wasn't asked (no longer simple), questions between x and p, shared states that aren't simple.
**"If A0 and B0 always agree, S <= 5/2 in full quantum mechanics": correct.** Agreement makes both vectors equal, a. With s = ‖a1 + b1‖: S <= 1 + s + 1 - s²/2 <= 5/2. Holds for any dimension, unsharp questions too, and for any of the four pairs that agrees perfectly in the winning sense. Largest of 200,000 random cases: 2.4999. ALT's 2.5 plan confirmed with my own matrices (1, 1/2, 1/2, -1/2).
**Wording to keep:** the bound excludes 2.83 for bounded plans only. "2.5 is a wall" stays a guess. My sentences in the first return ("with simple contacts alone S stays at 2") hold only for one simple question per setting and must be corrected by ALT's 2.5. The random plans never exceeded 2, so they test the steps, not the bound's sharpness. Program b1.py; 18.4 of 120 processor seconds in all.
