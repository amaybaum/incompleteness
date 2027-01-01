# D · What remains after one cell is read?

**OE-WP2-20270101-01 v1 · independent first return · research only**

The trace law and four sharp questions per cell determine every entry of the other system's unnormalized state. The same calculation extends to entangled spectators and identifies exactly what to compare on actual reference slices. It leaves a measurable ambiguity if the read cell returns. A repeatable basis result with positive output would remove that ambiguity for rank-one selectors. No ring realization, universal menu or programme acceptance follows.

**Evidence status.** Lean 4.33.0 checks the finite algebra in [Remote.lean](Remote.lean), including the spanning calculation and slice transfer. It uses a small interface with explicit sums and scalar laws. No Mathlib or OIBridge dependency was compiled here. The specialization from the pinned reconstruction, and the cross-file implication about Kraus soundness, are paper arguments checked against the signatures. The ideal laboratory example assumes physical access. A formal description of a test is distinct from its installation.

## Fixed reconstruction and order

Use one `W : World` with its finite-dimensional real spaces, spanning normalized compact convex bodies, unit functionals, bilinear products, linear readings and complements, conditioning, joint readings and regrouping. Require the following inputs together.

* `Z : W.Labels` identifies systems bijectively with bracketed cell trees. It supplies coherent relabellings preserving membership and the product, reading and conditioning identities, including `rel_val`.
* `H : Common W Z` supplies exact sharp questions with unique yes and no states, unlinked sharp cells on either side and a reversible coherent record per sharp question with a perfect sharp start and question preservation. A blank start is a conclusion elsewhere.
* `hs : StrongLink Z H.X` gives one such contact and sharp input whose joint single-cell readings exclude every mixture of product preparations. `h3 : ThreeEven H.X` gives three sharp states with every off-diagonal question probability strictly within 1/4 of 1/2.
* `h : CountAlike W Z` separates normalized states by all single-cell families after `Doing` words. These words allow relabellings, coherent contacts, one-cell changes, their indicated extensions, fresh cells and composition. This quantifier does not install the words. Alternatively require `NoCovert Z H.X` for every coherent family of blank-start records. Every list of their turns whose product is identity on the free cell must have identity product on every linked extension.

Use `two_facts_rules H hs h3 h` with `notes_of_two_facts H hs h3 h`, or the paired `two_facts_covert` and `notes_covert`. Unpack **one** `AreBits H.X` into ρ and eff simultaneously for every row length. `Notes` separates arbitrary composite vectors by local joint readings. The following matrix argument uses a finite spanning subfamily from these same witnesses. It does not treat `Notes` as separation of arbitrary candidate complex matrices.

Fix retained cells in order S then passive R (if present), followed by read cell B. Write A = SR. For a tree t with m leaves, order them left to right, map its leaves to the right-associated row with this order, apply `Z.rel`, then ρ(m−1). Use the very same index conversion for every product and later record. A row index is a bit function on Fin m. Split its leading retained positions and last position to get (i,a), with i the retained bit string. In particular `W.chain (n+1)` is definitionally `W.comp W.cell (W.chain n)`. A right append to a general retained row requires transport. For two cells the row is already in the required order.

On a leaf use the bijection from length-one bit strings to the bit. The Born clause on `jr` is on the full linear space. Recursion of `jr` and `Tree.fam`, `rel_val`, and the entry product in `ten` give the Born pairing against each product test in this order. A permutation σ carrying old positions to new ones transports the matrix by the same basis permutation on both indices. Indeed, the pullback of every new test has old component r(σ i), and the separating family below proves equality. No later independent basis choice or transpose is possible with these tests fixed.

## Paper specialization and independent derivation

