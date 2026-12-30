# Self-clearing signal line at q = 2: Lean proof (`Line.lean`)

Lean 4.33.0 + Mathlib, about 16 s, no warnings, no `sorry`, no `native_decide`. Axioms of every result: propext, Classical.choice, Quot.sound.

**Objects.** `Rule X`: X(t+2,r) = (⌊(S+1)/3⌋ − X(t,r)) mod 2 for all t ∈ ℕ and r ∈ ℤ³, S on slice t+1. `rod` = `rod2.txt` as a 400-bit number (compared with the file by script: equal), period 4 in t and z, zero outside 0 ≤ x,y ≤ 4. `field w` = rod + w on the column (2,2), w : ℕ → ℤ → Bool. `LineRule w`: w(t+2,z) = w(t,z) xor (w(t+1,z−1) or w(t+1,z+1)).

**Theorems**
1. `embed`: `Rule (field w) ↔ LineRule w`, for every w. Both space-time sublattices.
2. `clears_explicit`: LineRule w; w(0,·), w(1,·) zero for |z| > L. Then w(t,z) = 0 for all t ≥ 3(L+N)+12 and |z| ≤ N. `clears` is the version "for every N there is T".
3. `repair`: X obeys the rule; slices 0 and 1 equal the rod except for 0/1 values on the middle column at |z| ≤ L (`StartsNear`). Then
   (a) every cell off the middle column equals the rod at all ticks;
   (b) X = rod for all x, y and |z| ≤ N, at every t ≥ 3(L+N)+12.
   `nothing_lost`: if such an X equals the rod on two consecutive whole slices, it equals the rod at all ticks. So a real error never vanishes from the whole line; it only leaves.
4. `signal_right`, `signal_left`: w = 1 exactly at z = t+c (or z = c−t) obeys the line rule.
   `meet_rule`: the signals z = t+(c−n) and z = (c+n)−t meet at tick n. The line is empty at tick n+1. From tick n+2 on they sit at z = t+(c−n)−2 and z = (c+n)−t+2. Each is 2 ticks late.
   `signals_field`: the same three as exact solutions on ℤ³.

**Proof idea**
* `embed`: 4·4·7·7·2 = 1568 local cases by `decide +kernel`; outside −1..5 everything is zero. On the middle column the side sum is 1, so ⌊(S+1)/3⌋ is the "or" of the two line neighbours.
* `clears`: no count of movers and no limit along diagonals is needed. Call the half line z ≤ x *free of right-movers* at tick t (`NoRight w t x`) if for all z ≤ x: w(t+1,z−1) = w(t,z), and not both w(t,z) and w(t,z−2) are 1.
  - Local steps, by `decide` on at most 6 bits: free up to x at t gives free up to x−1 at t+1, up to x at t+2, and up to **x+1 at t+3** (`step1`, `step2`, `step3`).
  - At tick 0 the half line z ≤ −L−1 is free. So its edge moves right by at least 1 cell per 3 ticks. The mirror image does the same for left-movers.
  - Where both hold, w(t,z) = w(t+1,z−1) = w(t,z−2), and not both are 1. So both are 0.

**Limits**
* The bound is not sharp. Complete enumeration (`chk.py`, L ≤ 4, N ∈ {0, L, 2L}, every start) gives 3L+N+2 as the last tick with a one in |z| ≤ N. For N = L this is 4L+2, which fits the earlier measurement. The sharp form is numerical, not proved.
* Only errors on the middle column in slices 0 and 1 are covered. Errors in rod cells and later noise are not; V4 §3.2 reports that about half of the single errors in and around the wall of its rod grow along the tube.
* The rod is infinite in z and prepared exactly. On an infinite line the error leaves; on a ring it would come back.
* A signal is cleared like an error. The line does not tell them apart.
* `meet_rule` treats two signals on the same sublattice (starting distance 2n, even). General scattering is not proved.
