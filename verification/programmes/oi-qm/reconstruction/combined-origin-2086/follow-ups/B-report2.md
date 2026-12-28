# Signals and prohibited information: one protection or two?
**Short answer.** Two. Balance (F2) stops anyone knowing two complementary answers, but not signals. The other way round works: if nobody inside can know enough to signal, nobody foresees the answers of a fully linked cell. A one-to-one law keeps a protected start but doesn't create it.

**Setting.** λ is the hidden state, with balanced distribution μ, independent of the choices s, t ∈ {0,1}. Answers A(s,t,λ), B(s,t,λ) = ±1 (coins are in λ). S is the Bell value. Under μ there is no signal. Paper proofs; numbers in `signal.py`.

## 1. The hidden influence
**N1 (proved).** Let ν be the share of λ for which some answer depends on the far choice. Then **ν ≥ (S−2)/2**: 0.414 for S = 2√2.
*Proof.* Without dependence S at λ is at most 2, otherwise 4. So S ≤ 2 + 2ν. ∎
*Best possible:* mix B = A·(−1)^{st}, A a fair coin (S = 4), with fixed equal answers (S = 2).
There are four cases (whose answer, own choice). So one has share **d ≥ (S−2)/8**: 0.104 for 2√2.

## 2. Knowledge and signals
Fix that case, say A at choice s. D₊: λ with A = +1 for t = 0 and −1 for t = 1. D₋: the reverse. No signal under μ means μ(D₊) = μ(D₋) = d/2.
If λ has distribution ρ, the change in A's chance of "yes" is **Δ = |ρ(D₊) − ρ(D₋)|**.

**N2 (proved).** At distance δ from μ (half the sum of |ρ−μ|), the largest signal is exactly
> Δ = δ + min(δ, d/2), up to Δ = 1.

*Proof.* Moving weight from D₋ to D₊ gains 2 per unit, from elsewhere 1. ∎ Conversely, δ ≥ max(Δ/2, Δ − d/2).

**N3 (proved).** Let k = Σρ log₂(ρ/μ), the excess knowledge in bits. The least k for a signal Δ is given by
> Δ = d·sinh u / Z, k = (uΔ − ln Z)/ln 2, Z = 1 − d + d·cosh u.

*Proof.* The cheapest ρ with given Δ is μ tilted by e^{±u} on D₊, D₋. ∎
- Small k: Δ ≈ √(2 ln2 · d·k). A certain signal costs log₂(2/d) bits: **one bit** if d = 1, at most 4.3 bits for S = 2√2.
- Only knowledge of "D₊ or D₋" counts; other knowledge gives no signal.
- Over records m, the mean signal is at most the curve at the mean k (it is concave). Sender or receiver may hold m.

**N4 (proved): a budget.** Let a finite whole start uniform except for k₀ known bits, with a one-to-one law. Then any memory later has mean excess knowledge at most k₀ about the rest. *Proof.* log|R| − H(R|M) ≤ log|R| + log|M| − H(MR) = k₀, and the law keeps H of the whole. ∎ So k₀ = 0 forbids signals and complementary knowledge together, but also every record. With ready recorders k₀ > 0, and it matters *which* bits are known.

## 3. Is one condition enough?
**Balance allows signals (example, exact).** Bits, linked pair: q_A+q_B and p_A+p_B known. Law: q_B += s·t. For each s, t it is one-to-one and conserves the form. S = 4, no signal. Let someone also know q_A. That is still balanced: no complementary pair is known. But for t = 1, B's answer now shows s: a perfect signal.

**Both answers, yet no signals.** Local toy bits with F2's fully known spy recorder. So the two prohibitions are independent.

**N5 (proved): bits can't have both.** Take a law additive for each choice, and allow every balanced state of knowledge. If none of them permits a signal, there is no hidden influence, so S ≤ 2.
*Proof.* A's answer is a₀+c₀ for t = 0, a₁+c₁ for t = 1. Any single function may be known. If a₀ ≠ a₁, know the one that isn't zero: one answer is certain, the other fair or, by choice of value, opposite. If a₀ = a₁ but c₀ ≠ c₁, know a₀. Both signal. ∎

**N6 (proved): the direction that works.** Let S > 2. Suppose no record m, made before the choices and independent of them, permits a signal. Then
> mean over m of |⟨A(s)⟩ₘ| ≤ (4−S)/2.

*Proof.* For each m the table has no signals. Each correlation E obeys |a−b| ≤ 1−E and |a+b| ≤ 1+E for the mean answers a, b. Chain the four: 2|a₀| ≤ 4 − Sₘ. ∎
With 2N questions in a plane and correlations cos of the angle, the bound is N(1−cos(π/2N)) → 0. So for a fully linked quantum pair **nobody who can't signal foresees any answer better than a coin**, let alone two. Reading early must spoil the link.

**So the single condition should be** "no record inside ever separates D₊ from D₋", not "balanced form". For unlinked cells it says nothing.

## 4. Circular? Known?
- *From OI?* A one-to-one law keeps δ and k exactly. So balance persists, but an unbalanced start never becomes balanced, except in a coarse view. "Balanced start" and "no record gets there" are extra premises. Defining balance as "what gives no signal" is circular. A symmetry that exchanges D₊ and D₋ and that every record respects wouldn't be; I have none.
- *Known (from memory, no search).* Valentini: in pilot-wave theory one equilibrium protects both, and imbalance between D₊ and D₋ gives signals. There one condition suffices, but the law contains the quantum wave. Wood and Spekkens: hidden influence without signals needs fine tuning. N1 resembles Pironio's communication bounds; N6 is close to Barrett–Kent–Pironio, Masanes–Acín–Gisin and Colbeck–Renner. Perhaps new: N2, N3, N5.

**For Main 3.3:** the open hypothesis must include: no record in the lattice learns which way the hidden influence points.
**Objection.** N4 to N6 assume that records leave the choices free. N5 covers only bits.