The real linear image of ρ is the Hermitians. One inclusion follows by spanning with states, the reverse by spectral decomposition and the exact density image. Trace equals the unit by agreement on the spanning normalized states. For a qubit the relative boundary of the trace-one positive body consists precisely of rank-one projectors. The injective finite-dimensional linear identification and its inverse onto the image preserve relative boundary. Thus each such projector occurs as a sharp state and, by the last `AreBits` clause, as that state's question with the same matrix. In particular take Z+, Z−, X+, Y+ with Y+ ket (1,i)/√2.

Let H = (Z+ + Z−)/2. The off-diagonal matrix units are (X+ − H) ± i(Y+ − H), plus giving entry 01. The two Z projectors supply the diagonal units. Tensor expansion gives all matrix units on A. Against Eⱼᵢ the bilinear pairing tr(DE) reads Dᵢⱼ. This proves separation even for a candidate whose Hermiticity has yet to be proved. Complex linear combinations are diagnostic arithmetic only. For physical preparations, the product projectors already give a real basis of Hermitians by real independence and dimension. The factorization of independent preparations follows by `val_joint` and `condR_prod` on the spanning tests, giving ρ(x ⊗ y) = ρ(x) ⊗ ρ(y) in the declared order.

Let D be the transported joint matrix for z, F = eff(f) and E any retained product probe. Put C = ρ_A(condR f z). Then

~~~text
tr(C E) = val(e, condR f z) = val(joint e f, z) = tr[D (E ⊗ F)]
        = Σᵢⱼ Eⱼᵢ Σₐᵦ Fₐᵦ D₍ᵢ,ᵦ₎₍ⱼ,ₐ₎.
~~~

Hence Cᵢⱼ = Σₐᵦ Fₐᵦ D₍ᵢ,ᵦ₎₍ⱼ,ₐ₎, precisely Tr_B[(I_A ⊗ F)D]. This identifies the **other** system, including all retained correlations. Every retained joint reading, even one outside the chosen product tests, now agrees because ρ_A is injective. More generally, any existing group reading is real linear on Hermitians, hence represented by a unique Hermitian matrix by trace duality. Positivity on all pure inputs and of the complement bounds it between 0 and I. For a grouped read side, check the contraction on independent inputs using `condR_prod`, then extend by the real product basis. This verifies the relevant conditioning argument of #2089 §1. Its universality claims require separate access hypotheses.

The complement has matrix I − F by `val_compl`, trace as unit and the spanning input projectors. The trivial reading likewise has I. Consequently the two outputs sum to Tr_B D as also required by `condR_compl`. Their traces add to tr D. For branch f the mass is tr[D(I ⊗ F)] = u_A(condR f z). For normalized z, `condR_mem` writes the output as p times an allowed normalized state with p ≥ 0. Its trace forces this coefficient to be the mass. Extend by positive scaling to subnormalized trials, and by convexity to their mixtures. At zero the entire branch vanishes. At positive mass normalize once, so every conditional probe is the joint weight divided by that mass. The posterior is in the abstract state body. A narrower reachable laboratory class still needs closure.

`Setting.born` proves the Born clause used by `six_principles`. `Setting.R_marg` uses `condL (one _)`, summing diagonal blocks in the leading bit by `Fin.cons`. It gives a useful unconditioned check after relabelling. It cannot select f or treat a final cell directly. `Setting.eff_compl` is available for a concrete setting. For arbitrary existential witnesses the duality argument above avoids silently choosing a second setting.

## What Lean actually checks

| Result in Remote.lean | Inputs and conclusion |
|---|---|
| `dual`, `separate`, `frame_four`, `frame_product` | Derive the contraction pairing by exchanging finite sums. Derive separation from a span of matrix units and prove this span for the four effects and their products. Use h=1/2, n=−1, t=i. |
| `Row.condition`, `Row.branches`, `Row.substitute` | The same row maps, two Born equations and joint reading identity give the retained matrix, the complementary branch law given the effect sum, and equality of each retained matrix for equal joint matrices. |
| `effect_sum`, `mass`, `total_mass`, `cone_zero` | Complementary probabilities on spanning inputs imply effect sum I. Compute trace and total. Zero trace with a normalized cone witness gives the zero matrix. |
| `slices`, `evolved_slices`, `from_slices`, `transfer` | Commute reads through the last-factor exchange and prove that matching a spanning set of reference slices fixes the entire joint output, with stated motion. |
| `local_on_products`, `reset` | Additional output support suffices on product inputs. Resetting to any other pointer has the same remote reduction. |

