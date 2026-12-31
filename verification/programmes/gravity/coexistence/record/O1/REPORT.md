# O1 – Opponent's report on K1 (error containment and isotropic waves)

Rule unchanged where K1's backgrounds are tested. Section 5 uses a **different, invented rule** as a counterexample.
Tags: [Lean], [proof] on paper, [finite], [numerical], [reading] (from memory or interpretation).
Q = largest change of the observable per changed cell (q−1 for the level). E N_t = mean number of changed cells at tick t. W = Σ|mean response|, so W ≤ Q·E N_t.

## 1. Verdict
1. The core survives, also with damping. Bounded *mean* damage excludes a wave whose range, counted in its own wavelengths, grows without limit.
2. The rate changes. With ordinary sound damping the necessary number grows like √t, not like t. K1's formula n/8 holds only while the wave is undamped.
3. The headline is too wide in three ways. It concerns errors that couple to the wave, the *mean* number (rare errors may carry it all), and waves of unlimited range.
4. The open grade is decided "in principle": a reversible, deterministic, local toy rule has an isotropic cosine response with exactly 2t+1 changed cells. So linear growth cannot be excluded by a general argument. For the rule itself it stays open.
5. The theorem concerns microscopic differences. It says nothing against stable matter, records or memory.

## 2. Damped and dispersive waves (the main question)
**Theorem 1** [Lean `Damped.price`]. Finitely many weights m_i at distances r_i. On a band κ₀ ≤ k ≤ κ let the direction-averaged response be H(k) + A(k)·cos(ω(k)t) up to error ε. Here ω' = v ≥ 0, A ≥ a ≥ 0, and |H| ≤ h, |(kH)'| ≤ h. Then
W ≥ (t/2κ)·(a/2 − ε)·∫ v k dk − a/4 − h.
For ω = ck the first term is ct(κ²−κ₀²)(a−2ε)/(8κ). So dispersion, a finite band, a wave-like share a < 1 and a non-moving part are all covered. Small k are not needed.
*Proof.* Test with v·k·cos(ωt). Anything slow in k, one cell or the heat part, contributes at most 2hκ/t after one integration by parts. The wave contributes at least half of a∫vk. ∎

**Theorem 2** [Lean `damped_sound`, `damped_unbounded`]. Let the response be h·e^{−Dk²t} + b·e^{−Γk²t}·cos(ckt) with error ε, required only for 2Γk²t ≤ 1. Then
W ≥ c·√(t/2Γ)·(b·e^{−1/2} − 2ε)/8 − b/4 − h. If 2ε < b·e^{−1/2}, W exceeds every bound at all late times.
The true weight in three dimensions is about b·c·√(t/πΓ) [paper formula; numerical: 113.2 against 112.8 at t = 10⁵].
So damped sound needs √t, and no less. A moving shell of radius ct has thickness √(Γt). The price is radius over thickness.

| Response | Necessary weight |
|---|---|
| cos(ckt), sharp down to a fixed length | ~ t |
| cos(ckt)·e^{−Γk²t}, with or without heat mode | ~ √t [Lean lower bound] |
| damping ~ k^z, z > 1 | ~ t^{1−1/z} [proof: scaling and Theorem 1] |
| damping ~ k: every wave lives for the same number of periods | **bounded** [numerical: 6.4 at 10 % per radian, for all t] |
| kick sin(ckt)/(ck), damped or not | ≥ t (at k=0), ≥ 2t/π from k = π/2ct alone [proof] |
| constant shell sin(ckt)/(ckt): energy or particles streaming out | bounded, already said by K1 |
| k-suppressed coupling, k·cos(ckt)·e^{−Γk²t} (neutral error) | **bounded** [numerical] |

In words: Q·E N_t is at least about (1/8)·(radians travelled by the shortest wave still alive), times amplitude and relative band width.

