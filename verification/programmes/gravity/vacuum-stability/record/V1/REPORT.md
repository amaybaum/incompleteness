# V1 – Error growth and containment for the rounded cubic rule

Rule: X_{t+1} = R(S_t) − X_{t−1} mod q, S = sum of six neighbours, R(m) = floor((m+1)/3). The rule is not changed anywhere below.
"Unwrapped" = the same rule on the integers, valid while no value leaves 0..q−1. d = displacement from the background. A "unit error" is one cell off by one level on one slice.
Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading].

## 1. Answer in five lines
1. **Yes, interaction is the obstacle.** In any unwrapped background where every single unit error stays on its own site, six unit errors on one slice grow without bound: at least N changed cells after 10N ticks [Lean]. So single stability never gives general stability there.
2. The six cells are six corners of a cube of side 2 (two opposite corners left out). They form a **gun**: a source that pulses for ever and shoots a small moving pattern both ways along the diagonal every 10 ticks.
3. The moving pattern (**glider**) has 1 to 4 cells per slice, levels −2..2 and speed (1,1,1)/5 per tick. Four unit errors already send one off [Lean]. So the flat vacuum carries exact finite signals if 2 ≤ c ≤ q−3.
4. The smallest destabiliser is a pair of equal unit errors two apart on an axis. Its unbounded growth is computed to 160 ticks, not proved. All other pairs are harmless for ever, for 1 ≤ c ≤ q−2.
5. There is no safe density. Random unit errors of density p melt flat space in about 30 + 1.7·p^(−2/3) ticks for p ≤ 0.01 [numerical]. A time of at least 0.36·p^(−2/3) is proved.

## 2. Results
| # | Statement | Tag | Weakest point |
|---|---|---|---|
| A | Every single unit error stays on its site for ever ⇔ all neighbour sums are divisible by 3 ("silent") | [Lean] `singles_iff_silent` | unwrapped rule; "stable" means "stays on its own site", not merely "stays bounded" |
| B | In every such background six unit errors change ≥ N cells at tick 10N | [Lean] `stable_singles_unstable_six` | same |
| C | The same for the true rule mod q on every silent background with values in 2..q−3 (so q ≥ 5), e.g. constant c | [Lean] `six_errors_mod_q` | says nothing for c = 0, 1, q−2, q−1 |
| D | Four unit errors (three on one slice, one on the next) emit a glider that travels for ever | [Lean] `four_errors_travel` | flat; other silent backgrounds by `transfer` |
| E | Any set of gliders spaced two cells apart on a diagonal is an exact history (free bit stream) | [Lean] `train_ok` | clean vacuum needed |
| F | A flat-space pattern only blinks ⇔ every neighbour sum on both start slices is −1, 0 or 1 | [Lean] `frozen_iff` | – |
| G | Two unit errors interact ⇔ same slice, same sign, L1 distance 2 (1 ≤ c ≤ q−2) | [proof] | – |
| H | A finite error is either exactly periodic or leaves every finite box | [proof] | does not say which |
| I | Five regimes of flat space (table 3.6), q = 2..12, all c | [finite] to 40 cells / 300 ticks | "grows" there means "to box side 40" |
| J | Half-melting time ≥ 0.36 p^(−2/3) | [proof] | – |
| K | Half-melting time ≈ 30 + 1.7 p^(−2/3), p = 0.01 .. 0.0005 | [numerical] | one to three runs per p; the form is a fit |
| L | One unit error in a glider's path: passes unchanged, reflects it exactly (on axis, right phase), or starts chaos | [finite] to 130 ticks | one error at a time |

## 3. Statements and proofs
### 3.1 Silent backgrounds are flat space for errors (A)
Let e be the difference of two histories, m its neighbour sum. If 3 | S then R(S+m) = R(S) + R(m). So e obeys e_{t+1} = R(m) − e_{t−1}: exactly the flat-space rule.
**Theorem A.** Unwrapped history X. All unit errors (both signs, every site, every slice ≥ 1) stay on their sites ⇔ 3 | S everywhere on slices ≥ 1.
*Proof.* (⇒) A neighbour v of the error must not move, so R(S(v)±1) = R(S(v)). This holds for both signs only if S(v) ≡ 0 mod 3. Every site v is a neighbour of some error. (⇐) By the remark we are in flat space. There a unit has |m| ≤ 1, R(m) = 0, and it blinks +1, 0, −1, 0. ∎
Silent backgrounds include all constants and every travelling shape f(x±y±z±t).

