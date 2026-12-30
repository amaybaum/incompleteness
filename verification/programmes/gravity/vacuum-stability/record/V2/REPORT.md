# V2. Stable transmitting backgrounds

Results A–H are for **q = 2** (and q = 3 with background level 1 where stated). They do not cover q ≥ 4.
Rule: X(t+1,r) = (R(S) − X(t−1,r)) mod q, S = sum of six neighbours, R(m) = floor((m+1)/3).
Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading].

## 1. Answer in five lines
1. **Yes at q = 2, for a limited number of faults.** Empty space with straight finite rods of ones carries signals, lets them act on each other, and contains all damage.
2. A rod of L cells computes NAND of two one-cell inputs placed at its two ends, for every odd L ≥ 11 [Lean]. Rods can also be bent, joined, and made to store a bit [finite].
3. 2k+1 parallel rods, five layers apart, survive any k faults anywhere, at any ticks: at least k+1 copies stay exactly right [Lean]. The majority is taken by the reader, not by the lattice.
4. **What is contained is never repaired** [Lean]. A repairing memory needs errors that *grow* outside it: more than k changed cells at all late times [Lean, proof].
5. **Lasting noise beats every design**, for every q and every background: nothing readable is left after about 30–50 ticks divided by the noise rate [Lean core, proof].

## 2. Results
| | Statement | Status | Weakest point |
|---|---|---|---|
| A | Rod: exact solution for all lengths; signals at 1/3 cell per tick; NAND at tick 3L−18 in cells 4..L−5 | [Lean] `rod_step`, `dev_obeys`, `prep`, `transport`, `nand` | prepared; one use; the reader must know the tick |
| B | Firewall: two empty layers on each side seal a slab against *anything* outside, even a controlled outside | [Lean] `firewall` | infinite flat slab; q = 2 |
| C | 2k+1 rods, at most k faults (each may rewrite a whole layer at one tick): k+1 exact copies | [Lean] `copy_ok`, `majority` | reader takes the majority |
| D | Flat walls of this kind exist exactly for (q,b) = (2,0), (2,1), (3,1) | [Lean] `flat_wall_iff` | flat walls only; says nothing on structured walls |
| E | Bend, fan-out, AND, "A and not B", stored bit, two joined gates | [finite] | sizes and timings listed in 3.4; no theorem for all networks |
| F | One fault in a rod is either a permanent cut or an extra signal | cut [Lean] `cut`; the list [finite] | — |
| G | Contained damage returns for ever, in any reversible rule | [Lean] `contained_returns`, `no_repair_inside` | reference must be periodic in time |
| H | Repair of all k-cell faults within τ ticks forces more than k changed cells at all times beyond τ | [Lean] `repair_needs_growth` | forward version needs a time-symmetric memory |
| I | Lasting independent noise: two messages differ by at most 4√((1−ε)^t N ln q) | [Lean] `contract`, `lost` | noise is an added assumption, foreign to a closed lattice |
| J | Empty space at q = 2 with fault density p keeps all damage in small boxes, up to about exp(0.055/√p) cells | [proof] | crude constant |
| K | q = 3, level 1: the rod computes AND, for odd L = 9..59 (`check.py`: 9..45, in 3-D) | [finite] | no closed form |

## 3. Statements and proofs

### 3.1 The rod (A)
Cells (c,0,z), 0 ≤ z < L, L odd, all else 0. Slice 0: the rod is all ones. Slice −1: all zeros, except a one at z = 1 if A, and a one at z = L−2 if B.
So each input is **one cell**. Outside cells touch the rod at most once, see a sum of 0 or 1, and stay 0.
Inside, the rod obeys s(t+1,z) = s(t,z−1)·s(t,z+1) + s(t−1,z) mod 2.
* Idle rod: colours 1,1,0 repeat with period three. Its ends disturb only two cells.
* A signal is a front at cell floor((t+4)/3). Behind it the colours are shifted by one tick, in one of the two sublattices.
* Two signals pass through each other and jump two cells ahead. Behind both, the colours are shifted by two.
* So at ticks t ≡ 0 mod 3 the middle shows 1, 1, 1, 0 for zero, one, one, two signals. This is NAND.

