# Investigator A2: what an autonomous observer cannot get from the rounded rule

## 1. Answer

1. **Prepared surroundings cannot be supplied by the rule.** No finite region keeps anything exactly in all surroundings. A yes/no question about a region of width W, answered exactly from a region of width W', survives at most (W+W')/2 ticks. This holds for the rounded rule itself, and is kernel-checked for q ≥ 4. No finite wall or trap exists for any q ≥ 2 (kernel-checked).
2. **A blank carrier per kept copy cannot be supplied either.** If the signal goes on unchanged, n kept bits need n ready bits from device plus arrivals. Without ready arrivals a device copies at most log2(number of its states) bits in its whole life. Copies that are erased again cost nothing.
3. **So the balancing pulses of `search/renewal.md` are not this law.** They leave without any data. They act as catalysts.
4. **Launch time cannot be guessed, but it is cheap.** The 75 % is right for a device that reads raw values. It is too generous for one device that reads clicks: 62.5 %. The missing resource for raw values is one bit, the launch parity.
5. **The restriction to one colour is a fact of the lattice.** No event ever joins the two colours. Sending the block twice, an odd number of ticks apart, removes the problem without a marker.

## 2. Results

Rule: the rounded rule of SM §4.2 throughout, on Z³. "All surroundings" means all initial values outside the region.

