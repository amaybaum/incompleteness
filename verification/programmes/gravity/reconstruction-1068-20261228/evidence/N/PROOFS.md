# N, PROOFS. One author, not reviewed. No novelty claimed.
Net Z^d. B = cube of side R. |∂B| = number of links through its surface. E_B = sum over B of e. λ_j = 1 − exp(i k_j), |λ|² = Σ|λ_j|². 1̂_B = Fourier transform of the cube. ∫ = integral over k divided by (2π)^d; so ∫|1̂_B|² = |B| and ∫|λ|²|1̂_B|² = |∂B|. P = 1/2 + (1/4d)Σ neighbours = 1 + Δ/(4d); in Fourier space P = cos ω, 0 ≤ ω ≤ π/2, 2 − 2cos ω = |λ|²/(2d).

## P1. Readability inequality
*Any probability state, any world.* Let the reader's data generate 𝒮 and let 𝒢 ⊇ 𝒮 be any finer information. For every reading f from 𝒮 with finite variance: E(E_B − f)² ≥ E Var(E_B|𝒢).
*Proof.* The conditional mean is the best predictor; more information can't raise the mean conditional variance. ∎
If n patches in B are independent given 𝒢 (everything outside them), the right side is the sum of n patch variances. *Consequence for discarding:* at fixed E_B and fixed places, an observer who discards data has a smaller 𝒮, so his best error is never smaller.

## P2. Free cells, worst case
*Hypotheses.* Every combination of cell contents is allowed; e(x) is the same function of a finite neighbourhood at each x. *Claim.* Either (i) no change in a finite region ever changes the total of e, or (ii) there is c > 0 such that every reading from the shell errs by at least c R^d for some state, for all large R.
*Proof.* If (i) fails, two configurations a, b differ only in a window W, with totals differing by δ ≠ 0. Choose a pattern around W wide enough to contain all affected e. Put n ≥ c'R^d disjoint shifted copies deep in B. All-a and all-b have the same shell and E_B differs by nδ. One of the two errors is ≥ n|δ|/2. ∎
In case (i), if e ≥ 0 and some homogeneous state has e = 0, then e ≡ 0: paste any finite pattern into that state; the total is 0, all terms are ≥ 0. ∎ (This last part and "errors smaller than the volume" are in record 02.)
*One lump suffices:* without homogeneity, if a state with calm surroundings and inside energy M and the calm state itself are both allowed, some error is ≥ M/2.
*Quantum lattice version.* e self-adjoint, local, homogeneous. If a local unitary U gives δ = U*HU − H ≠ 0, n far copies change E_B by commuting δ_i on disjoint supports with ‖Σδ_i‖ = n‖δ‖, while a shell operator is unchanged. So the operator error is ≥ n‖δ‖/2. ∎

## P3. One-to-one law, typical state, one tick
*Hypotheses.* Finite alphabet; the law is a local map on Z^d, the same at every place, under which every state has a predecessor (all one-to-one laws included); the start is uniform and independent. The observer's variables, and e, are functions of neighbourhoods of radius r. e isn't of type (i). *Claim.* At every tick, every reading from the visible shell has mean square error ≥ c R^d; c doesn't depend on the tick.
*Proof.* Such maps keep the uniform independent measure (known theorem: a surjective cellular automaton on Z^d preserves it). So at each tick micro contents are uniform and independent. Take a, b as in P2, with equal margins of width > 2r, probability p each. Take n ~ R^d disjoint windows deeper than 2r. Give 𝒢: contents outside, plus which windows are in {a,b}. In those windows the choice is a fair coin, changes E_B by δ and leaves the shell. By P1 the error is ≥ n·2p·δ²/4. ∎
*Not covered:* the shell's history longer than depth/speed; infinite alphabets without an invariant probability; other starts.

## P4. Freezing without a Hamiltonian
*Hypotheses.* States = C × I (shell and outside; interior), |I| ≥ 3, all pairs allowed. E(c,i) = F(c). T is any map, one-to-one or not. (S): every exchange π of interior contents that leaves E unchanged commutes with T. *Claim.* T(c,i) = (g(c), i): the interior stands still and never influences the outside.
*Proof.* Every π in Sym(I) leaves E unchanged. Write T(c,i) = (c',i'). If i' ≠ i, choose π with πi = i, πi' ≠ i' (a third element exists). Then (c',i') = T(c,πi) = (c',πi'), a contradiction. So i' = i. And c'(c,πi) = c'(c,i) for all π, so c' depends on c only. ∎
*Quantum:* E = F⊗1 commutes with all 1⊗U; (S) gives T in the commutant, T = V⊗1. *Classical mechanics:* (S) for canonical maps holds automatically for the flow of E; {E, ·} = 0 inside.
*Joined with P2:* with homogeneous density, error o(R^d) already forces case (i), so invariance is exact and freezing is exact, not approximate.
*Dropping (S):* h free whole numbers on links, e = net outflow of h, T = shift of h. Readable in all states, moves. e has both signs.

