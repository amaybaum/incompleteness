# PROOFS (C). Own unless marked "recorded".
Notation. X finite state set, f: X→X one tick. E = ∩fⁿ(X) the recurring states; f is one-to-one on E. "Gauss": R_n = (Div E)_n − q_n = 0. T5–T10: r2-B-PROOFS (recorded).

## 2a. Three motives
**M1 (iii: a one-to-one world seen through a map).** φ: S→S onto (S any size), p: S→V onto, f: V→V with f∘p = p∘φ. *Then fⁿ(V) = V for every n. If V is finite, f is one-to-one.*
*Proof.* f(V) = f(p(S)) = p(φ(S)) = p(S) = V. Finite and onto: one-to-one. ∎ Lean `closed_onto` (first sentence).
*Not closed* (visible law with chance or memory): S finite, φ one-to-one, uniform law on S. Visible state v has weight |p⁻¹(v)|/|S| > 0 at every tick, and every microstate returns. So every visible state recurs; nothing is excluded. ∎
*Where it stops.* Only special hidden starts S₀, φ(S₀) ⊆ S₀. Finite S₀: φ is one-to-one on S₀, M1 applies again. Infinite S₀ (an empty outside that takes the old contents): f may merge for ever. Then the selection comes from the prepared outside [X], and the violation has left, not healed. Finite S with prepared hidden part: merging is only apparent, before the return time.

**M2 (i: memory is overwritten).** Law local, range r. Suppose after T ticks every link content is computed from matter within distance rT at ticks 0..T (all older contents overwritten). *If matter contents are free and charge moves only with a local current, not all states then obey Gauss.*
*Proof.* This is T8: move one unit of charge into the centre of a ball of radius > rT + r from far outside. The links on its surface are computed from equal data, the charge inside differs by one. ∎
So the motive selects "memory = local function of recent matter". Every such set is of that form; Gauss isn't.
It also doesn't force merging: (memory, outside) ↦ (new record, old memory) is one-to-one. The Definition bounds V, not S. So a finite V gives M1, not a merging φ.

**M3 (ii: conserved amounts are exchanged).** If a register changes only by what crosses its link, E′ = E − J and q′ = q − Div J, then R′ = R at every place (recorded, T1/T5). *The natural form keeps every violation.* In T7 R itself is exchanged and spreads; this names the violation. (B5 below heals without naming it, by killing all charge and flux.) Exchange of any other amount without this link leaves R undetermined: for a conserved Q and any chosen nonempty C_c ⊆ {Q=c}, some map keeps Q and has E = ∪C_c (send {Q=c}∖C_c into C_c, identity on C_c). Conservation alone selects nothing. ∎

**Near miss.** Ring, one body or none per place, charge q = 2s−1. "A body steps right if the next place is empty; the link register is overwritten by the place's own occupancy." Gauss isn't named. For half filling every start (sides 4–12, exhaustive) reaches E_n − E_{n−1} = q_n within N/2−1 ticks. Attack: only 2 end states, the rigid alternating pattern; there any local label obeys many relations. Writing 1−s instead of s gives Div E = −q. Energy is absent. The motive doesn't choose Gauss.

## 2b. Fixed finite alphabet
Ring or torus with side N, site contents from one finite set, local law F commuting with shifts. Matter has a charge q(site), charge has a local current J (a shift-covariant function of the state). Registers in ℤ_M or in {−B..B}.

