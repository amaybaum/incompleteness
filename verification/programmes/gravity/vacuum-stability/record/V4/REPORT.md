# V4. Opponent's report on V1 (error growth), V2 (backgrounds), V3 (repair)

Rule: X_new = (R(S) − X_old) mod q, R(m) = floor((m+1)/3), S = sum of six neighbours. Nothing is changed anywhere below.
Own code: `check.py` (25 s, "all as expected"). Only the start data of V3's device were taken over.
Tags: [proof] on paper, [finite] exact finite computation, [numerical], [memory] literature from memory, not checked, [reading].

## 1. Answer in six lines
1. No main theorem of V1, V2 or V3 is false. Several sentences built on them are too wide.
2. V1's headline "single stability never gives general stability" is a statement about q ≥ 5. **At q = 2 the opposite is a theorem:** if single errors stay on their sites, every finite error stays in its box.
3. **New background (my counterexample search), q = 2:** a quiet rod 5×5 cells thick, repeated through space. It carries finite signals both ways at one cell per tick. Signals act on each other. *Every* finite error on the signal line leaves it. *Every* finite error anywhere stays in a finite block of tubes and grows at most linearly.
4. It is not a full counterexample. About half of the single errors in the rod's wall keep growing along the tube. A background with signals in which *all* single errors stay bounded was not found and not excluded.
5. V2's phrase "repair needs growth" should read "repair needs more than k changed cells that travel". On my line one error becomes two moving cells for ever. That is all.
6. The good properties live at different q. Containment is known at q = 2, 3. The mean wave law needs large q. At q ≥ 4 no cell can be a seal in V2's sense, in any background [proof].

## 2. Verdicts
| Claim | Verdict |
|---|---|
| V1 A `singles_iff_silent` | Right. Unwrapped rule, both signs, all sites, all slices. For the true rule (q ≥ 3) the condition is: 3 divides every S **and** all values lie in 1..q−2 |
| V1 B `stable_singles_unstable_six` | Right for the unwrapped rule. False as a slogan: it reverses at q = 2 (3.1) and fails at q = 3, level 1 |
| V1 C `six_errors_mod_q` | Right for values 2..q−3. **Gap:** on-site stability also allows values 1 and q−2. There growth is only computed |
| V1 D, E glider, bit stream | Right, and the most useful result of V1 |
| V1 "gun, sends out for ever" | Right, but not a source out of nothing (3.4). Its damage grows only linearly |
| V1 pair (2,0,0) | Right as [finite]. I extended it to 240 ticks. No proof found |
| V1 "no density is safe" | Right for 2 ≤ c ≤ q−3 in the narrow sense "no common bound on the reach". Melting itself is [numerical]. Not shown at q = 2 |
| V1 0.36·p^(−2/3) | Re-derived, right, for 1 ≤ c ≤ q−2. Standard nucleation count |
| V1 "free finite signals ⇒ not every finite error confined" | Trivial by definition. Strong version in 3.1 |
| V2 firewall, k faults | Right. In content: sealed independent copies plus a vote by the reader (3.5) |
| V2 G `contained_returns` | Right. Needs a time-periodic reference |
| V2 H `repair_needs_growth` | Right and nearly a restatement. No instance of its hypothesis is known in this rule. The word "growth" is wrong |
| V2 I noise bound | Right. Known in kind [memory: Aharonov, Ben-Or, Impagliazzo, Nisan 1996] |
| V2 J exp(0.055/√p) | Re-derived, right. It is a bootstrap-percolation estimate |
| V3 `self_repair` | Right, replayed in the raw rule at q = 5 and 8. In content: a prepared scattering event with a catalyst (3.6) |
| V3 B1, B2, B5 budgets | Right. B5: L ≤ 3/(δp) re-derived. Not shown to be reached |
| V3 B3 `noise_wins` | Right for noise that pushes towards the uniform law. Same theorem as V2 I |

