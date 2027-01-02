# Critic K2 on direction 1
Programs: `d1.py`, `d2.py`, 3.0 s. The laws exist. But the central conclusion, that a stable attracting self-source needs responding space, is **wrong**.

## 1. Empty solution, definition, Theorem 1
**Exclusion: CORRECT.** Demanding that h generates the motion off the constraint removes h = div D/κ.

**Theorem 1: CORRECT, but little more than the definition.** dG/dt = {G,H} is one line. Its use is naming the clock offset.

**Fairness to general relativity (GR): only in the weak form.** With lapse 1 and no shift, GR does have a bulk h that generates motion off the constraint. But:
- it fails the *strong* form that Theorem 1 characterises. Two local clock moves don't commute; they give a spatial shift. So "the exact condition" in the Answer holds for strong preservation only;
- it fails (ii) literally. GR's D is a spatial derivative of the metric, not an independent link variable;
- its h depends on the chosen split into h and div D.

*Changed statement:* "**Strong** preservation holds exactly when each cell's clock can be moved separately. GR has only weak preservation."

**Also missing:** G = c(x) may be *any* fixed function. The source is the total energy only for starts with c = 0 (or a known constant). That is a restriction on starts, though a preserved one. It also holds for the flux "reading the inside energy exactly".

## 2. Theorem 2: CORRECT
I re-derived δ(D_iφ) = χ∂_t(D_iφ) and δF = χ∂_tF. My own check is in d = 3, with two coupled fields, a non-quadratic matter law and Ȧ coupled to matter: residue exactly 0. The control with A₁φ gives 103/80.

**Limit to state in the Answer:** in the given example A grows wherever there is flux, and the law is regular only for |A| < 1. So existence is shown for a finite time. The re-synchronisation is only argued. It can remove the gradient part of A; nothing is shown for the transverse part.

## 3. Theorem 4
**As stated: CORRECT.** Finite range makes q continuous. Cubic symmetry makes q(0) one number.

**Cubic symmetry isn't needed.** Let q(0) = M be any invertible symmetric matrix, on any net, d = 3. If M > 0, the far interaction is the Green function of −∇·M⁻¹∇. That is positive in *every* direction, so like sources repel. Attraction in even one direction therefore needs a v with v·Mv < 0. Choose long waves with k ⊥ v: they keep div D = 0 and have negative energy.

**Can matter rescue the sign?** Not if the quadratic field term is the whole D-dependence: with matter fixed, D alone lowers the energy without limit.
**A nonlinear term?** It can bound the density, for example −D² + λD⁴. But then D = 0 isn't the vacuum. Around the true vacuum the same lemma holds: M > 0 repels. This example has M with zero eigenvalues; that case is **undecided**.

**Other fields do rescue it: COUNTEREXAMPLE to the report's conclusion.** Take s = +1 and add one scalar σ with positive energy:

> L = matter with masses m_a e^{gσ} + ½(σ̇² − |Dσ|²) + Ȧ²/2κ.

- By Theorem 2 this is a genuine self-source: σ's and A's energies are in h.
- Every term of h is ≥ 0 for |A| < 1.
- Static bodies have the leading interaction (κ − g²)m₁m₂/4πr. They attract for g² > κ.

Run in d = 1 (own finite-difference code, κ = 0.004, T = 9):

| g² | Energy | Drift of h − div Π | Separation |
|---|---|---|---|
| 0 (control) | 5.32681 → 5.32679 | 4·10⁻⁶ | 16.000 → 16.258 |
| 0.012 | 4.06429 → 4.06428 | 8·10⁻⁷ | 16.090 → 15.346 |
| 0.024 | 3.46304 → 3.46304 | 1·10⁻⁶ | 16.138 → 14.903 |

