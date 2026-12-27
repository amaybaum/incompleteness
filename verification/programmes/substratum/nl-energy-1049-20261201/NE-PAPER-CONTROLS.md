# NL-ENERGY paper controls

**Goal link (§A.47).** Decide for #1049 and #1217 whether the fixed nonlinear reversible candidate supplies an additive invariant meeting the physical-energy criteria and whether its dynamics and invariant select phase structure.

**CK-A · authority.** In #914 comment 7315988827, `amaybaum`, 2026-12-01 at 15:29 UTC, approved the bounded paper investigation beginning with Q2R and the reviewed controls and directed “Defer H-CIRC, XY-OR, Q4d and C1–C4.” The reviewed plan is draft 1.1 at `b7c60fa63b27b6fe279182de56088e4f37ad5735`. Its audit supplies corpus pin `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. Evidence reads below use `main` at `0503c587dce4b9e305e706bc292184d929751ea6`. The energy question for the rounded rule and candidate additions to EMERGENT-LIN remain separate under the owner decision. [Approval][approval] · [Reviewed plan][plan] · [Audit][audit] · [Independent review][review]

**CK-C · first-hand source reads.** Read ENERGY-INV's definitions and negative finite-range result, COMPLEX-CARRIER-1 Lemma 0, Theorem 1 and Propositions 3–5, COMPLEX-PHYS N-OE and its finite-carrier multiplicity argument, the H-B kernel statements, and unit C's sourcing verdicts. Their use is confined to the controls and the linear-lift interface comparison. [Energy criteria][einv-plan] · [Linear-rule result][einv] · [Carrier][carrier] · [Phase and energy][phase] · [H-B][hb] · [Null-mode sourcing][null]

The publicly readable Q2R model paper §2 defines the same two-slice spin rule and its cross-slice bond invariant with a different normalization. Herrmann's and Takesue's publisher abstracts establish the Ising simulation and thermodynamic context, and Vichniac's publication record establishes the bibliographic setting. The 1984 Pomeau title and DOI were identified, with the text unavailable through the publisher route. The older sources supply historical context. The Q2R arguments use the defining rule and direct proofs. For P-3, read Marsden–West's fixed-step treatment and extended discrete Noether theorem, including their explicit time-variation requirement. [Q2R model and invariant][q2r] · [Vichniac][vich] · [Pomeau][pom] · [Herrmann][herr] · [Takesue 1987][tak87] · [Takesue 1989][tak89] · [Discrete Noether][mw]

## CK-D · hand controls and deferred runs

Let `a,b` be the older and current spin slices in `{−1,+1}`, `S_i(b)=Σ_{j∼i} b_j`, and `w_i=a_i f_i(b)` with `f_i=−1` exactly when `S_i=0`. The neighbour sum uses the symmetric multiset in the plan. Write `E(a,b)=−Σ_i a_i S_i(b)`.

| Reviewed control | Paper observation | Gate status |
|---|---|---|
| K-D1 | In one dimension the number of minus neighbours is 0, 1 or 2. Its parity equals `[n_i=1]`, so Q2R₁ equals LIN at `q=2`, including repeated-neighbour periodizations. | PASS on the approved paper half. The circle member is deferred. |
| K-Q2R | `E(b,w)=−Σ_i w_i S_i(b)=E(a,b)` because the only sign changes have `S_i=0`. For the fixed broken rule `h(n)=[n=2]` on either `L=4` or `6` in three dimensions, set all `a_i=+1` and put the only two minuses of `b` at `±e_1`. The origin flips, and every flipping site contributes `+4` to `E(b,w)−E(a,b)` since `S_i=2`. Exact violation follows without enumerating centres. The intended Q2R rule itself can flip on those tori since three distinct minus neighbours can be placed at a centre. | Exact paper identity and countercontrol. The seeded `C1(a)` check required by the full reviewed control is NOT RUN. Its governed generated Q2R labels are withheld. |
| K-EINV | The landed reference excludes nontrivial real finite-range additive conserved totals for the full-phase-space exact linear member at `q=2,d=2,3`. Mod-2 charges are distinct. | Known answer read. The C1/C2 absence-certificate controls are NOT RUN. |
| K-CLIN | For one elliptic mode, `a=2cos θ` and `J_F=(F−cos θ)/sin θ`. Then `ω(J_F x,x)=E(x)/sin θ`. The ellipse area is `π E/sin θ`, giving `I=E/(2 sin θ)` and principal-flow `H=θI`. On an even-multiplicity resolved frequency space, two anticommuting complex-linear unitary square roots of `−1` can be taken in Pauli pairs. Both `F` and the principal flow are complex scalars there, so the same flow and positive energy survive that quaternionic description. At a parabolic endpoint a commuting `J` preserves the isotropic eigenspace and fails taming there. | PASS on the traced linear control. It returns the tamed `J_F` on the elliptic sector, leaves the quaternionic alternative open for the stated multiplicities, and gives no tamed `J` on the null blocks. |
| K-HB | The kernel conserves mass and both momentum components on the invariant graph sector `Γ`. It provides a counterexample for mass off `Γ`. The unit-speed particle convention makes the kinetic expression proportional to mass. | PASS as a number-type and sector control. |
| K-RELABEL | For a bijection `P` of the site alphabet, applying `P` on both slices gives `F_P=PFP^{-1}` with `P` understood componentwise. The conserved totals are transported by `Q\circ P^{-1}`. | PASS as a representation control, wherever such a non-affine bijection exists. |

The later result record separates hand-proved statements from the full plan's verdict labels. The latter require the reviewed gates for their scope. All seeded runs, certificates, shell censuses and gated circle-member checks remain deferred.

[approval]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7315988827
[plan]: https://github.com/amaybaum/incompleteness/blob/b7c60fa63b27b6fe279182de56088e4f37ad5735/verification/programmes/substratum/nl-energy-1049-20261201/NE-PLAN.md#L298-L347
[audit]: https://github.com/amaybaum/incompleteness/blob/b7c60fa63b27b6fe279182de56088e4f37ad5735/verification/programmes/substratum/nl-energy-1049-20261201/NE-AUDIT.md#L1-L18
[review]: https://github.com/amaybaum/incompleteness/blob/b7c60fa63b27b6fe279182de56088e4f37ad5735/verification/programmes/substratum/nl-energy-1049-20261201/NE-REVIEW.md#L176-L231
[einv-plan]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/gravity/energy-inv-873-20261130/PLAN.md#L69-L78
[einv]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/gravity/energy-inv-873-20261130/VERDICT-S5.md#L33-L58
[carrier]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L50-L129
[phase]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/REPORT.md#L299-L309
[hb]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/lean-mathlib/OIBridge/HexLatticeGas.lean#L690-L730
[null]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/verification/programmes/substratum/hzm-energy-sourcing-20261126/REPORT-r3.md#L424-L491
[q2r]: https://arxiv.org/abs/1903.11761
[vich]: https://doi.org/10.1016/0167-2789(84)90253-7
[pom]: https://doi.org/10.1088/0305-4470/17/8/004
[herr]: https://link.springer.com/article/10.1007/BF01033083
[tak87]: https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.59.2499
[tak89]: https://link.springer.com/article/10.1007/BF01044442
[mw]: https://www.cds.caltech.edu/~marsden/bib/2001/09-MaWe2001/MaWe2001.pdf#page=120
