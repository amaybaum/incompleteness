# #1556 STRING-2 execution: checkpoint CP-2 (reading of DY2 before node C3 is decided)

## 0. Status

- **Stage.** Second execution checkpoint, under plan rev2.1 at `28ddb10e` and checkpoint CP-1 at `4d9c0a0d4478779099952e6dda3bfd27fe857b27`. Execution stopped inside node C3 (CM-8 step 1), before any C3 label, because the decision of R3-U₂-DY2 and the known answer of KS5(a) depend on a reading of PLAN D7 that the frozen text leaves open.
- **Why a checkpoint.** CP-1 §4 requires a checkpoint before a node is decided if a route must change. Here the route stays as it is; what must be fixed is the reading of the definition it applies. The coordinator's rule asks for a checkpoint wherever something is fixed before a later stage.
- **Computation.** None was run. All work below is hand evaluation.

## 1. The issue

**PLAN D7.** DY2 reads: "Some datum in the class is confined to a tube family (D4) for which, at some t and some position s along the axis whose transverse fibre meets Δ(t), |f_t(s) − f_0(s)| ≥ 2r + 1". RIGID is "no datum in the class has such a family". Read literally, the family, including its initial curve γ_0, is chosen freely for each datum.

**Consequence 1: DY2 can be met by a one-site shift.** Take a datum whose support at t = 0 lies in one transverse column x, and at some later T in column x + 1, at the same fibre. Choose f_0 = x − r, so that Δ(0) sits at the right edge of N_r(γ_0), and f_T = x + 1 + r. Then |f_T − f_0| = 2r + 1, and DY2 holds although the support has moved by one site.

**Consequence 2: KS5(a)'s known answer depends on the reading.** CP-1 reproduced KS5(a) with γ_0 equal to the axis of the box tube. Under that reading a supported fibre meets both N_r(γ_0) and N_r(γ_t), so the displacement is at most 2r and the datum is RIGID. Under the literal reading the family may start at the tube's edge instead. A U₂ box-tube datum whose support moves inside the box, from the column −r to the column +r, would then admit a family displaced by up to 4r. Theorem 2.2 confines the support to the box but does not exclude such motion inside it. So KS5(a)'s RIGID answer is established only under the box-axis reading. PLAN §5 states that any part of KS5 failing voids C3.

**Where the reading does not matter.**
- Q's line objects: W1, W2, and the plane-sector breathers below. Their support lies on fixed lines or in fixed columns of width at most 2 for all time.
- Any tube N_r(γ) that contains a supported point of the fixed line ℓ at fibre s has its axis at fibre s within r of ℓ. So the displacement at a supported fibre is at most 2r under every reading, and RIGID holds for these objects whichever reading is taken.
- KS12, the positive control, is unaffected: its family is the support's own row.

## 2. Proposed reading (for confirmation; no other change)

**Reading R-γ0.** In D7, the initial curve γ_0 of the family is the one stated with the datum in advance:
- the class definitions of CP-1 CM-3;
- the radius and "tube family stated with each datum" of CM-2;
- the box-tube axis for box-tube data, and the line for line data.

DY2 then asks for a family that starts at that γ_0. Under R-γ0:
- **(a)** KS5(a) holds as reproduced in CP-1;
- **(b)** DY2 implies that, at the supported fibre s, every point of Δ(T) lies outside N_r(γ_0). For any such point p, |p − f_0(s)| ≥ |f_T(s) − f_0(s)| − |p − f_T(s)| ≥ 2r + 1 − r = r + 1. So the support has left its stated initial tube there.
- **(c)** A residual weakness remains, disclosed and not repaired here. Under R-γ0 a datum whose stated support sits at the edge of N_r(γ_0) can meet DY2 by moving one site outward. Because γ_0 is stated in advance with each class (CM-3), this is a tuning question checked under SK3, not a free choice at evaluation time.

**If R-γ0 is not confirmed.** Under the literal reading:
- KS5(a)'s known answer is not established, and PLAN §5 voids C3;
- R3-U₂-DY2 is UNDETERMINED;
- DY2 is satisfiable by a one-site shift, so a NATIVE-STRING label could rest on it. The skepticism pass would then have to catch it (SK2, SK3), and the report would state this.

## 3. Work done in node C3 up to the stop (provisional; final labels in the report)

All of the following is by hand, at r = 1 and on background c = 2^15 (CM-1, CM-2), unless stated.