**Uncompiled adapter.** `Row` expects functions on product indices and explicit list sums. The first unmatched types in a direct application are the `World` state of a bracketed composite versus the domain of ρ on a row, and bit-string matrices versus functions on paired indices. Instantiate Scalars with the complex field, enumerate each finite index once, identify Bool with Fin 2, cast real probabilities, transport by the leaf equivalences just described and expand trace and `ten` into the list sums. Supply the four sharp questions from boundary preservation, their tensor frames, the complementary probability law and cone witness. `Row` has no positivity, topology, apparatus or matrix-library axioms hidden in it. The standalone result does not certify this adapter in Lean.

## Reference slices and a real branch

Let C_F denote the contraction above. For D in ((S,R),B) order write M for the exchange to ((S,B),R), acting on both indices. A spectator effect G can be read before or after the destructive B read at the level of these weights,

~~~text
C_G(C_F(D)) = C_F(C_G(MD)).
~~~

For autonomous spectator motion V acting on the input and effect pullback V*, require C_G(MVD) = C_{V*G}(MD) at the chosen clock. For example, for an isolated unitary U the pullback is U†GU, and in the ideal example V and V* are identity. If returns interact, include them in the device and recheck the premise. For a represented actual branch Y the comparison is

~~~text
for each frame G on R,  C_G(Y) = C_F(C_{V*G}(MD)).
~~~

Each matrix equality can be tested on the system frame with **unnormalized** joint weights. In this case `transfer` gives Y = C_F(VD). In particular a microscopic implementation of the common update K must supply the mass and all weights of Y for that exact preparation, installation, command, result, reference and time. For direct identification with the Cells procedure this means the delivered branch obeys `val_joint` with the transported inputs. The identity between abstract coordinates alone does not establish this premise for K. Neither physical calibration, availability, equal legal menus nor an unchanged next interface is obtained from a trace formula.

## A stipulated finite comparison and attempted falsifications

The original protocol in [PLAN.md](PLAN.md) tests right conditioning. [EXTENSION.md](EXTENSION.md) separately specifies a synthetic source and two challenges after the initial algebra and before running the numerical checks. No route from the binary ring to this model is assumed.

**D0.** Three cells S,R,B in that order. A trial begins with one permitted direct preparation from the four in the table below, or a fair independent accept gate before the same preparation. Record rejection and stop on that arm. Preparation selection for these source variants is by a pre-cut mechanism whose settings are unavailable after the cut. Direct starts use the same ticks as the gated version by idle padding. Both accepted starts present a ready flag, a common reset controller, fixed resources, no clock offset and no path to the source latch. The source also places its chosen bit h in a sealed physical memory, independent of the delivered state, and removes the temporary setting from the accessible controller. A freely available record of this choice would invalidate the example. The microscopic state is the latch and the delivered preparation with its clock and flag. The latch is static, each binary axis read obeys the given Born and remote update law, and R otherwise idles. There is no uncontrolled return.

At the cut keep mass, accessible flag, clock, controller and 64 joint weights of the predeclared product frame. For calibration, on fresh repetitions select each axis locally and count all binary outcomes. The legal continuation chooses a Z, X or Y reading on B for one tick, then in one further tick simultaneous axes on S and R selected by that outcome, recording everything. No further resources, loss, delay or timeout occur under these assumptions. Failure and timeout have zero weight except the explicitly registered preparation rejection with probability 1/2 on gated trials. The sharp negative X and Y outcomes follow by complementation. The terminal controller may keep or group the records.