The least energy density stayed positive. So **stable (on this domain), local, attracting and self-sourced, without a tensor**.
*Honest limits:* the attraction comes from σ, not from the self-sourced flux. Its strength is supplied. In the run σ couples to mass only. Coupling every kind is possible with L = e^{gσ}L_a(φ̇/e^{gσ}, Dφ), but it is a choice.

**Consequence:** "space that responds is needed for a stable, local, attracting self-source" must go. The recommended question is already answered *no* as worded. A better one: *must attraction be carried by the self-sourced field itself, with one strength for all kinds?*

**5b** (no transverse part costs locality): CORRECT.

## 4. Boundaries (section 7)
**The algebra is CORRECT.** N = w² with w harmonic gives ∂N = 0 wherever w = 0, for any smooth shape.

**Such a boundary doesn't form from static matter.** Δw = (κ/2)h_m w with h_m ≥ 0 and w → 1. By the maximum principle w > 0 everywhere for every finite distribution. The report says this only for matter at rest outside a radius. The approach to w = 0 also takes infinite time, since N vanishes quadratically: an infalling signal never arrives. Formation by moving matter is undecided.

**So it is not yet a counterexample to the first law.** Packet 2.A asks for a boundary made by the dynamics and a transfer across it. Neither exists here. Moreover, consider the nearest real process, a held shell: 1/E = 1/μ + κ/(8πL). As μ → ∞:
- adding matter at fixed L costs N dμ → 0;
- moving the shell costs ∂E/∂L → 8π/κ, which is all mechanical work of the holder.

In this limit dE − work → 0, just like K·κ_surface·dA. The mismatch dE = 8πdb/κ appears only because that work was not counted.

*Changed statement:* "In the static exterior family with w = 0, κ_surface = 0 while E grows with b. No process connecting its members is given, so the first law isn't tested."

**Is the comparison with GR fair?** Partly. GR has neutral static boundaries with κ_surface ≠ 0 that do form. That difference is real. But the present world resembles GR's *extremal* holes, where κ_surface = 0 and all of dE is work. By the report's own section 4, the attracting world is also unstable if transverse waves exist, so its "settled states" aren't settled.

**The remark for a = 1** is correct algebra. It repeats A's world 4 (1/r influence) and has no conserved price.

## 5. dE/dm = N and a = ½: CORRECT
Own exact check, all orders, thin shell: w = 1/(1 + aκμ/4πL), E = μw, so dE/dμ = w². But N = w^{1/a}. Equal only for a = ½. This isn't a new constraint on nature: it says that the static equation must come from an action whose energy is the flux. The distant clock is then automatic (stationarity).

## 6. One dimension and ticks
- **Affine lemma: CORRECT** for maps M + e·f(M).
- **"A term M² doesn't commute": WRONG in general.** The exact flow M' = M/(1 − eM) starts with eM² and commutes for all e. The failure belongs to cutting off at first order in e. Commuting flows are again relabellings, so the main point survives.
- **Tick law: CORRECT** and honestly called a relabelling.
- **Continuous-time obstruction:** plausible for that one chain; it carries no general weight.
- **Second scalar μν: CORRECT.** Hence universality is demanded by condition 1, not derived.
- **Freezing: CORRECT**, known as the problem of time.

## 7. What is known
- Section 4 is exactly Einstein's static theory of March 1912: with c = w², my check gives cΔc − ½|∇c|² = κc²h_m.
- Gauged clock shifts are known in substance: Kaluza-type reduction along time, and gauge theories of time translation. From memory; no source in `lib/` was found or searched for beyond the packet.
- **Possibly new:** the combination of strict local constraint, positive energy and run. Moderate importance: a clean compatibility result, level 1. T5 fails, as the report says.

## Required changes
1. Restrict "exact condition" to strong preservation; state GR's weak form and composite D.
2. Remove "responding space is needed"; add the scalar counterexample.
3. Drop "counterexample to the first law"; add the maximum principle and the work term.
4. State the finite lifetime and the free function c(x) in the Answer.
5. Correct the M² sentence.