| # | Result | Status |
|---|---|---|
| A | Exact record of a finite region lasts at most (W+W')/2 ticks, q ≥ 4. Sharp for odd widths. | [Lean] bound, [proof] sharpness |
| B | No finite family of contents is preserved in all surroundings, q ≥ 2 | [Lean] |
| C | If the neighbours outside a region are fresh uniform values each tick, the region forgets everything exponentially | [proof] from B |
| D | Any 2×2×2 cube is driven from any content to any other in two ticks by suitable surroundings | [proof], [finite] |
| E | In uniform surroundings the rounded rule still has statistical memory: x₂(0) and x₀(0) are dependent for every q. The independence theorem of SM §4.1.2 does not extend to it. | [proof], [finite] |
| F | q = 8: a constant cube of half-width R melts to its centre after about 2.4 R ticks | [numerical] |
| G | Supply bound: ready arrivals × copied values ≤ device × carrier states | [Lean] |
| H | Balancing pulses leave without data | [finite] two rounds; earlier proof for all |
| I | Unknown launch time: exact optimum = comparison of shift classes | [proof] |
| J | One device, unmarked block: 75 % raw, 62.5 % clicks | [Lean] sum over classes, [proof] reduction |
| K | One marker: 100 % raw, only 87.5 % clicks. Block sent twice, 97 ticks apart: 100 % clicks | [Lean] 100 % values, [finite] 87.5 % |
| L | For an endless stream: a bounded waiting time exists iff the closed sets of histories are disjoint | [proof] |

## 3. Statements and proofs

### 3.1 No exact record (A) — `Fading.lean`, `no_record`, `rounded_no_record`

**Theorem A.** Let q ≥ 4. Let B, B' be finite sets of sites. Along two axes let any two sites of B differ by at most W−1, and any two of B' by at most W'−1. Let g₀ be a function of the pair of slices on B at one time, and g₁ a function of the pair on B' after T more ticks. If g₁ = g₀ for every initial configuration and 2T > W+W', then g₀ is constant.

B' may lie anywhere. So this also excludes a packet that travels undisturbed through all surroundings.

*Proof.* Let T̂ be one tick and G_s = g₁∘T̂^s. Let N_s be the sites on whose *present* value G_s depends.
- One tick maps (p,c) to (c, F(c)−p). So G_{s+1} depends on the *older* value at r exactly when r ∈ N_s. The pair (N_{s−1}, N_s) is thus the whole dependence of G_s.
- Cone: N_{s+1} ⊂ N_{s−1} ∪ (neighbours of N_s). The same holds backwards, since the rule is its own reverse.
- Front: let r ∈ N_s have the largest x₁ in N_s ∪ N_{s−1}. Put y = r+e₁. Claim: y ∈ N_{s+1}.
  - G_s changes when the value at r changes. Then it changes for some step a → a+1.
  - Neither G_s's older dependence nor any other neighbour of r in the front reaches y. So c(y) is free.
  - With the other five neighbours of r held at any values with sum m, some u ∈ {0,1,2} gives R(m+u+1) = R(m+u)+1. This needs u+1 ≤ 3 ≤ q−1.
  - Choose the older slice so that the new value at r is a when c(y)=u. It is a+1 when c(y)=u+1. Other sites changed by c(y) lie beyond the front and do not matter.
- So a front reached by the newer slice advances one site per tick for ever. If only the older slice reaches it, it advances for ever into the past.
- These are the only facts used in the two-axis count of SM §4.1.2 (*independence of two regions*). There the support of an additive solution is used; here the dependence of an observable. The count gives 2T ≤ W+W' unless all N_s are empty. Then g₀ is constant. ∎

*Sharp.* Take cubes of half-widths R and S with the same centre, T = R+S+1. The value x_R(0) is a function of the first cube at time 0, and of the second at time T. Here 2T = W+W'.

*What is used of the rule.* Only this: changing one neighbour can change F by exactly one, whatever the others hold (`Lively`). So the theorem holds for a class of second-order rules in every dimension d ≥ 2. In d = 1 it is not claimed.

For q = 2, 3 this property fails: with others ≡ 2 mod 3 a single neighbour has no effect. No sharp bound is claimed there.

### 3.2 No wall (B) — `rounded_no_wall`

**Theorem B.** Let q ≥ 2, B finite, τ ≥ 1, and P a set of contents of B. If in all surroundings "content in P now" is equivalent to "content in P after τ ticks", then P is empty or everything.

*Proof.* Use the height 4x+2y+z. An extreme site r then has three free neighbours. Two of them bring the sum to 1 mod 3; the third, going 0 → 1, moves R by one. So the front lemma holds for q = 2, 3 too. A front would advance by 4 per tick for ever, forwards or backwards. But the dependence stays in B at all times nτ. ∎

*One direction is enough.* If P is only kept (P → P), then uniform measure is invariant, so both events have equal measure and agree. [proof]

*Reading.* No finite family of patterns, however large, is safe in all surroundings. Every finite memory rests on a restriction on what surrounds it.

### 3.3 Fresh surroundings erase everything (C)

**Theorem C.** Let the outside neighbours of a finite region V be drawn afresh, independent and uniform, at every tick. Then the content of V tends to the uniform law, exponentially fast, from every start.

*Proof.* This is a finite Markov chain. For fixed outside values the step is a bijection, so the uniform law is stationary and every state recurs. If the chain were reducible or periodic, some proper non-empty P and some τ would satisfy P → P with certainty. The outside history of any true run is one possible draw. So P would be kept in all surroundings, against B. ∎

The rate is not computed. Fresh draws are an added assumption. In the closed lattice the surroundings remember what left V.

### 3.4 Two ticks suffice for a small cube (D)

Each site of a 2×2×2 cube has three outside neighbours, shared with no other site of the cube. Three free values give 3q−2 consecutive sums, hence all q residues of R. The outside present values fix the first new slice. The outside older values fix the outside slice one tick later, hence the second new slice. ∎ So a device of this size can always be overwritten.

### 3.5 Statistical memory remains (E)

Under the uniform law x₂(0) = F(x₁) − x₀(0), with x₀(0) uniform and independent of x₁. So x₂(0) and x₀(0) are independent iff F is uniform mod q. It never is:

N(F=q−1) − N(F=0) = 36 + 189n + 243·C(n,2) + 81·C(n,3) > 0, with n = q−2, out of q⁶.

*Proof.* The value q−1 comes from sums 3q−4, 3q−3, 3q−2 only. The value 0 comes from sums 0, 1, 3q−1, 3q, 3q+1. By inclusion–exclusion each count is a polynomial in q of degree at most 5 for all q ≥ 2. Six values fix the difference; the check compares 78. ∎

The first Fourier coefficient of F is 0.5625 at q = 2, 0.318 at q = 8, and tends to (sin(π/3)/(π/3))⁶ = 0.320. For the linear rule it is exactly zero.

So Theorem A cannot be strengthened to "no information". For q = 8 the one-site correlation is below 0.02 from tick 5 on. For q = 2 it decays slowly: 0.39, 0.20, 0.08 at ticks 8, 20, 40 [numerical].

### 3.6 Supply bound (G) — `Supply.lean`

**Theorem G.** Let a whole episode be an injective map U on Dev × Sig × Car: device, passing signal, all other carriers. The device starts in d₀. For every signal s and every admitted arrival c ∈ A, the signal leaves as s, and the outgoing device and carriers determine f(s). Then |A|·|range f| ≤ |Dev|·|Car|. If the device also returns to d₀, then |A|·|range f| ≤ |Car|.

*Proof.* Pick one signal s_b for each value b. The map (b,c) ↦ (device, carriers) after the episode is injective: b is read off, and then U is injective since the signal is the same. Count. ∎

For n kept bits: log₂|Car| − log₂|A| ≥ n − log₂|Dev|.
- With reset, one ready bit must arrive per kept bit. Tight: write the bit on a blank carrier (`tight`).
- With no ready arrivals (A = everything): at most log₂|Dev| bits, ever (`unready`).
- Slack in the signal's own coding does not help while the whole signal leaves unchanged. It can pay only if the signal is altered.
- This sharpens SM §4.1.3 (iii): the price is split into device size and arrivals, and the signal cannot pay it.

**Two ways round.**
- *Temporary copies.* If the copy is undone, nothing is owed. The second station of `observer/export.md` does this: its oscillator returns after every bit.
- *Hand over the only copy.* The receiver of `search/renewal.md` lets the data pulse go on with a fixed delay.

In both, the pulses from the right leave with lags that do not depend on the data. The check confirms this for all two-bit words. So information theory does not force them. They push the oscillator back after the signal has pushed it. Whether a push-free design exists is open. SM §4.2 excludes local energies for q ≥ 5, so I see no conservation law that would force them [reading].

### 3.7 Unknown launch time (I, J, K, L) — `Timing.lean`

**One device has one colour.** Events with t+x+y+z even and odd never influence each other on Z³ (or on a torus with even sides). This was kernel-checked earlier (`observer/Port.lean`, `sector`). So an observer made of both colours is two observers. They can be correlated by preparation only. They never act jointly. One device therefore sees every second sample of a port. The launch parity decides which half.

**Theorem I.** Alternatives a have finite histories h_a on an idle background, and weights w_a(label). The launch time T is uniform on m consecutive values. The device may have any memory and any prepared state, but no information on T. Let the class of a word be the word up to shifts, idle ends cut off. Then as m → ∞ the best success is

Σ over classes K of max over labels of Σ_a w_a(label)·½·#{halves of h_a in class K}.

It is 1 iff no half of an A-history is a shift of a half of a B-history. If T is known modulo M, replace "shifts" by "shifts by multiples of M".

*Proof.* Two histories in one class agree completely after a bounded change of T. So for all but O(1/m) of the launches they can be paired, and the device answers them equally. This gives the upper bound. A finite device attains it: record from the first non-idle sample until the longest word is complete, then give the better label. ∎

An internal period P of the device changes nothing while T is unknown. It helps only if the sender shares it.

**The source of `observer/clock.md`** (one block; A: 0 or 2; B: 1 or 4 with 3:1):

| Resource | One device, raw values | One device, clicks |
|---|---:|---:|
| none | 75 % | **62.5 %** |
| launch parity known | 100 % | 81.25 % |
| T known mod 16 | 100 % | 93.75 % |
| T known mod 48 | 100 % | 100 % |
| one marker before the block | 100 % | **87.5 %** |
| block sent twice, 97 ticks apart | 100 % | **100 %** |

- The earlier 75 % for clicks needs two devices, one per colour, and an outsider who takes the OR. My check over all pairs of firing sets gives the same 75 %.
- For raw values the 75 % needs no "positive command only" rule. It already holds for one device that may answer either way.
- The earlier one-marker protocol also needs both devices. If the marker misses the device's colour, that device keeps silent.
- *Hidden assumption exposed:* the click code puts the message of 1 versus 0 into one colour and that of 4 versus 0 into the other. One device cannot collect both.
- *Rule for design:* repeat each block after an odd delay. Then both halves reach both colours.

**Theorem L.** Let X_A, X_B be the closed shift-invariant sets of endless one-colour histories. A length n exists such that every window of length n decides A or B, iff X_A ∩ X_B is empty.
*Proof.* A common history defeats every n. If for each n a common window exists, centre them and take a limit; it lies in both sets. ∎ This explains why the earlier stream reader has a mean but no maximal waiting time: constant streams are common to both.

## 4. Controls and negative results

- Theorem A was first aimed at q = 2, 3 as well. The one-neighbour step fails there. The slanted height repaired only B.
- Two ticks of correlation (E) kill the hoped-for full independence theorem for the rounded rule.
- For q = 2, long waves do not remember longer than single sites [numerical]. So I found no collective memory that grows with size.
- Constant cubes of half-width 8 melt after about 20, 35–50 and 15 ticks for q = 2, 3, 48; q = 3 is slowest [numerical].
- The 2×2×2 result does not extend by the same proof. A site inside a flat face has one free neighbour and only about q/3 results.
- Not shown: that every pattern dies with probability one in *closed* uniform surroundings. This would follow from ergodicity of the rounded rule, which is open.

## 5. Assumptions and resources left

- A and B are about exactness in *all* surroundings. A *particular* prepared content may last longer in *most* surroundings. In the melt test the centre lasted about 2.4 R ticks, against 2R+1 in Theorem A.
- C assumes fresh draws at the boundary.
- G assumes the episode splits into device, signal and carriers at both ends, all finite.
- I and J assume one port, no other link to the source, no marker, one isolated block. The labels "click" and "answer" are ours.
- No device was built here. K gives codes, not lattice hardware.

## 6. Meaning

- **For the constructive side:** infinite quiet backgrounds, ready pulses and calibrated positions are not conveniences. Some restriction of the surroundings is forced by A and B. One blank carrier per *kept* copy is forced by G. A marker is not forced: use the repeated block. Balancing pulses are not forced by G.
- **For signal propagation:** no finite packet crosses all surroundings intact, at any speed (A with B' displaced). A carrier of light needs a medium with restricted states.
- **For OI [reading]:** under the uniform counting law an exact durable finite observer does not exist for this rule. Observers need a restricted initial law, in line with SM §4.1.3. This now holds for the rounded rule and not only for the linear one. A leaves room for approximate memory, which the linear rule excludes.

## 7. Best next step

Decide whether a *prepared* content can survive in all closed surroundings. One needs to steer a larger cube from outside, using only the initial surroundings. A proof would turn C into a statement about the closed lattice. For the device side: build the repeated-block reader in one colour.

## Files

- `Fading.lean` (A, B) and `Supply.lean` (G): Mathlib, `../../B325/lean.sh FILE`. The front count follows `OIBridge/BasicRuleFronts.lean`.
- `Timing.lean` (J, K): Lean 4.37.1 core. All three use only propext, Classical.choice, Quot.sound.
- `check.py`: every computed number above, about 5 s.