* Direct |000⟩ with h=0 versus h=1 differs on the microscopic event h=1, probabilities 0 and 1, while all coordinates match. Direct |001⟩ changes the B=1 rate from 0 to 1. Reading or returning the latch breaks the first match with rates 0 and 1. If this return is allowed, preserving its joint data repairs that omission. The example proves loss of this one independent distinction only.
* In the direct and gated comparison the accepted |000⟩ conditionals agree but the success masses are 1 and 1/2. Keep both branches. Equal joint frame descriptions imply equal averaged joint matrices by `separate`. Menus depend only on the common stage, flag, settings and resources. Apply `Row.substitute` at each choice and the terminal Born equation per branch. This proves equality of the complete finite record law for every allowed adaptive choice in this device. The positive reachable class here expressly includes all states delivered by the installed branches, and closure follows by appending a legal outcome to its actual prefix. The frame is injective on the represented density, so a Cells vector alone exhibits no information loss.

**Exact controls.** [controls.py](controls.py) uses scaled Gaussian integers and rational probabilities. It compares contraction to independent flat trace sums for 864 joint weights, four inputs times 27 settings times eight outcomes. The last two inputs have fixed S=0 with RB equal to Φ+ = (00+11)/√2 or Ψ+ = (01+10)/√2.

| Probe and attack | Weights on all incidents |
|---|---|
| B=1 on 001, compared with taking the first factor | 1 versus 0. On 000 the B=1 matrix vanishes. |
| Y+ on B and R of Φ+, compared with transposing the read effect | 0 versus 1/2. Conjugating that one projector reverses the sorted correlation. |
| R=0 and B=0 for Φ+ and Ψ+ | 1/2 versus 0 despite identical SB and R marginals. This one joint probe repairs the pairwise match. |
| D1, repeat B=1 after B=1 on 001 | 1 for retention versus 0 for a bit flip. |

**D1 and the first unmatched operational type.** `condR` lands in E(A). `FiniteOperationalTheory.readout n k` instead lands in complex matrices on A × Fin n, is complex linear, and is part of an available labelled family. `readout_local` requires the product law X ⊗ Y ↦ X ⊗ (Yₖₖ |k⟩⟨k|) for *all* complex matrices X,Y. For the basis read, both Kraus choices I ⊗ |k⟩⟨k| and I ⊗ |1−k⟩⟨k| give the same reduced block on every input after tracing B. Each pair is complete and CP. A repeat measurement distinguishes them as above. The code checks pointer insertion for either pointer location independently of the axis. The physical repeat counterexample uses Z.

A sufficient repair for this rank-one case is full output supported on the k block and correct remote reduction. Positivity plus certain repeat on all positive product inputs supplies support, since zero diagonal outside k forces every corresponding row and column to vanish by the PSD minors. At zero trace positivity gives zero output. For a complex-linear physical map, linear span then extends both equalities to all product matrices. `local_on_products` proves the required product formula from these extra hypotheses. With the library adapter and the required maps in hand, `mapSpectatorIndependent_iff_localLuders` would identify the selector. This calculation supplies neither an available family nor the full theory fields. A degenerate block leaves additional internal freedom.

## Conditional supplier and sign restriction

There is a separate source-level implication. For a finite decidable nonempty carrier A and `T : FiniteOperationalTheory A`, `h : DerivedOI T` includes reversible implementation locality, embedded observation, exchanges, quarter phases and read-write availability at all levels. The first component gives `h.implementationLocality`. Decompose it as ⟨class, generation, context stability, label invariance⟩. Generation identifies availability at each positive composite level with `InstAvail`. Its forward direction, CP, trace normalization and the PSD factorization theorem suffice for `KrausSoundExt`. The other two fields additionally serve parallel spectator availability. A source-level proof sketch in the namespaces of DenseInstrumentBridge follows. This snippet was **not compiled**.