## P5. Hot matter and stationary registers
*Hypotheses.* Homogeneous random e with fluctuation spectrum S(k) ≥ s₀ > 0 near k = 0 and bounded (independent cells: S = v). (a) h jointly homogeneous, finite variance, net outflow of h = e − ē. (b) the same with second differences, Σ∇_i∇_j h_ij = e − ē (centre readable). *Claim.* (a) exists iff d ≥ 3. (b) exists iff d ≥ 5. For general S: iff ∫S/|λ|² < ∞, resp. ∫S/|λ|⁴ < ∞.
*Proof.* Spectra: S = λ̄ᵀ S_h λ-type form ≤ |λ|² tr S_h, resp. ≤ |λ|⁴ tr S_h (Cauchy–Schwarz). So Var h ≥ ∫S/|λ|^{2m}. Conversely h = conj(λ̄)ê/|λ|², resp. conj(λ̄_iλ̄_j)ê/|λ|⁴, reaches it. Near 0, |λ| ~ |k|. ∎ No whole numbers and no bound are needed; this extends F7 of record 01/A1.

## P6. World W1 (sheet 1). φ' = Pφ + κe, e at rest
Exact at every tick: κE_B = J_B + Σ_B(φ' − φ), J_B = (1/4d)Σ_{links}(φ_in − φ_out).
φ_{t+1} − φ_t = P^t(P−1)φ_0 + κP^t e. With P = (1+Q)/2, Q an average: P^t(1−P) = 2^{−t−1}Σ C(t,j)(Q^j − Q^{j+1}); Abel summation and unimodality give sup-norm ≤ 2^{−t}C(t,⌊t/2⌋) ≤ √(2/(πt)). So **for every start with |φ_0| ≤ A**
|J_B/κ − (E_B − ē|B|)| ≤ |B|(A√(2/πt)/κ + sup|P^t e − ē|).
Finite matter on Z^d: ē = 0 and P^t e → 0. Independent matter of variance v: mean square of the second term is v∫|1̂_B|²cos^{2t}ω → 0. ∎
*With leak* (φ' = (1−m)Pφ + κe) the flux falls exponentially with R: not readable. So the shift symmetry φ → φ + c is needed in this family.

## P7. World W2. φ'' = 2Pφ' − φ + κe; one-to-one; e at rest; J_B = (1/2d)Σ(φ_in − φ_out)
Static solution φ* = κe/(2 − 2cos ω); its flux is exactly κE_B (background removed). From φ_0 = φ_{−1} = 0: φ_t = φ*(1 − m_t), m_t = cos((t+½)ω)/cos(ω/2).
**(a) Isolated matter, any d:** flux error = κ∫ conj(1̂_B)ê m_t → 0 (Riemann–Lebesgue; ω analytic, not constant).
**(b) Medium noise,** independent, variance s² in both slices: φ_t = [sin((t+1)ω)φ_0 − sin(tω)φ_{−1}]/sin ω. Flux variance ≤ 2s²∫|1̂_B|²(2−2cos ω)²/sin²ω ≤ 4s²∫|1̂_B|²|λ|²/(2d) = 2s²|∂B|/d, at every t.
**(c) Filled world,** matter independent, variance v: mean square error of J_B/κ is v∫|1̂_B|²m_t² → v∫|1̂_B|²/(2cos²(ω/2)) ≥ v|B|/2. So the reading at one tick is useless for ever.
**(d) Patience.** Average J_B over ticks 0..T−1. Mean of cos((t+½)ω) is sin(Tω)/(2T sin(ω/2)), so mean of m_t is sin(Tω)/(T sin ω). Error² = v∫|1̂_B|² sin²(Tω)/(T² sin²ω) → 0 by dominated convergence (integrand ≤ (π²/4)|1̂_B|²). For d ≥ 3 it is ≤ C v R^{d+2}/T², since ∫|1̂_B|²/|λ|² = Σ_{x,y∈B}G(x−y) ≤ C R^{d+2}. The averaged noise of (b) has variance ≤ 16 s²|B|/T² (sum of sines ≤ 1/sin(ω/2); factor 4sin²(ω/2)/sin ω·1/sin(ω/2) ≤ 2√2). ∎ So from *independent* starts of matter and medium, with finite variances, a one-to-one local law lets a patient outside observer read E_B − ē|B|.

## P8. World W3. Reciprocal coupling in heat balance
*Hypotheses.* Finite box, φ = 0 outside. Weight exp(−β[½Σ_links(φ_x−φ_y)² − κΣe_xφ_x])·Πν(e_x), e bounded. *Claim A (attraction).* Matter alone has weight Πν·exp(+½βκ²Σe_x e_y G(x,y)), G > 0 the inverse of −Δ in the box. So like bodies attract, with strength e_x e_y G; G ~ 1/(4πr) in d = 3. *Claim B (freezing).* For every B in the box: Σ_{x∈B}E Var(e_x|φ) ≤ |∂B|/(βκ²).
*Proof.* Complete the square: φ = φ* + δ, −Δφ* = κe, δ Gaussian with covariance G/β, independent of e. A follows. Put X = Σ_B(−Δδ) = Σ_B(−Δφ) − κE_B. Var X = ⟨1_B,(−Δ)1_B⟩/β = |∂B|/β. Var X ≥ E Var(X|φ) = κ²E Var(E_B|φ), and given φ the cells are independent. ∎
For cubes the mean variance per cell is ≤ 2d/(Rβκ²): in large regions nearly every cell is decided by the medium (for e in {0,1}: full or empty).
*Sign:* reversing κ changes nothing. The sign comes from reciprocity plus a medium with positive energy. In one-way worlds W1, W2 the matter's response sign is free (computed: s = +1 bodies meet, s = −1 they part).
