# B → D · From incident records to a retained matrix

**Compiled connection.** [Link.lean](Link.lean) imports the sealed Reachable and Remote modules. For C's filtered service H at phase i, a restricted one-photon model gives a unique unnormalized marker matrix on delivery. The proof permits an analyzer on timeout alone. Requiring it after every report would change H, since clicks retire the marker.

## The identifying implication

Fix reachable preparations p,q with `Joint.Matched`, a legal action u, a common outcome b and the same clock, public labels, controller and residual menu. Use order ((S,R),J) for retained system, spectator and read side. Let D be the calibrated input matrix, F the selector on J, V the free spectator motion, and V* its effect pullback. Write C for the contraction and M for the exchange of R and J on both indices. Require the slice transport C_G(MVD) = C_{V*G}(MD) on the chosen reference probes G.

1. Map every system and spectator test E,G to a declared weight coordinate. On p use a legal tree with command u and a final reply realizing that coordinate on the positive b posterior. Elsewhere allow other legal endings. `Joined.recover` uses `Realizes`, `Closed`, `Composition`, `Balance` and `Joint.undo` to identify the score of “b and that reply” with the raw update weight. A null branch must carry zero for that coordinate. No division occurs at zero.
2. The independent scalar calibration compares those incident scores with tr[(E ⊗ F) C_{V*G}(MD)]. Require the output Y on q to represent its raw coordinates by tr[(E ⊗ G)Y]. These are physical matching assumptions. For exact rational weights use their ordinary embedding in the scalar field. `Menu` and `Branch` transfer availability, mass and coordinate equality to q. If the equality is given directly, `fit_same` needs only `Joint.Same` of the updates. No reachability of the unnormalized update itself is presumed.
3. By `Remote.dual` and separation on S, the scalar equations give C_G(Y) = C_F(C_{V*G}(MD)). For a spanning reference family, `Survey.matched` uses `Remote.transfer` to give **Y = C_F(VD)**. For C's passive stored bit, `Survey.stored` uses diagonal reference selectors alone if both the evolved input and output are block diagonal in the stored basis. Without this restriction the plus and minus coherent states on R give identical stored slices and different matrices, as checked by `stored_insufficient`.

This identifies represented outputs on tested inputs. It cannot by itself establish `Joint.Branch`. Conversely, if both matrices have been identified separately and all coordinates including mass and flags are common functions of the output at those fixed labels, `same_of_output` yields the corresponding `Same` obligation. Every other legal command and report still needs its own comparison.

## Concrete consumer and scope

[Filter.lean](Filter.lean) implements B's model for the two hidden signs at the fixed setting of C's H. One action runs the preparation. Every click ends with a tally. Timeout permits a tally or a binary marker probe Z+, Z−, X+ or Y+. Flags are public, the sign never returns, and waiting changes nothing. `FilterCase.all_records` applies `Joint.reachable_joint_records`, and `realized_equal` applies `Joint.realized_scores`. The external law supplies rates (2/5,2/5,1/5) and conditional yes probabilities (17/25,8/25,37/50,1/2). Branch stability here follows from that specified external law. The matrix calculation checks its consistency separately.

[Exact.lean](Exact.lean) implements Gaussian rationals and instantiates `Remote.frame_four`. [Timeout.lean](Timeout.lean) forms the outer product of the normalized superposition of marker 0 on path 0 and ±i(3,4)/5 on path 1, in marker-first order with a singleton spectator. The click effects are 4/5 times the two path X projectors. Timeout has effect I/5. Lean checks completeness, every unsorted rate and the four timeout joint scores. `FilterCase.delivery` and `unique` use `Survey.matched` for either calibrated sign and either delivered sign. The matrix is

~~~text
           [ 17   6 ]
Y = 1/125  [  6   8 ]      tr Y = 1/5.
~~~

The joint timeout and X+ weight is 37/250. A separate bypass input gives 1/10. The stipulated hidden timeout, plus dump port and Y+ event weighs 9/100 versus 1/100. The dump is a matrix diagnostic outside the legal record, and the bypass is a separate control. The two-sign proof covers this filtered submodel only. It supplies no second photon, interacting return, general optical scan or instrument on the read side. The OIBridge adapter and an installed physical realization remain unverified.

## Dense control and surplus, rechecked at the pinned base

The scope of the surplus claim matters. At 0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc the following are source-level deductions, outside the compiled bridge.

* For nonempty A, `DerivedOI.implementationLocality` gives an `ImplementationGenerated` witness. `krausSoundExt_of_implementationGenerated` applies to **every** available family at positive composite levels, including maps on sectors no preparation reaches. On Fin 2 this supplies the soundness argument of `denseFiniteQM_of_denseControl` when dense control is given. The surplus suggestion in DenseInstrumentBridge.lean 493–495 conflicts with these predicates if it means a non-Kraus family in those levels under DerivedOI.
* The full DerivedOI hypothesis also constrains the system menu. Its embedded-observation component yields `systemToLevelOne_of_embeddedObservation`. Send any available Fin m family to level one, apply the previous supplier with n=0, then `isKrausFamily_iff` and the reverse implication of `isKraus_transport` along (levelOneIdx A).symm. This proves `KrausSound T` as defined for system families. Generation alone addresses the extended menu. Level zero is excluded.
* Density alone allows surplus. In the raw `FiniteOperationalTheory` structure set avail, availExt and prepAvail always true, and take localLuders as readout. Every availability rule holds and `localLuders_mapSpectatorIndependent` gives locality. Both density requirements hold exactly, but the singleton zero map at positive level violates normalization. This algebraic example cannot satisfy DerivedOI. Conversely, observed agreement on reachable preparations never shows that the laboratory admits precisely the families of any such T. An unseen return or a new command requires a separate test.

## Reproduction

I am the original D AI lead. After manifest verification at ac4c73274adb57603ab3a2616963272fefe04e42 I read COMPARISON.md, B's Reachable.lean and C's report. This connected check reuses their hypotheses and predictions. It is an author follow-up, pending independent review. [checked.sha256](checked.sha256) identifies the base sources examined for soundness.

Run `bash replay.sh PATH_TO_OPERATIONAL_EQUIVALENCE NEW_BUILD_DIRECTORY` from this directory with Lean 4.33.0 on PATH or LEAN_BIN set to its absolute executable. Each invocation uses one worker and a 35-second timeout. A clean build reproduced [axioms.txt](axioms.txt) with only propext, Classical.choice and Quot.sound. Earlier attempts conflated a raw sublaw with a distinct public stage and used ordinary decision reduction on rational computations. The corrected model keeps the observed report flag unchanged upon normalization. Closed arithmetic proofs use kernel reduction. No placeholder or native decision axiom is used.
