# OI-GAUGE-UNIFICATION (#1694), step S4: Standard Model gauge structure

## 0. Standing

- **Status.** WIP / UNVERIFIED. Paper-only, model-written. Result note of plan step S4
  (`GAUGE-PLAN.md`, revision 2, at `e708e850`, as amended by #1694 comments 7309633108 and 7310007289),
  executed on `GAUGE-S1.md` (reviewed), `GAUGE-S2.md` and `GAUGE-S3.md` (independently reviewed,
  corrections applied). It does not rely on any S3 conclusion beyond S3 Lemma 2.1 and the §3
  classification rows it restates from S1. Nothing here changes a manuscript statement or a status,
  adopts a premise, or is a premise of an established claim (AGENTS.md §A.46 item 7).
- **Authorization.** #1694 comment 7310007289 (`amaybaum`, 2026-12-01T11:42:01Z): "Proceed with S4
  under the existing authorization." The existing authorization is #1694 comment 7309074522
  (`amaybaum`, 2026-12-01T11:02:06Z). No computation, manuscript change, framework premise, commit,
  push or GitHub write.
- **Goal link (§A.47).** Serves #1694 (objective 4). S4 decides whether hidden-supported A6-cov
  transformations lie in Theorem 24(i)'s family, how visible-supported ones classify against S1's
  data, and which inputs of Theorem 5 are observer-level only. It does not decide S5.
- **Constraints.** The SM gauge group is not presupposed. No SM theorem is read as a substratum-level
  gauge statement. #1049: amplitude-scale gauge, affine versus linear selection and A5 are not
  assessed, and the Theorem 5 premise ledger (E4.3) is used as a reviewed record (R). E4.9 (A1-11
  forward local gauge algebra) is used as R and not redone. H-link, H-cust, the charged action and
  `O`-equivariance are named conditional inputs, carried into every conclusion that uses them; the
  complex structure on the carrier is #1217's premise.
- **Pin and notation.** As in `GAUGE-S1.md` §0. Kernel identifiers are in
  `OIBridge/BackgroundIndependence.lean` and `OIBridge/A6Instantiation.lean` unless named otherwise.
  A6 readings carry their suffixes (`A6-cov`, `A6-inv`, `A6-glob`, `A6-sd`) as the module requires.

## 1. Outcomes

| Question | Outcome | Layer |
| --- | --- | --- |
| Q4a | **Positive** on link-coupled second-order rules over a finite abelian alphabet with uniform hidden prior: an `A6-cov` transformation supported on hidden sites, with the link data transported, is a Theorem 24(i) instance, carrying `φ_M` to `φ_{gM}`. The image stays in the link-coupled class with A2, the read-site pattern, A4 (both senses) and `A6-cov`. It leaves the constant-coupling sub-class whenever `g` differs across a coupled pair. Under the `A6-inv` reading of "A6", class membership of the image is not established. | K (`a6cov_all`, `familyAt_hiddenConjugate`) with A steps |
| Q4b | Visible-supported `A6-cov` transformations with transported link data are L at every coordinate-labelled datum (S1 Lemma 7.1), and R at `D_I^rel` only by construction (K8: non-gem). Global commutant transformations (`A6-glob`, coupling unchanged) are Y: physical symmetries acting on states. | A |
| Q4c | No S1 morphism maps nontrivially to the stabilizer of Theorem 5 or to a local version of it acting on the observer-level carrier. The `U(6)`, the complex structure, the condensate `Σ`, H-link, H-cust and the charged action enter only at the observer level, as inputs. The substratum-level route to Theorem 5's group runs through physical symmetries (Y), not through redundancies (R). | A, K, R |

## 2. Setting

S1's realization class restricted to **link-coupled second-order rules**:
- sites `ι` (a finite periodic lattice for A4);
- alphabet `V` a finite additive group (`(ℤ/q)^K`; `K = 6` on the six-link carrier);
- a neighbourhood `N` and link coupling `M : ι → ι → (V →+ V)`, with `F_M = linkF N M`;
- dynamics the leap `λ_{F}(p, c) = (c, F c − p)` on `ι → V × V` (`Main:740` item (xiii); `SM:104`);
- uniform hidden prior.

An `A6-cov` transformation is `g : ι → AddAut V`, acting by `siteAct g` on both slots, with the link
coupling transported to `gaugeLink g M` (`g_i ∘ M_ij ∘ g_j^{-1}`). It is **supported on hidden sites**
when `g_i = id` for `i ∈ V`.

## 3. Q4a: hidden-supported `A6-cov` transformations and Theorem 24(i)

**Lemma 3.1 (conjugation).** *For every `g : ι → AddAut V`,
`siteAct g ∘ λ_{F_M} ∘ (siteAct g)^{-1} = λ_{F_{gaugeLink g M}}`.* K with an A step: `a6cov_all` gives
`F_{gaugeLink g M} ∘ siteAct g = siteAct g ∘ F_M`; additivity of each `g_i` carries the identity
through the leap, since `g(F(g^{-1}c) − g^{-1}p) = gF(g^{-1}c) − p`. (`leap_siteAct` is the special
case `gaugeLink g M = M`.)

**Proposition 3.2 (inclusion in Theorem 24(i)).** *Let `g` be supported on hidden sites. Then
`siteAct g = id_V × σ_g`, with `σ_g = ∏_{i ∈ H} g_i` a bijection of `C_H` that does not depend on the
visible configuration. By Lemma 3.1, `(S, φ_{gaugeLink g M}) = π(S, φ_M)π^{-1}` with `π = id_V × σ_g`.
This is Theorem 24(i)'s form, and the uniform hidden prior is invariant under `σ_g`. Hence
`(S, φ_M) ∼ (S, φ_{gaugeLink g M})` at `D^coh` for every `t`, and at every datum of S1 §8, row (i).*
Layer: K (`a6cov_all`; `familyAt_hiddenConjugate` with `W = P_{σ_g}`) and A (`siteAct g` factorizes;
prior invariance). Direction: inclusion of the hidden-supported `A6-cov` class in family (i); the
converse is not claimed, and is false: family (i) contains non-additive bijections of `C_H` and
bijections mixing hidden sites, which are not `siteAct` of any `g`.

The link data on visible–hidden links change, `M_ij ↦ M_ij ∘ g_j^{-1}` for `i ∈ V`, `j ∈ H`. That
change is part of the transported rule, and the conjugation formula accounts for it; no visible
readout is touched.

**Proposition 3.3 (the image's class).** *For `g` as above, the conjugate `φ_{gaugeLink g M}`:*
- *is a bijection (A2);*
- *reads the same sites (`gaugeLink g M i j = 0` iff `M i j = 0`, since each `g_i` is invertible), so
  the coupling graph, the degree bound (A3, item (ix)) and the nearest-neighbour reference graph (item
  (x)) are unchanged;*
- *satisfies A4's second sense (no explicit copy of a site's present value) iff `φ_M` does, since
  `i ∈ N i` is unchanged;*
- *satisfies A4's first sense up to gauge if `φ_M` commutes with a translation `τ`: then `φ_{gM}`
  commutes with `τ` up to the site-wise transformation `(τ g τ^{-1}) g^{-1}`, a gauge of the kind
  `Sub:98` admits;*
- *satisfies `A6-cov` (K: `a6cov_all`, every link-coupled rule);*
- *preserves A5 where `φ_M` satisfies it (compositions of additive maps).*
All by A, except `A6-cov` (K). So the image stays in the class of Structure Proposition 9.5
("finite substrata satisfying A2–A4 and A6") under the `A6-cov` reading of "A6". Under the `A6-inv`
reading the image's membership is not established: `A6-inv` is a property of a fixed coupling, and
`d4b_not_a6inv_of_nonconstant` (K) shows it fails for site-dependent transformations of a constant
coupling.

**Leaving the constant-coupling sub-class.** For `M_ij = M_0` constant and `g_i ≠ g_j` on a coupled
pair, `gaugeLink g M i j = g_i M_0 g_j^{-1}` differs from `M_0` when `M_0 = μ·id` with `μ` a unit
(A; cf. `d4b_symmetric_point`, K). A dynamics class fixed to the symmetric point `M = μ I_6` (`SM:336`)
is therefore not closed under these transformations. They relate the symmetric-point rule to
transported, non-constant-coupling rules with the same data.

**Q4a verdict: positive** on the stated class (link-coupled second-order rules, finite abelian
alphabet, uniform hidden prior, `g` hidden-supported), with the image in Proposition 9.5's class under
the `A6-cov` reading. No counterexample exists on this class (Proposition 3.2 is general). The
inclusion is a redundancy of S1's data (R), and its content is family (i) for a particular kind of
hidden bijection. It confers no gauge-field content: the link variable is transported data, and
`a6cov_all` imposes no condition on the rule (E4.4).

## 4. Q4b: visible-supported transformations

For `g` with `g_i ≠ id` at some `i ∈ V`, `siteAct g = σ_{g,V} × σ_{g,H}`, with `σ_{g,V} = ∏_{i ∈ V} g_i` a
bijection of the visible configurations (S3 Lemma 2.1: L in general, R in instances where the
conjugate has the same datum, which depends on `φ`; S3 §3 row `G_rel` (b)).

| Transformation | Coordinate `D_I` (`D^coh`, `D^pop`, `D^comb`, `D^pas`) | `D_I^rel` | K8 |
| --- | --- | --- | --- |
| `A6-cov`, link data transported (`φ_M ↦ φ_{gM}`) | L: the data transform by the visible relabelling `Ad_{P_{σ_{g,V}}}` (S1 Lemma 7.1); R only in instances where that leaves the data unchanged | R by construction | non-gem (L-quotient) |
| `A6-glob`: constant `g` in the commutant of `M`, coupling unchanged (`gφ_Mg^{-1} = φ_M`) | as a map of realizations, the identity on `φ`; as a map of states and preparations, Y (it commutes with the dynamics and moves the preparation) | — | — |
| `A6-inv` (fixed coupling, site-dependent `g` preserving `M` pointwise) | Y where it holds; it fails for nonconstant `g` at the symmetric point (K: `d4b_not_a6inv_of_nonconstant`) | — | — |

This classifies the transformations against S1's data only. Whether site-dependent internal
transformations, affine offsets or coordinate changes are admissible OI gauge transformations is
#1049's question, and is not assessed (`AddAut V` contains no affine offsets).

## 5. Q4c: Theorem 5's inputs and the S1 morphisms

**Proposition 5.1 (no nontrivial map to the observer-level stabilizer).** *Let `𝒪(x)` be any
observer-level object constructed from the visible data `D_I(x)`, such as the observer-level
six-component field on the observer's sites (SM Theorem 4), its custodial kinetic term, or a
condensate `Σ` read from it. Then every S1 morphism `f : x' → x` leaves `𝒪` unchanged, so it acts as
the identity on the stabilizer of `Σ` in `U(6)` and on any local version of it.* A: S1 morphisms
preserve `D_I` (S1 Lemma 4.1), as in S2 Proposition 4.1. Through the canonical dilation (S2
Proposition 4.2), S1 morphisms act on the hidden factor only; the observer-level carrier is
visible-site data, so no element of their image acts on it.
*Scope.* The proposition covers observer-level objects built from the data `D_I` and the canonical
dilation. It does not cover objects built from the rule itself: hidden-supported transformations
change the visible–hidden link data (`M_ij ↦ M_ij ∘ g_j^{-1}`, Proposition 3.2), so an observer-level
object read off the rule rather than the data is outside its statement.

**Proposition 5.2 (the inputs are observer-level).** Each input of Theorem 5 against the substratum:

| Input | Where it lives | Status | Source |
| --- | --- | --- | --- |
| `U(6)` | the complex lift `Fin 6 → ℂ` per site; `U(6) ⊂ AddAut(Fin 6 → ℂ)` | the complex carrier is not a finite substratum | K: `cx2_unitary_gaugeLink`, `cx3b_complex_not_A1` |
| complex structure | the lift's `⊗ℂ`, via H-link | #1217's premise | E4.2; T5 ledger (R) |
| H-link (one copy), H-cust | identification of the six components with links; custodial scalar kinetic term | named hypotheses (H-cust supplied at the symmetric point by Prop. 4b) | `SM:340`; E4.2 |
| `O`-equivariant `Σ`, distinct block values | condensate state at the observer level | conditional input | `SM:340` |
| link decomposition `T_1 ⊕ E ⊕ A_1` | representation of the cubic group on six links | K for projectors and dimensions | `LinkDecomposition.lean` (E4.1) |
| charged action, Proposition 14a/15a reduction to `S(U(3)×U(2))` or `P/ℤ_6` | observer-level matter action | specified input | `SM:579–597` (E4.6, E4.7) |
| "locally `U(6)` invariant" | — | no content at the `ℤ/q` level, where no `U(6)` acts; may refer to `A6-cov` | T5 ledger `REPORT-r3.md` §0, §2.7 (R) |

The substratum-level transformations that touch the observer's own carrier are the visible-supported
ones of §4: L with link transport, or Y as global symmetries. A finite-alphabet transformation that
acts on the six components (for example a component permutation implementing an element of the cubic
group `O` under H-link) commutes with an `O`-equivariant `Σ` once lifted to `ℂ^6` (A: equivariance
means `Σ` commutes with `O`'s representation), so it lies in `Stab(Σ) ⊇ O`. That lift uses H-link and
the complex structure. Applied at visible sites, such a transformation is Y (with the coupling unchanged)
or L (with transport), not R. Applied at hidden sites, it is R (Proposition 3.2) and does not act on
the observer-level carrier.

**Q4c verdict.** Negative for a map from S1 morphisms to the stabilizer of Theorem 5 or its local
version, on finite link-coupled realizations, for observer-level objects built from `D_I` and through
the canonical dilation: every such map is trivial (Proposition 5.1, with its scope). Input
ledger: `U(6)`, the complex structure, H-link, H-cust, `Σ` and the charged action are observer-level
inputs (Proposition 5.2). The local `U(6)` transformation law exists on the complex carrier as the
`A6-cov` identity (K: `cx2_unitary_gaugeLink`), outside S1's finite realization class, and imposes no
condition on the rule; the Wilson action is not derived (`SM:118`). Every statement here carries
H-link, H-cust, `O`-equivariance and the charged action where it mentions Theorem 5's group, and
none is a substratum-level gauge statement.

## 6. Controls and carried items

- **K1:** Proposition 3.2 is a family (i) instance at the coherent datum (K).
- **K7:** the `A6-cov` identity holds on every link-coupled rule and is not counted as a constraint
  satisfied (Proposition 3.3; Q4a verdict).
- **K2, K6:** hidden-supported `A6-cov` transformations are uniform across visible fibres (`siteAct`
  is site-wise), so they are (i), not (i′); with hidden preparations admitted they shrink to the
  stabilizers of the prepared hidden states (S1 §9).
- **K8:** applied to the `D_I^rel` row of §4 (non-gem).
- **From S1–S3:** the datum is stated per conclusion; S3 Lemma 2.1, with its qualification (L in
  general off the hidden-supported forms, R in instances where the conjugate has the same datum);
  S3 §3 rows `G_rel` (a) (hidden-supported, within-factor bijections included: R; Q4a) and
  `G_rel` (b) (within `V`: L, R only in instances; Q4b);
  the visible-relabelling row (L) is Q4b's starting point; the S2 functor `F_dil` gives no action on
  visible-site data.

## 7. Established, open, and for S5

**Established here (A, with K inputs; unreviewed):** Lemma 3.1, Propositions 3.2, 3.3, 5.1, the
§4 classification and the §5.2 ledger. **Open:** class membership of the image under the `A6-inv`
reading; any substratum-level source for the complex structure (#1217) or for H-link and H-cust;
the admissibility questions owned by #1049.

**For S5:**
1. The hidden-supported `A6-cov` class is contained in family (i) (R), an inclusion between two
   substratum-level freedoms at S1's datum. It has no SM-level content.
2. Theorem 5's group stands in a Y relation (stabilizer of a physical symmetry's condensate) at the
   observer level, not in an R or C relation to S1's morphisms. No descent map from S1's structure to
   the SM level is found (Proposition 5.1, a negative scoped to observer-level objects built from the
   data and to the canonical dilation).
3. The conditional inputs (H-link, H-cust, `O`-equivariance, the charged action, the complex
   structure) are carried into any S5 statement about the SM level.