The closed form is in `Rod.lean`, valid for 0 ≤ t ≤ 3L−17, all odd L ≥ 7. The gate statement has content from L = 11 on (below that no cell has the right parity).
*Reading.* As a line the rod is a known kind of soluble automaton (Rule 201 with 0 and 1 exchanged; from memory, not checked against a source).

### 3.2 Firewall (B, C, D)
**Theorem.** Let X obey the rule in the slab a ≤ x ≤ b and be 0 in the layers a, a+1, b−1, b. Let Y start equal to X in the slab and obey the rule there. Outside, Y may be any history of zeros and ones. Then Y = X in the slab for ever.
*Proof.* A cell in layer a sees only zeros inside, and one outside cell. Its sum is 0 or 1 in both runs, and R(0) = R(1) = 0. The same holds for layer b. All other cells see only cells of the slab. Induction on t. ∎
* X is arbitrary in between. So this covers *any* device of finite thickness, including the junctions of 3.4.
* It is not limited to small errors. The outside may be an opponent who sets every cell at every tick.
* The spacing is sharp [finite]. With rods four apart (three empty layers) 13,288 of 58,800 single-fault runs touch a second rod. With five apart, none.
* At level b the wall needs R(5b+v) = 2b for every v in 0..q−1. That forces b ≤ 1 and q−1−b ≤ 1. ∎
* Known results do not conflict with this: "no finite region is safe" concerns finite regions. The slab is infinite in two directions.

### 3.3 What tolerance can mean (F, G, H, I)
**Trivial version.** If a one-cell change is a signal, a one-cell fault can imitate it. Hence no medium protects a single copy against all single faults. This says nothing about the rule.
**The requirement used here.** A device is *k-tolerant* if, for every set of at most k faults (any cells, any ticks), a fixed decoder still reads the right result. By C this is possible for every k.

**G. No repair inside a container.** F injective, the undamaged state x returns after p ticks, the damaged run takes finitely many states at multiples of p. Then after some later time, beyond any chosen T, *both* states are back exactly.
*Proof.* Two of the finitely many states agree. Cancel with injectivity: the damaged run is periodic. Take a common multiple. ∎
So with sealed walls a fault that was ever visible is visible again, without end. Redundancy works only until faults have used it up.

**H. Repair needs growth.** Suppose every fault of at most k cells, whenever it strikes, is corrected at the reader within τ ticks. Take a run that reads wrongly at tick s₀. Then at every tick s ≤ s₀−τ it differs from the reference in more than k cells.
*Proof.* Otherwise that small difference at tick s would itself be a fault of at most k cells, corrected before s₀. ∎
The rule is its own reverse. If the reference is also its own mirror image in time (for example a resting memory), the same holds for all s ≥ s₀+τ.
So a self-repairing memory must turn *every* visible one-cell fault into at least two changed cells, for ever, and send them away. The growth of errors at q ≥ 4 is therefore not only a defect. Something like it is *necessary* for repair. Sealed media at q = 2 cannot repair; they can only count votes.