| Item | Result so far | Basis |
|---|---|---|
| ST1, C3-Q-W1 | Holds for all time: (u_6, u_7) is (u_0, u_1) translated by +2, all values in {−1, 0, 1} | CP-1 KS5(b), with Lemmas 2.1 and 2.2 by hand |
| ST1, C3-Q-W2f | Holds for all time: frozen, period 4 | CP-1 KS5(c) |
| ST1, C3-Q-W2s without signal | Holds for all time: every line sum is 0, so u_{τ+2} = −u_τ | By hand |
| ST1, C3-Q-W2s with UNIV-1's signal | Holds for all time | See below |
| SL | W1 fails SL at the steps τ ≡ 1, 4 (mod 6), where Δ(t) is the signal alone or empty. W2s without signal passes at r = 1 (gaps of 2 ≤ 3). W2s with signal fails at r = 1, since its active sublattice at τ = 2 has the zeros at 1 and 3 and a gap of 6 > 3 | By hand |
| DY1 | W1 with signal: yes (2 sites per 6 ticks). W2s with signal: yes (speed 1/3). W2 without signal, and W2f: no (frozen) | By hand |
| ST2, W2s without signal | One-unit change of a line site, +1 → 0 at site 2 of the current slice: every sum stays in {−1, 0, 1}, the site stays 0 at every active step, and the gap 0 → 4 of length 4 exceeds 2r + 1 = 3 for all time. **FRAGILE** (witness), r = 1. An off-line neighbour changed by +1 becomes a period-4 one-site oscillator and the line is unchanged: passes. A site at ℓ1-distance ≥ 3 changed by +1: a period-4 one-site oscillator, no interaction: passes. Two-unit diagnostic at a distant site: value 2 gives its neighbours sum 2 and G = 1, so it spreads at t = 1 (not followed further) | By hand |
| ST2, W1 | Distant one-unit perturbation: an isolated period-4 oscillator, passes. One-unit hole in the line background (−1 → 0 at one odd site), followed one period (to τ = 8): values stay in {−1, 0, 1}; a defect spreads along the line from the hole (sites at distance 2–3 by τ = 7–8). Not followed further: UNDETERMINED | By hand |
| Plane-sector lemma (R3-Q-DY2, step 1) | Holds: a configuration zero off an axis plane, ternary on it, stays zero off the plane while ternary, since an off-plane site has exactly one plane neighbour. On the plane, Q is the 2D rule G(sum of the 4 in-plane neighbours) − y(t−1) | By hand |
| Reduction (step 2) | For data uniform along an in-plane axis: y_{t+1}(k) = G(y_t(k−1) + y_t(k+1) + 2y_t(k)) − y_{t−1}(k) | By hand |
| Hand check (step 3) | See the list below. No translating pattern among the 15 listed data. Twelve are stationary breathers (period 4 or 6); three leave the ternary sector by step 4 | By hand |
| DY2, Q | No transversally moving datum found in the listed data. A search beyond them is computation C-2, not authorized: provisionally UNDETERMINED. The W1/W2 line objects and the plane breathers are RIGID under every reading (§1) | By hand |
| R3-U₂-DY2 | Not decided: it depends on the reading (§1, §2) | — |

**C3-Q-W2s with UNIV-1's signal, reproduced by hand.**
- Data relative to the W2 background (UNIV-1's window with o = 0): the previous slice has −1 instead of +1 at site 3; the current slice has −1 instead of +1 at site 2.
- By hand over τ = 2, 3, 4: (u_3, u_4) = −shift_{−1}(u_0, u_1), with every value in {−1, 0, 1}.
- G is odd and the rule is translation-invariant, so the signal moves by −1 every 3 steps for all time.

**List used in step 3.**
- Fixed before any evaluation, by a rule: for each width-≤ 3 pattern P ∈ {δ_0, δ_0 + δ_1, δ_0 − δ_1, δ_0 + δ_1 + δ_2, δ_0 − δ_1 + δ_2}, the data (P, shift_1 P), (P, −shift_1 P) and (0, P). That is 15 data.
- By the oddness of G, the data with −P need no separate evaluation. By reflection, shift_{−1} gives mirror images.

| Data | Outcome |
|---|---|
| (δ_0, δ_1) | leaves ternary at step 4 |
| (δ_0, −δ_1) | period 6, stationary |
| (δ_0 + δ_1, δ_1 + δ_2) | period 6, stationary |
| (δ_0 + δ_1, −(δ_1 + δ_2)) | leaves at step 2 |
| (δ_0 − δ_1, δ_1 − δ_2) | period 4, stationary |
| (δ_0 − δ_1, −(δ_1 − δ_2)) | period 4, stationary |
| (δ_0 + δ_1 + δ_2, shifted) | period 6, stationary |
| (δ_0 + δ_1 + δ_2, −shifted) | leaves at step 2 |
| (δ_0 − δ_1 + δ_2, shifted) | period 4, stationary |
| (δ_0 − δ_1 + δ_2, −shifted) | period 4, stationary |
| (0, P) for all five P | period 6 (δ_0, δ_0 + δ_1, δ_0 + δ_1 + δ_2) or period 4 (δ_0 − δ_1, δ_0 − δ_1 + δ_2), stationary |

**A further family of confined lines, recorded and not yet labelled.** A stationary breather of the reduced rule is, in Q at c = 2^15, an infinite axis line or ribbon in a plane, uniform along that line and confined for all time. Example: (δ_0 − δ_1, δ_1 − δ_2), period 4. It is nonzero at every step and has width ≤ 3 across the line, so SL holds at r = 1. ST1 holds by the periodic orbit and the plane-sector lemma. It has no content moving along the line (NO-DY1) and is RIGID.

## 4. Deviations disclosed (in addition to CP-1 DV-1 to DV-4)

- **DV-5.** The step-3 list was fixed by the rule in §3 at execution time, after CP-1 (which fixed only "at most 20 explicitly listed ternary data of width ≤ 3") and before any of its data was evaluated.
- **DV-6.** The defect of §1 is in PLAN D7 as frozen and in the derivation of CP-1's KS5(a). It is reported here rather than repaired. No reading is applied before confirmation.

## 5. Requested

Confirmation of reading R-γ0 (§2), or an instruction to proceed under the literal reading with the consequences stated in §2. After confirmation, execution completes C3 under the confirmed reading and continues with N-MOVE, C2, C1 at L2 and C4 (CM-8).