## 3. Isotropy is not needed: a sharper qualitative statement
**Theorem 3** [proof]. Dimension d = 2 or 3, any sequence of ensembles, E N_t ≤ M for all t. Suppose for k = K/t, K in direction n, the response tends to A₀ + Σ_j a_j·cos(ω_j(n)|K|), finitely many terms, a_j ≠ 0, ω_j > 0 distinct. Then for almost every direction n each ω_j(n) equals |n·x| for some x in one fixed countable set of vectors.
*Proof.* The rescaled responses lie in a fixed ball with weight ≤ QM. A limit measure μ has the stated transform. Its projection on direction n has an atom at ω_j(n), so the plane n·x = ω_j(n) carries weight at least |a_j|/2. Remove the countably many atoms of |μ|, then the countably many lines that still have weight. Two different planes now meet in a null set, so only countably many planes have weight left. Planes containing one of the lines have normals on a great circle. Hence for almost every n the plane contains an atom of μ. ∎
So bounded mean damage allows only runners along fixed vectors x: the front from one point is a set of isolated points. Any direction law ω(n) that is not piecewise of the form |n·x| is excluded, isotropic or not. Damping Γk²t and a heat mode vanish in this limit and change nothing.
[reading] This is close to the classical fact that waves in several dimensions do not preserve the L¹ norm (Littman, Brenner).

## 4. What the step to numbers and to collective waves really gives
* **Lean to cells.** The step is sound. Support is finite at each tick (|r| ≤ t), so finite sums suffice. The direction mean is sin(kr)/(kr); the height integral is now in Lean (`mean_height`), the uniform law of the height stays a paper step.
* **It is a mean.** N_t ≤ C·t³ always. So the wave can be carried by a share of only about t^{−5/2} (damped) or t^{−2} (undamped) of the errors. "Most errors stay contained at each time" is *not* excluded. In a periodic background there are finitely many error classes, so there a fixed share does spread.
* **It needs coupling.** "Every small disturbance is itself a source" is false in general. An error that leaves the total of the wave quantity unchanged may have a → 0 and escapes the bound. The theorem says that *some* one-cell errors spread: those that create the wave quantity.
* **§4.3.** The telescoping and the constant 3ct/2ℓ are right for an undamped ball. With damping the ratio becomes c·√(t/πΓ) once √(Γt) > ℓ. The argument then gives M of order √t, still unbounded. For the linear response of one added particle no telescoping is needed.
* **"In every state met"** is stronger than needed. The mean over the mixed states between the two coupled starts is enough. For a lattice gas without static correlations these are the same gas at densities in between. That is realistic.
* **Gas with sound and bounded damage?** Excluded, if (i) sound means a mean response to added particles as in Theorem 2, (ii) at all large times, (iii) in d ≥ 2, (iv) the damage bound is on the mean and holds in the slightly denser gas. Not excluded otherwise.
* **Serious loopholes:** neutral errors; rare spreading errors; finite range (the proven price at 10 wavelengths is only about 8 weights); waves known only through correlations of squares, not through a mean level [reading]. **Less serious:** unbounded observables, dear preparation. Crystal density is local and bounded, so an added atom that emits sound falls under Theorem 2 [reading].

## 5. The open grade: linear growth with an isotropic cosine law exists in a toy rule
*Rule (not ours).* Cells of Z³ hold one or two packets. Cells hold a fixed step vector that depends on the plane x+y+z, and some cells hold a waiting place. Each packet carries two bits A, B, a tag 0/1 and a fixed hop vector. One tick: (1) if exactly one packet of a tag pair (two successive packets of a track) has A = 1, swap their B. (2) Each A hops to the same place of a neighbouring track; the hops follow a Hilbert curve across the tracks. (3) All packets move one place along their track. Finite alphabet, range a few cells. All three steps are permutations on states with such instruction fields. I did not extend the rule to arbitrary instruction fields.
*Background:* A = 0; B = 1 on tag 0, B = 0 on tag 1. Tracks are digital lines in direction n; waiting places give every direction the speed c = 1/√3. *Ensemble:* n uniform on the sphere, random phases, random place on the Hilbert curve.
*One wrong A* changes exactly 2t+1 cells: itself, t cells +1, and t cells −1 one place behind [proof; finite: automaton on 16³, 25 errors, 6 ticks, and exact reversal of random A, B].
*Response of A + B:* sin(ckt)/(ckt) + t·∂_t of the same = cos(ckt). Displacements are O(√t), so the error is at most C(k√t + k²t^{3/2}) [proof]. This is small for k ≤ η·t^{−3/4}, a range of η·t^{1/4} → ∞.
[numerical] With hops corrected to stay perpendicular to n, the error is ≤ 0.2 for k ≤ 0.2 at t = 50 and 200. At t = 800 and k ≤ 0.3 (up to 22 wavelengths) it is ≤ 0.22 (separate run of `toy_law.py`). The corrected version was tested as a response formula, not as an automaton.
*Limits.* The mean runs over runs with different n. A single run is not isotropic. Only errors in A were tested; errors in the instruction fields may do worse. One fixed background at one q that does this stays open, in the toy and in the rule. No obstruction was found: a slowly growing number of directions would suffice.
*Consequence.* A proof that "linear growth and isotropy are impossible" must use one fixed background or this special rule. Reversibility, determinism and locality alone do not suffice.

