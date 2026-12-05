# Lane 3 — Reciprocal contact and action-limited directional access

**Goal link (§A.47).** Under #914, decide which form of directional access one classical contact can support. Strict hidden autonomy on a complete connected split-symplectic product forces the sampled carrier map to split. The declared pointer pulse has reciprocal back-action and gives identical hidden trajectories across its two matched pointer-shift commands. [Accepted plan][plan] · [Owner authorization][owner] · [Coupling audit][audit]

## Complete symplectic product

Let the complete carrier be \(\Gamma_V\times\Gamma_H\) with finite-dimensional connected open phase-space factors and smooth nondegenerate split symplectic form \(\Omega=\pi_V^*\omega_V+\pi_H^*\omega_H\). Suppose a smooth symplectic endpoint has the triangular form

\[
F(v,h)=(f_h(v),g(h)).
\]

At a point set \(A=D_v f_h\) and \(B=D_h f_h\). Applying \(F^*\Omega=\Omega\) to two visible tangent vectors gives \(\omega_V(Au,Au')=\omega_V(u,u')\), with forms evaluated at their respective base points. Nondegeneracy makes \(A\) injective, and the equal visible dimensions make it surjective. The mixed visible and hidden pairing gives

\[
0=\Omega(DF(u,0),DF(0,w))=\omega_V(Au,Bw).
\]

As \(Au\) spans the visible tangent space, nondegeneracy gives \(Bw=0\) for every \(w\). For fixed \(v\), the map \(h\mapsto f_h(v)\) is then locally constant and hence constant on connected \(\Gamma_H\). Thus \(F(v,h)=(f(v),g(h))\) on the complete product. The equation on two hidden tangents also gives \(g^*\omega_H=\omega_H\). The obstruction concerns dependence of the visible carrier on \(h\) at fixed \(v\). Preparation correlations can still affect records conditioned on different inputs. [Product and preparation scope][main]

This applies at a common sampled endpoint of a Hamiltonian evolution. Indeed, a smooth time-dependent Hamiltonian flow preserves \(\Omega\) because its instantaneous vector field satisfies \(\mathcal L_{X_{K(t)}}\Omega=d(\iota_{X_{K(t)}}\Omega)=0\). If strict triangularity holds at every time cut, applying the endpoint argument at each cut gives a product flow throughout. An endpoint factorization alone leaves intermediate coupling open. The argument uses the full split tangent spaces and nondegeneracy. Restricted preparation supports, recorded projections and discrete reversible permutations have separate hypotheses. The finite #1727 Z/X benchmark retains its scope. [Autonomous discrete comparison][autonomous]

## The one scheduled pulse

Use \(\omega_V=dq_V\wedge dp_V\), \(\omega_H=dq_H\wedge dp_H\) and zero residual drift over \([0,T]\). Put

\[
K(t)=\kappa(t)q_Hp_V,\qquad
L(t)=\int_0^t\kappa(s)\,ds,\qquad L(T)=\Lambda\ne0.
\]

In Hamilton's equations the rates of \((q_V,p_V,q_H,p_H)\) are \((\kappa q_H,0,0,-\kappa p_V)\). In particular \(p_V\) and \(q_H\) are conserved over the pulse. Let \((q_*,p_*,Q_*,P_*)\) be the common complete carrier state before the command. The two active commands \(S_i\) send \(q_V\) to \(q_V+\delta_i\) with \(\delta_0\ne\delta_1\) and leave \(p_V,h\) fixed. Hold controller history, absolute clock, resource allowance and the scheduled pulse common. At time \(t\) measured from the common pulse start, their trajectories are

\[
(q_V,p_V,q_H,p_H)_i(t)
=\bigl(q_*+\delta_i+L(t)Q_*,\,p_*,\,Q_*,\,P_*-L(t)p_*\bigr).
\]

The full hidden pairs agree at all matched pulse times across \(S_0,S_1\). For \(p_*\ne0\) the hidden momentum changes by \(-\Lambda p_*\) in each arm at the post-pulse cut. The genuine reciprocal change is common to the two choices. The prepared slice \(p_*=0\) leaves the hidden pair fixed during the pulse. Over the full product the endpoint \(p_H(T)=P_*-\Lambda p_*\) varies with incoming visible momentum and the visible displacement varies with \(Q_*\). The map therefore lies outside the strict triangular hypothesis. On the fixed-\(p_*\) support, both commands share the restricted hidden update \(g_{t,p_*}(q_H,p_H)=(q_H,p_H-L(t)p_*)\), and the visible displacement still carries \(q_H\). [Approved contact][plan] · [Matched-intervention criterion][audit]