### 3.2 Glider and gun (B–E)
**Glider.** One slice −1 at (−1,0,0), (0,−1,0), (0,0,−1); next slice −2 at the origin. After 5 ticks the pattern is itself, sign reversed, shifted by (1,1,1). After 10 ticks: itself, shifted by (2,2,2).
**Gun.** Slice 0 empty. Slice 1: one unit, same sign, at the six sites (±1,±1,±1) other than ±(1,1,1). At tick 10m+s the field is a fixed ten-phase source plus gliders 1..m at 2i·(1,1,1) and their mirror images. On one slice 8m cells differ at tick 10m, and 6+6m at tick 10m+1.
*Proof (Lean).* Closed form for all t. Off the diagonal all is zero. A site needs only the gliders within two places of it. The check then reduces to finitely many cases, done by the kernel: 16 on/off patterns × 10 phases for the train; 3 glider numbers × 10 phases × 343 sites near the source. Shift and mirror symmetry give the rest. Uniqueness of the evolution links the closed form to the real one. ∎
**Consequence.** No unwrapped background has both (i) all single unit errors on-site stable and (ii) all finite errors confined.
**Mod q.** The gun uses levels c−2..c+2 only. So nothing wraps for 2 ≤ c ≤ q−3 [Lean `gun_abs`].
**In reverse.** Slice −t is minus slice t here. So in the full two-sided history gliders come *in* before tick 0 and go *out* after it. The six-unit slice is the moment of least damage.

### 3.3 Frozen patterns and pairs (F, G)
If |m| ≤ 1 on two successive slices, then d_{t+2} = −d_t and both sums only change sign, so this lasts for ever. If the pattern only blinks, R(m) = 0 on every slice. ∎ (F)
Two units add to |m| ≥ 2 at some site ⇔ they share a neighbour, on the same slice, with equal sign. Same-slice cells share a neighbour ⇔ their L1 distance is 0 or 2. All other pairs blink for ever. ∎ (G)
There are two interacting types. (1,1,0): fills a 2×2 square, period 6, never leaves it [finite, hence for ever]. (2,0,0): grows [finite to 160 ticks]. At q = 3, c = 1 the latter has period 12.
A single cell of amplitude 2 or 4 is bounded (period 10, 14). Amplitudes 3 and 5..12 grow [finite].

### 3.4 Periodic or unbounded (H)
**Theorem.** Flat background, unwrapped or mod q. If the changed cells stay in a finite box for ever, the history is periodic. Hence a non-periodic error leaves every finite box, both in the future and in the past.
*Proof.* Mod q the box has finitely many states and the step is a bijection. Unwrapped we need a bound on the values. Let M_k be the largest |d| at depth k below an outer face. A cell outside the face sees one cell of it, so |d| ≥ 2 there would push the damage out: M_0 ≤ 1. From R(m) = d_{t+1} + d_{t−1} we get |m| ≤ 6M_k+1 at depth k, so M_{k+1} ≤ 6M_k + 1 + 4M_k + M_{k−1} ≤ 11M_k + 1. The box is finite, so all values are bounded and only finitely many states occur. An orbit of a one-to-one map in a finite set returns to its start. The same argument runs backwards. ∎
The proof also gives a **containment criterion**: a box never grows ⇔ the cells on its faces stay in −1..1 for ever. At q = 2, and at q = 3 with c = 1, larger values do not exist. There every finite error stays in its box for ever (known; [Lean] in earlier work).

### 3.5 Density (J, K)
**No threshold.** Independent unit errors with any density p > 0 on Z³: for every L, almost surely infinitely many balls of radius L contain exactly the gun and nothing else (independent disjoint balls, positive probability). So for no p is there a common bound on the reach of a local error. [proof]
**Lower bound.** Errors +1 or −1, density p in total per cell and slice, signs fair. A site with |m| ≥ 2 on a start slice has two equal neighbours: probability ≤ 15·p²/2. Cell r at slice n still blinks undisturbed unless such a site lies within distance n−2 (induction as in 3.3; for each distance, parity picks one slice). That ball has at most (4/3)n³ cells. So the disturbed fraction is ≤ 10p²n³. It cannot reach ½ before n = 0.36·p^(−2/3). ∎
**Measured** (time until half of the cells differ from pure blinking): 35, 60–65, 120–125, 180–230, 290 ticks at p = 0.03, 0.01, 0.003, 0.001, 0.0005. From p = 0.01 down this fits seeds of density ~p² growing at constant speed. The upper side is not proved, because growth of the pair is not proved.
**Control.** Noise of density 0.023 with all |m| ≤ 1 (interacting groups removed) is unchanged after 400 ticks, as F says. So the pairs melt space; the density does not.
**Pair growth** (q=8, c=3, one slice): 42, 9410, 44006, 130792 cells at 20, 80, 120, 160 ticks (known numbers, confirmed). Local exponent about 4, still above the 3 of a full ball. The box grows about 0.3 cells per tick at each end along x.