~~~lean
example {A : Type} [Fintype A] [DecidableEq A] [Nonempty A]
    {T : FiniteOperationalTheory A} (h : DerivedOI T) : KrausSoundExt T := by
  obtain ⟨_, hg, _, _⟩ := h.implementationLocality
  exact krausSoundExt_of_implementationGenerated hg

example {T : FiniteOperationalTheory (Fin 2)} (h : DerivedOI T)
    (d : DenseUnitaryControl T) : DenseFiniteQM T := by
  obtain ⟨_, hg, _, _⟩ := h.implementationLocality
  exact denseFiniteQM_of_denseControl h d (krausSoundExt_of_implementationGenerated hg)
~~~

This excludes surplus non-Kraus families in `availExt` at positive levels under the stated closure. The nearby comment at DenseInstrumentBridge.lean 493–497 suggesting a surplus **under this closure** conflicts with the supplied predicates. Density alone has no exclusion direction. The implication does not assert soundness of an unconstrained bare menu or level zero, or identify the physical laboratory's entire menu with T.

For Fin 2, `qm_iff_derivedOI_pairFlowSourced` requires the closure and one sourced real flow with its conjugation available for every level and real time for exact finite endomorphic control. Dense unitary control instead asks for approximation up to global phase at every level in operator norm. With the closure, `krausDense_of_denseControl` approximates each finite Kraus family simultaneously across outcomes, with branch error ≤ ε‖X‖ on every matrix X. The preceding supplier discharges soundness for the dense conclusion. No error budget for a physical adaptive run is inferred. Cells give powers of two. A smaller logical subspace needs installed encoding, decoding, label and reference transport, controlled leakage and accounting of unused levels. Padding alone gives no availability or exclusions on every A × Fin n.

**D2.** `NonnegBounded` means every available one-outcome composite map preserves entrywise real nonnegativity on every such input matrix. A quarter phase creates an imaginary coherence from a positive real one, and the invariant survives operator-norm limits of unitary conjugations. `nonnegBounded_verdict` therefore rules out phases, dense unitary control and the closure on a logical Fin 2 theory satisfying this invariant. The frozen permutation theories have it. To transfer it, show at every logical level that every such map factors through entrywise-cone-preserving encoding, physical implementation and decoding, or prove the invariant directly. A coordinate inclusion and compression work if these give the entire logical menu. In contrast, in the code basis e₀ and (e₁−e₂)/√2 the physical permutation exchanging e₁,e₂ acts as logical diag(1,−1), sending the logical plus state's 01 entry to −1/2. Encoding this superposition requires signed resources. This is a counterexample to automatic transfer through an arbitrary subspace, without supplying access to that code. No such transfer to the actual ring encoding, or verification of its Cells or DerivedOI hypotheses, is available here.

## Reproduction, corrections and exposure

Run from this directory with Lean 4.33.0 and standard Python 3.

~~~sh
timeout 25s lean -j1 Remote.lean | diff -u axioms.txt -
timeout 15s python3 -I -B controls.py | diff -u controls.json -
~~~

Check both process statuses, for example with Bash pipefail. The final printed dependencies are subsets of `propext` and `Quot.sound`. Initial elaboration failed when rewriting a diagonal condition only once and when simplifying a partially applied tensor and ambiguous probe constructors. Simplifying both occurrences, unfolding the tensor, and spelling out the effect family fixed those failures. No failed proof placeholder remains. The attempted unconditioned marginal shortcut, measured-side implication, discarded correlations and general sign transfer fail for the reasons above.

Independent AI lead. Exposure was the assigned brief, public protocol, D inputs (including the separate public #1995 design review), and the six adjacent definitions listed in [adjacent.sha256](adjacent.sha256) at base 0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc. Source keys CELLS, NOTES, BASIC, BORN, MARG, READ, DERIVED, GEN, SOUND, PAIR, DENSE, CEILING use that base, FROM uses #2089 at 5f4f2856f33b39883ebae7c83616a6425119ca92. No private comparison or other lead's return was consulted. This first return is unreviewed.