**B1 (uniform charge).** *Let the alphabet have a content of charge q ≢ 0 mod M. The state equal at all places has R = −q at every place, for ever, for every such F (locality isn't used).*
*Proof.* sh x = x ⇒ sh Fᵗx = Fᵗx. Then J is the same at all places, so q′ = q. Div of a uniform register is 0. ∎ Lean `uniform_violation_stays` (sites ℤ; a ring = periodic states; modulus m, m = 0 whole numbers; any J, any register rule).
If N^d q ≡ 0 mod M, allowed states with this charge exist and still aren't reached. If not, none exist.
*Quantity needed:* conservation. "q := Div E" heals in one tick and creates charge.

**B2 (twisted registers).** *If F also commutes with E ↦ E + c on all links of direction 1, then E_n = g·n₁ (Ng ≡ 0 mod M) with uniform matter of charge q has R = g − q for ever.* This includes **neutral** matter, q = 0.
*Proof.* x is fixed by S = (shift by one, then E ↦ E − g). F commutes with S, so Fᵗx is fixed by S: E_{n+1} − E_n = g for ever, matter uniform, charge q as in B1. ∎
So a law on residues which reads registers only through differences can never heal all neutral starts.

**B3 (the sentence "in every law" is false).** Whole numbers, E ∈ {−B..B}, q ∈ {−Q..Q}, B, Q ≥ 1, ring N ≥ 3, total charge 0. Tick "repair", all places at once: if R_n > 0,
 (a) E_n > −B: E_n falls by 1; (b) E_n = −B and q_{n+1} > −Q: one unit of charge goes from n+1 to n; (c) otherwise wait.
*From every neutral start R = 0 is reached within (2B+Q)N²/2 ticks. On R = 0 the tick does nothing.*
*Proof.* Bounds: in (b) R_n > 0 gives q_n < E_n − E_{n−1} ≤ 0, so q_n + 1 ≤ Q; the other bounds are in the rule; a place that gives and takes at once is unchanged. (a) and (b) both do R_n −1, R_{n+1} +1 (Lean `repair_ok`). Not all positive places wait: a waiting n has q_{n+1} = −Q, E_n = −B, so R_{n+1} = E_{n+1}+B+Q > 0 (Lean `waiting`); if this goes round the ring, all q = −Q, not neutral. Since ΣR = 0 there is a unique flow φ_n with φ_n − φ_{n−1} = R_n and least value 0. R_n > 0 gives φ_n ≥ 1. A move across link n lowers φ_n by 1 and changes nothing else. So φ stays ≥ 0 and Σφ falls by ≥ 1 a tick. With P = Σmax(R,0) ≤ N(2B+Q)/2: Σφ ≤ NP. φ = 0 means R = 0. ∎
*With motion and energy.* Add u ∈ {0,1} per place, energy = Σu. Gate on a link (x,y): if u_x ≠ u_y and E + q_y − q_x is within bounds, exchange q_x,q_y, set E := E + q_y − q_x, exchange u. Each gate is its own inverse, keeps all R_n and the energy. Gates on even links, then odd links, then repair. (Shift symmetry by 2 places; a cell of two places has 324 contents for B=Q=1, for every N.) Charges move only where energy moves. R evolves by repair alone, so B3 holds, and by T10(b) E = all neutral allowed states. Their number grows like (2(1+√2))^N for B=Q=1.
*Computed* (`ring.py`): repair, all neutral starts for five small rings. Full law N=4: 24,624 starts, end set 560 = C exactly, after ≤ 6 ticks; 476 move, 416 with moving charges. Control: without repair one-to-one. N = 6..16: 150 starts each healed.
*Residues:* read ℤ_M, M = 2B+1, as −B..B: same healing for neutral starts. The cut breaks the hypothesis of B2.
**B4 (time).** *Half the ring full of +Q, half −Q, E = 0 (torus: along direction 1). Any law as in B1 (same law on every size) leaves violations for at least about N/(4r) ticks.* *Proof.* The middle of a half sees a uniform world until influence from the seam arrives; there B1 holds with q = Q (whole numbers). ∎
**B5 (more dimensions).** *In every d some fixed-alphabet law heals all neutral starts.* + walks to the neighbour its pointer shows, the pointer turns each tick; at most one enters a place; − stands; they annihilate on meeting; each register component takes the largest value among its neighbours.
*Proof.* Annihilations are finitely many. Suppose a − stays for ever and a + always exists. Let A = places that are + infinitely often; A isn't empty. n ∈ A is + at infinitely many ticks, and its pointer turns on each, so it tries each neighbour m infinitely often. After a try m is + (entered by it or by another, or already full) or an annihilation happened. So m ∈ A, A = all places; contradiction. Neutral: both kinds vanish. Registers become uniform, Div = 0 = q. ∎ (`d2.py`: 4,864 starts of the 2×2 torus, 180 larger.) A separate layer of colliding quanta may go on moving.
This world ends without charges and without loops: a counterexample to the sentence only. **Open:** d ≥ 2, one alphabet, *all* allowed neutral states recur.
**B6 (price).** With |E| ≤ B, an allowed state has |charge in a cube of side a| ≤ 2d·a^{d−1}B. A healing law must therefore move charge itself.

## 2c. Weights
Uniform start on a kept shell Σ (|Σ| states), T ≥ longest way to E, b_t(y) = |f^{−t}(y)|.
**W1.** Late weight at tick t: b_t(y)/|Σ|. b_{t+1}(f y) = b_t(y), so weights travel along cycles. Time average for y on a cycle c: w = basin(c)/(|c||Σ|).
*Uniform at every late tick ⟺ b_T is constant on E∩Σ. Uniform on average ⟺ basin(c)/|c| is the same for all cycles of the shell.* Both immediate.
**Smallest.** Three states a→a, b→b, c→b: 1/3, 2/3. With two states merging leaves one.
**W2 (sufficient).** (a) Σ a finite group, f a homomorphism plus a constant: fibres of fᵀ are cosets of one kernel. *Example:* E′_n = E_n + R_{n+1} − R_n mod 3, ring of 4: all basins 3. (Only 3 of 27 end states obey Gauss there: agreement of weights isn't healing.) (b) A group commuting with f, keeping energy, acts transitively on E∩Σ. (c) One cycle per shell (average only).
**W3 (GR's count).** P_t(i) = |f^{−t}(M_i) ∩ Σ|/|Σ| = Ω_rec(i)·m(i)/|Σ|, with Ω_rec(i) = recurring states showing i, m(i) = their mean basin.
 (a) *Hidden part runs alone, keeps its energy:* its late weight at energy ε is Ω_H(ε), **all** hidden states, not the survivors. *Proof.* Each shell maps into itself, so its total is kept. ∎
 (b) *One cycle per total shell:* average weight ∝ number of survivors, Ω_H^rec(E − e_i) if this count factorises.
 So the slope is b_W = ds_rec/dE + λ, λ = d ln m/dE, m = Ω_H/Ω_H^rec. The survivors' slope is right ⟺ λ = 0.
*Example.* K units, empty (energy 0) or one of g states of energy ε₀, of which r survive (rest merge into them): Ω_H = C(K,k)gᵏ, Ω_rec = C(K,k)rᵏ, λ = ln(g/r)/ε₀ for every K.
*Class with λ = 0.* Shell = Y×U_e, repair and C concern Y only: m = |Y|/|C_Y|, whatever e. Ring above: 1539/35 at each energy, although basin/length inside a shell runs from 1 to 779.

## 2d. Reversal
**D1.** ΘfΘ = f⁻¹ on X needs f one-to-one. *Before settling* (uniform on X): Σ_j(N_ij − N_ji) = |M_i| − |f⁻¹(M_i)|. So N_ij = N_ji for all j needs |f⁻¹(M_i)| = |M_i| for each i. *Smallest failure:* two states, 1→2→2: N₁₂ = 1, N₂₁ = 0.
**D2 (settled, average weights).** w_c = basin(c)/(|c||Σ|), A_c(i,j) = steps i→j minus steps j→i in one turn of c. Flux J_ij = Σ_{x∈M_i∩E, fx∈M_j} w(x). *J_ij = J_ji ⟺ Σ_c w_c A_c(i,j) = 0.* For all possible positive weights ⟺ every A_c(i,j) = 0. With Θ on E, ΘfΘ = f⁻¹, Θ-even visible states: A_{Θc} = −A_c, so basin(Θc) = basin(c) for all c suffices; self-reversed cycles never matter. *Proof.* Sum along cycles; Θ reverses each step. ∎
Then W_iP_ij = W_jP_ji, W_i = visible weight, and ln(P_ij/P_ji) = ln(W_j/W_i) = −b_W(e_j−e_i)+…, with the slope b_W of 2c, not that of the surviving count.
**D3.** Two visible states: always J₁₂ = J₂₁ after settling (as many entries as exits per turn). So a failure needs three.
**D4 (failure with reversal intact on E).** States (v,h), v ∈ {0,1,2}, h = ±1, f(v,h) = (v+h,h), Θ flips h; one extra state z, visible 0, f(z) = (1,+). Seven states, one energy. Average weights: + cycle 4/21 each, − cycle 1/7 each. Each visible state has weight 1/3, yet P₀₁/P₁₀ = 4/3 where −b(e_j−e_i) = 0. Without z: ratio 1. (Seven is the smallest found by design, not proved minimal; three visible states are necessary.)