## 6. Re-check of K1's own objects (own programs)
* `Price.lean`, `Crossed.lean` compile, standard axioms only.
* Crossed tracks: background exact; all phases, both parity classes: at most 2 cells; second moments 0.4·t² at ticks 4, 8, 12. Confirmed.
* **Correction.** The mean response is **zero at every odd tick** and has the **opposite sign** at ticks 2, 6, 10. So the plain level has no wave-like response from tick to tick. The isotropic form exists only when read every fourth tick. K1 writes "n divisible by 4" in 4.5, but the answer and table row 7 do not.
* 150 random close pairs: at most 8 places. 12 of the 49 all-leave backgrounds: one axis each. Confirmed as samples.
* Row 10, linear example: the worst error has 120 cells at tick 119 and 61 at tick 120. "Up to tick 120" is right, "at" is not.
* Not re-checked: SAT row 9, rows 11 and 12, the completeness of the scan.

## 7. Claim → verdict
| K1's claim | Verdict and exact replacement |
|---|---|
| "Strong containment and isotropic waves exclude each other, in every background, at every q" | **Narrow to:** "If the mean number of cells changed by one error stays bounded, the mean response of a bounded local observable to such errors cannot be an isotropic wave, damped or not, that travels ever more of its own wavelengths. This holds in two or more dimensions, in every ensemble, at every q." |
| "at least about n/(8(q−1)) cells" | **Holds** for undamped waves of full amplitude with small error. **Add:** "With damping Γk² the necessary number grows like √t: at least c√(t/2Γ)(0.6·b − 2ε)/(8(q−1)) minus a constant." |
| kick: t/(q−1) | **Holds**, also with damping, if the level itself obeys the kick law |
| "Weak containment … only grade left" | **Narrow to:** "Every unbounded growth is left open, also √t or slower. In a toy rule linear growth and an isotropic cosine law do coexist, as a mean over differently directed backgrounds." |
| Crossed tracks "isotropic to second order" | **Narrow to:** "read every fourth tick, isotropic to second order; at odd ticks the mean response vanishes" |
| "Sound in a gas is no way out" | **Narrow to:** "Sound that single added particles excite in the mean needs a mean damage of at least order √t. Neutral errors, rare spreading errors and finite range are not covered." |
| "Every small disturbance is itself a source" | **False** in general. Replace by "Some small disturbances must spread: those that create the wave quantity." |
| "Bounded damage and sound or light in more than one dimension are contradictory, whatever carries them" | **Too wide.** Replace by the first line of this table. Light is not covered unless its amplitude is the mean of a bounded local observable |
| Theorem B gives diameter, not number; periodicity not needed; d ≥ 2 needed; cones | **Holds.** Isotropy can be weakened to "speed law ω(n) not piecewise of the form |n·x|" (Theorem 3) |
| 4.3 formula 3ct/(4Fwβℓ) | **Holds** without damping. With damping replace 3ct/2ℓ by c√(t/πΓ) at late times |

## 8. What follows and what does not [reading]
* **Necessary, not sufficient.** Spreading of some errors is necessary for such a wave. Spreading does not produce one.
* **"Microscopic errors must spread"** holds only as: the mean number of microscopic differences, over errors that excite the wave, grows without limit.
* **Not implied:** that a fixed window stays dirty; that typical errors spread; that errors grow like a volume; that averaged quantities are unstable. The minimal number, t or √t cells on a shell of area t², has density tending to zero.
* So stable matter, records and memory at the coarse level are untouched. A message stored redundantly can survive while exact microscopic histories separate. Whether this rule offers such storage is a separate question.

## 9. Weakest points and next step
Theorem 2 assumes the damped law; nobody has derived sound for this rule. The constant is about a factor 10 below the true weight. Theorem 3 is on paper only. The toy is prepared and mixes directions.
Next: the same toy in one background containing many directions, or a proof that finitely many error classes at fixed q cannot reach all directions.

Files: `Damped.lean` (Mathlib), `check.py` (18 s, log `check.log`), `toy.py` (automaton), `toy_law.py` (response), `ind.py` (own replay of K1).