## Matched contrasts and complete records

Use one preparation, one command and one pulse, ending at the shared post-pulse cut before at most one terminal read. Keep the preparation and command fields, pulse timing and area, accessible controller and resource fields, and either the qualified bin or the recorded status. The table gives the comparisons of carrier endpoints before readout and the conditions for scoring the record. [Earlier record and contact limits][fixture]

| Comparison | Matched inputs and clock | Carrier result and scored record | Required qualification |
| --- | --- | --- | --- |
| Base \(S_0,S_1\) | Same complete incoming state and controller history before the declared command difference. Same pulse and pre-read cut. | The pointer difference is \(\delta_1-\delta_0\). Both hidden trajectories agree. Record the command and available pointer bin. | Verify active canonical shifts with conserved \(p_V\), unchanged incoming hidden pair through their ideal action, and the fixed pulse. |
| Hidden-coordinate preparation contrast | Fix command, \(v,p_H\) and clock. Compare \(q_H=Q_*\) with \(Q_*+\Delta Q\). | The pointer contrast is \(\Lambda\Delta Q\) at the common cut. Its finite-bin distinction is conditional on the resolution and tolerance. | Independently source the supplied joint preparation contrast and a resolving pointer read. Observer control of \(q_H\) requires separate evidence. |
| One momentum countercontrol | At matched complete state, clock and accounted ceiling, replace a base shift in the same initial slot with the canonical impulse \(p_V\mapsto p_V+\eta\), \(\eta\ne0\). Its ideal command fixes \(q_V,h\). | The difference from the replaced arm is \(\Delta p_H(T)=-\Lambda\eta\) with \(q_H(T)\) unchanged. A resolving \(p_H\) bin may replace the pointer bin in both arms. | Independently qualify the impulse and conjugate read. A resolved contrast witnesses this intervention's effect and leaves arbitrary independent hidden preparation open. |
| Stop, idle or failed record | The nominal stop or idle choice skips the read with the same commanded pulse clock. Keep any failed or unavailable operation on the record. | The carrier result holds for the prescribed pulse. Score skipped, unavailable or failed records as such. An admitted change of pulse or carrier before the cut calls for a separate causal check. | Validate the actual timing and delivery. Preserve any controller, reference or failure path that can change \(p_V\) or \(\kappa\) when checking the admitted menu. |

A calibrated conjugate read can expose a reciprocal displacement even when the allowed commands yield identical hidden trajectories. The impulse comparison instead varies an admitted intervention at matched incoming \(h\) and tests a resulting difference. An unread degree remains in the physical state, and observable hidden influence rules out complete causal disconnection over this contact. Equality of observed bins or averaged laws alone leaves the pointwise question open. [Access diagnoses and causal witness][audit]

## Physical status

The first missing condition is reproducible, independently calibrated joint preparation and a native timed contact realizing the matched incoming states, the two active shifts and the source contrast. Pulse and pointer calibration and the one replacement conjugate path require their stated evidence. The model fixes the pulse drive as a supplied schedule. If clock, drive or medium degrees participate dynamically, account for them in an enlarged physical boundary before applying the product verdict. This comparison ends at the common pre-read cut and the single scored terminal read. Physical measurement sourcing remains **NOT PASSED**. Purification retains its admission gates and QX-4a remains blocked. [Shared-fixture source limits][fixture] · [Approved bounded scope][plan]

[plan]: https://github.com/amaybaum/incompleteness/blob/8e0879133cc0b857eb56ff2e7bb48b780454e441/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/03-DIRECTIONAL-CONTACT.md#L1
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7348505583
[main]: https://github.com/amaybaum/incompleteness/blob/f58e6bab255c3798237b0e805223151499693545/papers/Main.md#L40-L92
[audit]: https://github.com/amaybaum/incompleteness/blob/62720f7e06acec0f519a553d31d7447d919d670f/verification/programmes/oi-qm/reconstruction/hidden-direction-914-20261202/1-COUPLING-AUDIT-RESULT.md#L5-L33
[fixture]: https://github.com/amaybaum/incompleteness/blob/5ae374b74b874f1a40a8eef067ad875c733a27f4/verification/programmes/oi-qm/reconstruction/organized-preparation-914-20261202/SYNTHESIS.md#L16-L24
[autonomous]: https://github.com/amaybaum/incompleteness/blob/62720f7e06acec0f519a553d31d7447d919d670f/verification/programmes/oi-qm/reconstruction/hidden-direction-914-20261202/3-ZX-WITHOUT-HIDDEN-WRITE-RESULT.md#L5-L12