**I. Lasting noise.** N stored values (both slices of a torus). Each tick is a bijection. Then each value is replaced, independently with probability ε, by a uniform one.
**Theorem.** The relative entropy to the uniform law shrinks by the factor 1−ε per tick. So any two preparations, read by anything at tick t, differ by at most 4√((1−ε)^t N ln q) in summed absolute probability.
*Proof.* A bijection does not change the entropy. For noise: convexity of x ln x, one value at a time, plus strong subadditivity (forgetting a value costs less once others are forgotten). Then ‖f−u‖₁ ≤ 2√D. ∎ Lean: `ssa`, `contract`, `run_order`, `tv_le`, `lost`. (The principle is known for reversible computers; the proof here is self-contained.)
* On the infinite lattice a reader of side ℓ depends only on N = 2(2t+ℓ)³ values. So the bound wins: for q = 2, ℓ = 10 the difference is below 0.1 after 34/ε, 42/ε, 49/ε ticks at ε = 10⁻², 10⁻³, 10⁻⁴.
* Lean assumes a strictly positive initial law. A definite initial state becomes positive after its first noisy tick, which costs one tick.
* If only the newly formed slice is noisy, the factor is 1−ε per **two** ticks. *Proof.* Write D(a)+D(b|a) for the slices. Noise on b, then the step, then noise on the new slice give at most (1−ε)[εD(b)+D(a)+(1−ε)D(b|a)], and D(b) ≤ D(b|a). ∎
* This holds for every background, every q, every device, however redundant.
* It does *not* apply to faults that all sit in the initial state. The closed lattice has only such faults. There the question of repair stays open for q ≥ 4.

**F. One fault in one rod** [finite; medium far from the ends]. At a tick ≡ 0 mod 3 it makes a pattern of five cells that never moves. It is a wall: three cells stay 0 at their ticks for ever, whatever arrives [Lean `cut`]. At other ticks it sends out two extra signals. So a rod is not k-tolerant by itself, and a stored bit can hold back a signal.

### 3.4 Junctions (E)
Method: idle rods meet in a small patch. Every filling of the patch, every relative colour of the rods and both sublattices are tried (`bend.cpp`, `junction.cpp`). A hit is kept only if the idle rods stay idle. Every quoted gate was rebuilt by a second program (`net.py`) with other lengths and in full space.
| Part | Patch | Checked range |
|---|---|---|
| Bend | 2×1×2, filling 1000 | arm lengths 12..27 |
| Fan-out, one to two | 3×1×3, 001111100 | arm lengths 12..29, works for length ≡ 0,1 mod 4, fails for 2,3 |
| AND | 5×1×4, 11100000000100100000 | arms 10..30, either input up to 10 cells later |
| A and not B | 4×1×4, 1110000000100000 | arms 12..30, B from 10 cells earlier to 6 cells later |
| Stored bit | the same patch | B arrives 48 cells of rod earlier and still blocks A |
| (A and B) and not C | AND joined to "A and not B" by a rod | joining rod 20 or 22 cells, three timings, all 8 inputs |

* With a constant signal on A, "A and not B" is NOT. So AND, NOT, fan-out and bend are all present. I did **not** prove that arbitrary networks can be assembled. Lengths and colours must match, and the joined pair fails when the rod is one cell longer.
* Idle gates change only cells within one layer of the patch. After use a strip about four cells wide spreads along the rods. Gates are single-use as built.
* The gates are flat (one layer thick). By B they can be stacked five layers apart with full firewalls.

**Range searched.** Flat 4×1×4: exhaustive, 128 placements of two inputs and one output; 52 patches show a third arm that depends on both inputs at the first length; 10 of them keep that table at all six tested length pairs. Flat 5×1×4: exhaustive, 22 placements; 37 patches, 2 robust.
3×2×3, three layouts: exhaustive, **no** such patch.
3×3×3 with the extra demand that nothing leaves a margin of two cells: random sample, 1.7·10⁹ and 1.0·10⁹ trials in two layouts, none. So the known gates all leave some debris.