## 3. Derivations
### 3.1 q = 2: on-site singles give full confinement [proof]
At q = 2 a changed neighbour alters S by ±1. The new value stays the same for both signs iff S is 0, 3 or 6.
So: all single errors stay on their sites ⇔ S ∈ {0,3,6} everywhere ("silent").
**Theorem.** In a silent background at q = 2 every finite error stays for ever in the smallest box that contains it.
*Proof.* A cell outside a box touches at most one cell of it. Its S changes by at most 1, so its new value does not change. Induction. ∎
**Consequence.** At q = 2 a background with finite signals must have single errors that leave their site. At q ≥ 5 (values 2..q−3) on-site stability *produces* finite signals (V1's glider). So on-site stability has opposite consequences at small and at larger q.

### 3.2 The quiet rod at q = 2 (new)
Find by SAT a pattern on a 5×5 cross-section, period 4 along z and in t, empty outside (`rod55.txt`, `rodsat.py`). Its middle column is empty.
At each cell and tick exactly one of the four side neighbours of the middle column is 1. None of them reacts to the middle column.
**Theorem 1** [finite, complete: 3136 local cases]. For any content w of the middle column (on the matching sublattice), rod + w is an exact solution on Z³ iff
w(t+1,z) = w(t−1,z) xor (w(t,z−1) or w(t,z+1)). This line rule is the integrable "Rule 54" [memory: Bobenko et al. 1993].
**Theorem 2.** Any finite set of errors on the middle column splits, after a finite time, into cells moving out at speed 1. Every fixed window of the rod is then exactly restored for ever. The number of changed cells stays bounded.
*Proof.* (a) Let D_u(t) = w(t,u+t). The rule gives D_u(t+1) = D_{u+2}(t−1) xor (D_u(t) or D_{u+2}(t)). Far right D = 0. If D_{u+2} is constantly 0, D_u is constant. If it is constantly 1, D_u is 0. So by induction D_{F−2k} is constant from tick t₀+2k on. Hence right of a fixed place there are only right-movers. By symmetry, left of a fixed place there are only left-movers.
(b) Read two successive slices as one zigzag row. Count each pair of adjacent ones once and each isolated one twice. This number is conserved (a local identity, checked on all 262,143 rows of length ≤ 18). Each outgoing mover carries 1, so only finitely many leave.
(c) After the last has left, two neighbouring places are 0 for ever. The rule then forces the next inner place to be 0, and so on inwards. A slice holds at most as many ones as the conserved number. ∎
**Theorem 3.** Repeat the rod in x and y with period 8 (three empty layers between rods). Any finite error, anywhere, stays for ever in a finite block of tubes fixed at the start (one tube if it starts within one rod and its next layer). After t ticks at most C·(ℓ+t) cells differ.
*Proof.* Take two empty layers next to each other, with all damage on one side. A cell in the nearer layer sees at most one 1, so it stays 0. This holds on all four sides. Along z the speed is at most 1. ∎
Checks, raw 3-D rule: one error on the line gives exactly 2 changed cells for 200 ticks. A bit stream passes unchanged. Two signals that meet are each set back by 2 cells. Random 6³ blobs give about 1,050 / 2,100 / 4,200 changed cells at 60 / 120 / 240 ticks, all in one tube.
**What it does not do.**
* Single errors in and around the wall: 392 cases, 192 bounded, 200 growing along the tube (200 ticks). In 121 solver hits with 5×5 and 6×6 sections (many alike) the bounded share was never above one half.
* The reason is simple. If a side cell that should be 0 is changed and stays changed, the line sees two ones there and emits signals without end.
* A signal that crosses the place of an error is delayed. So the line heals; the message is not corrected.
* The rod is infinite and prepared. Signals go along z only. Under lasting noise it dies like everything else.
* Compared with the known q = 2 wire: that one needs a running train as background and is garbled by an error inside it. This one is silent and clears itself.

### 3.3 Walls at q ≥ 4 [proof]
Let five neighbours be fixed and let the sixth run through 0..q−1. R is constant only on runs of three numbers. So for q ≥ 4 the new value changes for some choice.
Hence in *every* background, also structured or moving, an outside controller can change the outermost layer of any wall. V2's seal ("the whole slab is unchanged") exists only for q ≤ 3. This extends V2's D from flat walls to all.
Open: a wall whose outer layers are damaged but whose inside is not.

### 3.4 The gun, the pair, level 1
* The gun's start slices are (0, E). R is odd, so slice −t is minus slice t. Before tick 0 the gliders come *in*, after it they go *out*. The six cells are the turning point of an incoming beam. Nothing comes from nothing: the information is the incoming train.
* "Changed cells" is an honest measure of damage relative to a clean reference. It is not a measure of matter or information. The gun gives 8m cells at tick 10m, the pair roughly t^3.6.
* Pair (2,0,0), q = 8, c = 3: 42, 9410, 130792, 567558 cells at 20, 80, 160, 240 ticks, reach 3, 20, 44, 69 [finite].
* Obstruction to a proof: by V1's H one must show "never periodic". No conserved quantity or closed boundary rule is known.
* Six units at c = 1: q = 5: 1642, 16190, 55436 cells at 40, 80, 120 ticks; q = 8: 3312, 31270, 115156. By symmetry the same at q−2. No gun, much faster growth, no proof.
* Lower bound: P(|m| ≥ 2 at a site) ≤ 15·p²/2. Relevant sites ≤ (4/3)n³. 10p²n³ = ½ gives n = 0.368·p^(−2/3). ✓

### 3.5 V2 in detail
* **The firewall works both ways.** The neighbour outside sees an empty wall layer. So no signal leaves the slab and none enters. What a slab shows depends only on what was prepared in that slab.
* So one incoming signal cannot be shared out to 2k+1 slabs, and the lattice cannot take the vote. Inputs are 2k+1 separate preparations. The decoder is outside. "Transmitting" means: along the slab. My rods share this limit: along the tube, never between tubes.
* **k faults.** A fault may hit wall layers, empty space or, one tick later, the older slice; each layer belongs to one slab, so it spoils at most one copy. Faults in the two *prepared* slices are not in the Lean list F. They must be added by hand to the count; this is easy. The number k is a total, not a rate.
* **G by my own route.** F is one-to-one, so a difference never vanishes. That needs no period. With finitely many states and a periodic reference the pair of states recurs. For a non-periodic reference only "never vanishes" is left; a given reader may stop seeing it.
* **Is H empty?** By G its hypothesis fails for every sealed design whose reader can be fooled once. In silent backgrounds an error on a read cell stays there. So I know no instance for all k-cell faults. A restricted instance exists: faults on my line (one error, then 2 changed cells for ever).
* G and H do not conflict with V3: V3's vacuum is open, the changed cells leave as a glider and are never fewer than two on two slices.
* **q = 2 has no wave law** [proof]. The SM theorem forbids wrapping and needs q ≥ 2·3^N − 1 for N ticks. In the uniform state at q = 2 the mean response to a neighbour is 0 (needed: 1/3) and to the old value −9/16 (needed: −1).
* **J.** N·0.17^(m/2) = 1 with m = 1/(16√p) gives 0.055/√p ✓. It covers empty space, not rods with faults on them. p is the *total* density, so under a rate ε it is about εt.
* **Noise on the new slice only.** V2's factor (1−ε) per two ticks is right and much sharper than V3's (about ε² per tick). Use V2's.

### 3.6 V3 in detail
* Replay: period 96 ✓. The wrong cell (0,1,2) is removed at 13 of 24 times ✓. Then only a glider is left outside.
* The "13 of 9,936" are one cell with one sign. It is the cell for which the device was built, from a search with one hit geometry in 953,154. So not chance, but selection by the designer.
* In a random sample of 60 single errors 17 already start chaos within one period. V3's own share, 84 % fatal, is counted over a longer time.
* Meets: unaided, exact, a compact part returns to its own cycle, waste leaves, repeated rounds (3 tested). Fails: unknown place, both signs, most times, faults in the repairing parts, later noise.
* It is a scattering event with a catalyst that waits. Fair name: "self-clearing of one error class".
* **Noise theorems.** They assume independent, fresh noise whose resting state is uniform. Noise that resets cells to the vacuum value is not covered; that is cooling, and it can help. They hold on Z³ through the backward cone (paper step, right).
* **Closed world.** The rule makes no noise. A disturbance from inside is correlated with the rest, and the total stays exactly recoverable. V2 I and V3 B3 say **nothing** about it. The counting bounds B1, B2 and the surface bound inside B5 still hold there. Random errors in the initial state only are also not covered.
* Bennett and Landauer [memory]: erasure needs an export of entropy. B2 is the exact version for this rule. It is not a new principle.

## 4. Contradictions
* V1 "no density is safe" against V2 J: no conflict once q is stated. At density 0.002 per slice, 200 ticks, 64³: q = 2 keeps 0.2 % changed cells, q = 8 reaches 87 % [numerical].
* V2 "growth at q ≥ 4 … is necessary for repair" against 3.2: too strong. Travel is necessary, multiplication is not.
* SM §4.2 "growth of small errors": numbers agree. Its last sentence ("… together is open") is now too modest for q = 2 and still true for q ≥ 4.
* SM §4.2, scope of "exact signals", says the signals extend over a plane or need a prepared column. Correct for those two. It should now mention the finite glider for q ≥ 5.
* SM observation cycle: no conflict. "Reset" there is a return for prepared data, not repair.

## 5. (a) Safe statements
1. q ≥ 5, values 2..q−3, 3 | S: one error stays; four errors send off a glider; six give a linear gun.
2. q = 2, S ∈ {0,3,6}: every finite error stays in its box.
3. q = 2: a periodic background exists with finite two-way signals that act on each other, a signal line that clears itself of every finite error on it, and all finite damage confined to finitely many tubes.
4. q ≥ 4: no layer of any background is immune to an arbitrary neighbour.
5. Contained damage never vanishes. Repair is export.
6. Independent uniform noise on all cells ends every design after a time of order log(size)/ε.

## 6. (b) Replacement wording
* V1 line 1: "In the unwrapped rule, and for q ≥ 5 with values 2..q−3, a background in which every unit error stays on its site lets six unit errors grow without bound. At q = 2 the opposite holds."
* V1 §6: drop "strong form". Write: "For q ≥ 5 stability against single errors does not give stability against groups. The glider is both the signal and the damage."
* V1 "source": "a pattern that receives gliders before, and sends out gliders after, its smallest slice."
* V1 "no safe density": "For 2 ≤ c ≤ q−3 no density p > 0 gives a common bound on the reach of errors. Melting is seen in simulation."
* V2 title of H: "Repair needs outgoing change: more than k changed cells at all late times."
* V2 line 3: "2k+1 separately prepared copies survive k faults. The reader compares them. The copies cannot exchange signals."
* V3 line 1: "One prepared device removes one chosen one-cell error, at 13 of 24 tested times, and sends it off as a glider."
* V2, V3 noise: add "for independent noise with uniform resting state, added from outside; not for disturbances the closed rule makes itself."
* SM last sentence: "At q = 2 one periodic background carries finite signals that shift each other, clears its signal line of every finite error on that line, and confines all finite damage to finitely many tubes. Errors in the walls are not repaired. For q ≥ 4 the question is open."

## 7. (c) The shared hidden assumption
All three measure stability against a **clean, prepared, periodic reference** and count finitely many errors, or errors from an outside dice. None treats a world whose own motion is the disturbance. A second one: q is treated as a detail, but it decides the sign of the answer. "The rule" at q = 2 and at q = 8 are different worlds.

## 8. (d) Best next step
Prove or refute at q = 2: *"a periodic background with finite signals always has a single error whose damage grows without bound."* My rods support it (half the wall errors emit). A counterexample needs wall cells whose errors either never touch the line's side sum or leave themselves. Search: 2×2 or two-column lines, with the condition put into the SAT problem directly.
In parallel for q ≥ 4: look for a wall with sacrificial layers (3.3). If none exists, containment and the wave law can never meet in one world.

## Weak points of this report
Theorem 1 is a complete finite check, not Lean. The conserved number in Theorem 2 was checked by machine, not by hand. The 200 growing wall errors were followed for 200 ticks only. The rod was found by search; no reason is known why it exists.
Files: check.py, check.log, rod55.txt, rodsat.py, gen.py (search), wiresat.py, singles.cpp, tube.h, r54.cpp, ev.cpp, rank.txt.
