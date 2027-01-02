# Evidence index

"Lean" means a theorem in `lean/`, given as file name and theorem name. Paths are relative to `evidence/`. All statements hold in two or more space dimensions unless stated otherwise. "Even count" means that all states count equally.

## Decision round

| Claim | Source | Check | Lean |
|---|---|---|---|
| Basic rule, even count: the contents of two boxes of width W are independent after 1.5 W ticks | first round's theorem 4.13 | critic `decision/K2` | `BasicRuleIndependence.theorem1`, `theorem1_any_start` |
| Two permanent observers at least 7 W apart share nothing | `decision/S2` (6 W on paper) | `decision/K2` | `TwoObservers.two_records` |
| Linear laws, even count: without sliding patterns, local readings become independent | `decision/S3`, `decision/L` | `decision/K3` | `LinearLawsSlide.eventually_independent`, `independent_iff_no_slide`, `velocities_finite` |
| The basic rule spreads every finite pattern for ever | `decision/S1` | `decision/K1` | `SpreadsForever.spreads` |
| Independent random starts tend to the even count in each fixed window | `decision/S1` | `decision/K1` | `RandomStarts.mean_to_zero`, `window_to_even` |
| Many readings; large averages | `decision/S2` | `decision/K2` | none |
| No exact wave rule for quantities with finitely many values; no correction by bounded local terms | `decision/S3` | `decision/K3` | none |
| A non-linear law with very weakly fading sound | `decision/S3` | `decision/K3`, separate program | none |

## Follow-up round

| Claim | Source | Check | Lean |
|---|---|---|---|
| No listed OI principle demands weak fading | `follow-up/F1` | `follow-up/KF1` | none |
| Condition on the average flow of waves that beat sound | `follow-up/F2` | `follow-up/KF2`. Its stronger version, for all waves that beat sound, is unchecked | none |
| Angle law: one-to-one, exact energy, never negative, exact momentum | `follow-up/F3` | `follow-up/KF3` | `AngleLaw.stepE`, `W_step`, `E_step`, `E_nonneg`, `P_step` |
| Angle law: calm states are stationary | `follow-up/F3` | `follow-up/KF3` | `AngleLawMeasure`: `step_preserves_haar`, `gibbs_stationary` |
| Boost symmetry, exact form and counterexample | `follow-up/L` | machine check | `AngleLaw.boost_iff`, `boost_fails` |
| Waves of the angle law: speed and fading | `follow-up/F3` | `follow-up/KF3`, separate program | none |
| Finite laws without registers: the smallest disturbance never moves | `follow-up/F3`; many cells at once: `follow-up/KF3` | `follow-up/KF3`; the coordinator | `FiniteFreeze.freezes`, `net_freezes` (cell-by-cell laws only) |
| Finite laws with registers: exact energy; exact momentum impossible | `follow-up/F4`, `follow-up/KF3` | `follow-up/KF4` | none |
| The finite law with long-lived waves is linear apart from rounding | `follow-up/KF4` | critic's own finding, not checked further | none |