### 3.5 Many faults in empty space (J)
Start with one box per faulty cell. Merge two boxes if an outside cell touches both, until nothing changes. The final boxes together touch every outside cell at most once. So all damage stays inside for ever, and faults at later ticks may be included from the start (earlier Lean result `compartments`).
**Theorem.** Let each of N cells of a torus be hit with probability p ≤ 1/256, independently. Put m = floor(1/(16√p)). The chance that some final box has a side ≥ m is at most N·(0.17)^(m/2).
*Proof.* A merge gives a longest side at most s₁+s₂+1. So a box with longest side s holds at least (s+1)/2 faults. The first box to reach side m has side at most 2m−1. So some cube of side 2m−1 holds k ≥ m/2 faults. Its chance is at most (e(2m−1)³p/k)^k ≤ (16e m²p)^k ≤ 0.17^k. There are N cubes. ∎

## 4. Fault tests, controls, negative results
* **All single faults** (cell within two layers of the rod or within three cells of its ends, all ticks −1..26, all four inputs), three rods of 15 cells: 58,800 runs. 4,962 (8 %) spoil the hit rod. None touches another rod, also up to tick 300.
* Harmful share: in the rod 25 %, one layer beside 19 %, diagonal or two layers beside 23 % at distance 2, none at distance 3 or 4.
* **All pairs** of preparation faults near one rod of 11 cells: 1,443,300 runs, 157,840 (11 %) spoil it. 9,722 pairs are harmless one by one and harmful together. 11,050 cancel.
* Does the damage end? No. It stays for ever in the hit slab (G).
* Firewall under random driving at every tick: 0 changes at (2,0), (2,1), (3,1). Controls (3,0), (4,1), (8,3) leak at once.
* Fault density 0.0005 and 0.002 in a 48-cube: all damage stays in the predicted boxes for 200 ticks.
* **An error of mine, corrected.** A fast version of the junction search froze the cells around the patch. It reported AND, OR and XOR gates with 3×3×3 patches. The second program refuted every one of them: they leak. They are not used.
* **OR and XOR** were seen, but only for single timings. No robust one was found.
* At q = 8 the same line leaves the range of one level (up to four levels), so it is not sealed. I have no positive result for q ≥ 4.

## 5. Resources and assumptions
* Prepared: the empty space, the rods, both slices, the patch fillings, the common tick. Nothing here is produced by the dynamics.
* The rod is finite: L cells, about 3L ticks, one use. Each copy costs five layers.
* The reader is outside: it knows the tick, the sublattice, and takes the majority.
* Discarded information goes nowhere. It stays in the slab or in the rods. That is why there is no repair.
* I uses fresh randomness from outside. The closed rule has none.

## 6. Meaning
* **For error growth (V1).** Containment at q = 2, 3 rests on one fact: a single neighbour cannot move R out of 2b. At q ≥ 4 it can. H gives the growth a positive role.
* **For repair (V3).** Look for repair only where damage can leave: open rods or an unbounded medium, never a sealed box. The outgoing damage must stay above k cells at all late times. Under lasting noise no autonomous design lives longer than about 50/ε ticks, unless the noise spares some supply.
* **For OI** [reading]. A background with signals, logic and containment exists in this rule, but at q = 2 and by preparation. It is quiet, so it is not the noisy medium that carries isotropic waves. An observer built this way is protected by copies and distance, not by healing.

## 7. Best next step
1. An exact statement for one junction (closed form, all lengths), then an assembly theorem for networks.
2. An open repair cell at q = 2: three rods in, corrected rods out, debris sent down spare rods. G allows this only while the spare rods are longer than the time considered.
3. For q ≥ 4: does any structured infinite slab wall exist? D excludes only flat ones.

## Files
`Rod.lean` (core Lean, 20 s), `Logic.lean`, `Noise.lean` (Mathlib, 5 s and 10 s); axioms propext, Classical.choice, Quot.sound.
`check.py` (37 s; `--lean` also compiles the Lean files, about 70 s in all). `faults.cpp`, `bend.cpp`, `junction.cpp` (searches), `net.py`, `gates.py` (independent rebuild), `core.py`, `evolve.cpp` (copied simulator).
`explore/`: raw hit lists and scans; the counts of 3.4 not repeated in `check.py` come from there.