### 3.6 Flat backgrounds, all classes [finite], q = 2..12 (c and q−1−c are equivalent by symmetry)
| background | one unit error | pair (2,0,0), equal sign | six units |
|---|---|---|---|
| q=2; q=3 with c=1 | blinks | bounded | bounded; everything is confined |
| c = 0 or q−1, q ≥ 3 | **grows** (wrap-around) | grows | grows |
| c = 1 or q−2, q ≥ 4 | blinks | **grows** | chaotic growth |
| 2 ≤ c ≤ q−3 | blinks | **grows** | gun, proved |

### 3.7 Small patterns [finite], levels unlimited, up to symmetry
3 units in a 5-box (7155 classes): frozen, bounded, or chaotic. 4 units in a 3-box (3035 classes): 22 send off a glider. 5 units in a 3-box (27340): 576 send off 1 to 4 gliders, none is a gun. So in the 3-box six is the least number for a gun. Larger boxes were not searched.
"Chaotic" = more than 200 cells or box side above 26–30, not resolved. Such a case could still settle later.

## 4. Controls and negative results
* Removing one of the six gun cells gives chaos (16114 cells at tick 101). At c = 1 the gun's levels wrap and it becomes chaotic.
* On a non-silent background (code vacuum) the six errors do not act as a gun.
* The gun is not robust: of 1446 single unit errors (same parity class) in the 9-cube around it, 576 turn it into chaos within 100 ticks.
* Tried and dropped: growth proofs from the outermost layer. The front never moves at speed one for long (known), so the outer layer obeys no closed rule.
* No glider or gun was found at c = 1, 0 (random and symmetric soups, all 4-unit patterns). Growth there is computed only.
* Two independent programs: `sim.h` (C++), `gun.py` (dictionary); the raw rule mod q in a 3-D box confirms gun and glider at q = 5, 6, 8, 1000.

## 5. Resources and assumptions
* Six prepared units on one slice, and clean space around. No input is needed later. The outgoing gliders carry the difference away.
* The gun is prepared. Afterwards the dynamics keeps it going in clean space, but it is not self-repairing.
* Not covered: backgrounds where single errors wander but stay bounded; backgrounds that use wrap-around; a proof that the pair or a chaotic blob grows for ever.

## 6. Meaning
**For the search for a transmitting background.** Flat space with 2 ≤ c ≤ q−3 already transmits: a finite signal, no wire, eight directions, any bit pattern (E). It is fragile. In noise of density p a glider lasts about 0.15/p ticks [numerical estimate from L: 335 bad hits]. A single blinking cell on its axis can reflect it exactly and is itself unchanged. Two such cells hold a glider for ever: period 156 at distance 16 [finite]. "Flat space is deaf" is true only for one unit error.
**For repair and renewal.** A finite device cannot rely on "single errors are harmless". Two harmless errors two cells apart are harmful. A repair process must remove blinking errors before a second one lands next to them. The gun is a clock and source that needs no supply in clean space.
**For OI** [reading]. The owner's hypothesis is right in a strong form: where single errors are stable on their site, groups of errors are not. A signal *is* an error that travels, so a background that carries free finite signals cannot confine every finite error. In flat space both facts have one cause: |m| ≥ 2.

## 7. Best next step
1. Remove the gap in A: is there a periodic background where single errors stay bounded but not on site, and do groups still grow?
2. Look for a glider or gun at c = 1, and prove growth of the pair (2,0,0). H reduces the latter to "never periodic".
3. Use gliders and one-cell mirrors as parts: collisions of two gliders, gates, and an error-removing sweep.

## Files
`Gun.lean` (Lean 4.37.1 core, ~65 s; axioms propext, Classical.choice, Quot.sound), `check.py` (~30 s; `--lean` adds Lean), `gun.py`, `melt.py`, `sim.h`, `fate.h`, `flat.cpp`, `small2.cpp`, `collide.cpp`, `core.py`, `evolve.cpp`. Exploration: `enum1`, `soup`, `thin`, `small`, `pair`, `show` (.cpp), `refl.py`, `cavity.py`, `gunerr.py`, `k4.txt`, `k5.txt`.
