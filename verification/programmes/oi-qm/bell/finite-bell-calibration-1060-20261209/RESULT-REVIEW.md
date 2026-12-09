# Independent result review — finite Bell calibration

**Verdict — ACCEPT.** The result establishes the accepted conditional Bell-set bound across a complete finite measurement menu.

| Reviewed artifact | SHA-256 |
| --- | --- |
| [Accepted plan](PLAN.md) | `2a96b5bd27aaf5d56a0118447351306c50113186b7bd5b1332d5d920dd32a110` |
| [Lean source](FiniteBellCalibration.lean) | `fd771b0edf011ea9b0e8c5cb9d36a623497ca3cbd868027549a28568af4598a7` |
| [Result](RESULT.md) | `f4a7e62855b2a1308ec8e47fc06e650724351aa6f5ffbaee25dfd61e8d8c693b` |
| [Pinned Lean evidence](LEAN-CHECK.txt) | `323c1d6d7b386e792cf4963a97a25e6d7a5cb3e2d06d67d10097c0474ddaeff2` |

- **Calibration and positivity.** The proof uses signed convex hull coverage by the actual centered binary-effect contrasts and positivity on every calibrated cross-wing pair under the same bilinear table. Positive rescaling and bilinearity extend this to the two contracted local effect spaces, including zero-center effects. The contractions fix the unit, so the contracted table is a normalized point of the COMP-1 maximal body. [Lean source](FiniteBellCalibration.lean#L118)
- **Quantum comparison.** The Pauli trace identity has the requisite local normalization \(E=cI+w\cdot\sigma\). The eigenvalues \(c\pm\lVert w\rVert\), positivity under scaling of product effects and the unit identity give a trace-one operator positive on positive products. The published bipartite representation provides a shared state and local POVM families for all settings. Its singular case retains a common limiting representation because the complete finite list of POVMs and the state live in fixed compact spaces. Lean makes this representation an explicit external hypothesis. [Lean source](FiniteBellCalibration.lean#L299) · [Published representation](https://arxiv.org/pdf/0910.3952#page=3)
- **Uniform bound.** The common weight \(w=r_A r_B\) comes from expanding the two local contractions applied to the shared original table. The resulting \(Q_{xy}=wP_{xy}+R_{xy}\) has \(R_{xy}\ge0\) of mass \(1-w\). The complete effect sums give consistent marginals, and \(d_{\mathrm{TV}}(P_{xy},Q_{xy})\le 1-w\) holds for every setting pair with failure and stop outcomes included. [Lean source](FiniteBellCalibration.lean#L209)
- **Controls and scope.** The classical product control stays product and the singlet comparison uses the same state with contracted local POVMs. The PR threshold \(r_A r_B>1/\sqrt2\) follows for the centered binary CHSH contrasts, where both local contractions scale the correlators. The archived heralded PR comparison retains its original conditioning and physical qualifications. Finite coverage gives a distance certificate. Sourcing the shared preparation law, actual contrast calibration and complete physical records remains open. **Physical measurement sourcing remains NOT PASSED.** [Result and controls](RESULT.md#uniform-bound-and-controls)

The pinned Lean check exited successfully. The axiom report lists `propext`, `Classical.choice` and `Quot.sound` for the reported declarations. This review used the recorded kernel evidence and checked the external representation seam against the published proof. [Pinned Lean evidence](LEAN-CHECK.txt) · [Published representation](https://arxiv.org/pdf/0910.3952#page=3)
