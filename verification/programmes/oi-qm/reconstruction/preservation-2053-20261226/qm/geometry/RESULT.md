# Access, calibration and reciprocity • #2053

26 December 2026. Internal candidate result under the frozen scope, pending non-author challenge, coordinator verification and owner review. No new physical law, experimental result, literature claim or proposed device is involved.

## Decision

A single extra preparation can exclude an entire class of readers even when every individual dot-product test passes. On the two preparations (4/5,3/5) and (3/5,4/5), the sharp common gain ceiling for the two-bit class below is **u+v ≤ 4/3**. The proposed reciprocal gains (4/5,3/5) sum to 7/5. Their two ordinary dot products are 1 and 24/25. The first preparation alone admits those gains, with zero double errors.

There is an exact criterion for any preparation menu. The exclusion assumes the two reference answers exhaust the usable source information available to one fixed reader. A richer ordinary register under a restricted reading menu evades it. The test separates operational hypotheses. It cannot establish which carrier, controls, or preparations OI supplies.

## Actual trials and access

Use independent fair signs S,T as labels of the four inputs. U mixes ++ and -- equally, V mixes +- and -+ equally. The score of a sign A for S is E[SA], twice its unconditional success probability minus one. All outputs are binary after declared fallback on every failure. Keep orientations, populations, delays, sources and resources fixed.

For a common pair of outputs A,B let e = Pr(A≠S and B≠T). Direct expansion gives

    E[SA] + E[TB] + 4e = 1 + E[ST AB].

The last term equals twice the U-minus-V probability difference for A=B=+1 when each single rate matches on the two parities. Matched rates plus hidden coincidence therefore imply the ordinary line. A sign convention matters when only an upper bound on the contrast is available.

**T4.** JointAccess.lean maps a list of entries to the archived Coaction trials. A readout maps each returned record to two optional reports and a later Boolean response. It uses fixed binary fallbacks. The entry also carries benchmark reports for the two alternatives. Common requires a nonempty uniform list, matched single rates, pointwise agreement of the named later response with coincidence and zero parity contrast of that response. JointAccess.actual applies the inherited integer identity. JointAccess.ordinary transfers the sum bound if both scores are reproduced. JointAccess.loss retains the double-error count and both score allowances. No sampling or conditioning on success is allowed. The benchmark columns are for aligned score accounting. Their simultaneous physical availability is never inferred.

AccessControls.lean checks four finite controls. Perfect alternatives on four inputs coexist with loss of the second report on the joint run, where fallback gives scores (1,0). A retained pair gives (1,1) and a nonzero observed coincidence contrast. On eight rows a single fair choice of which sign to transmit gives scores (1/2,1/2) both at benchmark and in the common trial. The 100 rows of reciprocal attain the non-axis example below. These are explicit conditional transcripts. The admissibility of the reader and the actual generation of the runs remain physical obligations.

## A common two-bit reader

Let P be any subset of the nonnegative unit square, including an infinite menu. For each (a,b) in P allow an arbitrary conditional law of two reference signs X,Y given S,T. Demand E[SX]=a and E[TY]=b. Each reference alone hides parity, so E[ST X]=E[ST Y]=0. The class supposes these two signs jointly exist as the entire source information entering extraction. It makes no such assumption about arbitrary quantum observables.

For gains (u,v) in the unit square require one conditional kernel K(A,B | X,Y) for every preparation. Conditional on X,Y its law is the same even given S,T and the preparation. The four rows must have a common extension on null inputs. This factorization permits any stochastic binary response, offsets, correlated errors and internal processing with independent auxiliary randomness. It precludes a usable source tag, an auxiliary correlated with the input given the pair, a preparation-dependent kernel, or unreported trials. Require scores E[SA]=a u and E[TB]=b v on every preparation, with matched single and coincidence rates for A,B. A claim about other retained records requires their own hiding test.

Define rX as the greatest number in [0,1] with a+rX b≤1 for every preparation. Likewise rY is the greatest such number with b+rY a≤1. Over the reals these maxima exist since each admissible scalar set is closed, bounded and contains zero. Equivalently use the infimum of (1−a)/b for b positive or (1−b)/a for a positive, each capped at one, taking one when there is no such ratio.

**Exact criterion.** Existence of some encodings and one common reader is equivalent to

    ∃ t ∈ [0,1]    u ≤ t+(1−t)rY    and    v ≤ 1−t+t rX.

One family of encodings, fixed before choosing the gains, realizes every passing gain pair. The criterion bounds any fixed admissible encoding family. Sufficiency for a particular supplied encoding requires checking that encoding.

**Proof of necessity.** For a function on two signs use its exact four coefficients in d+lX+rY+jXY. For a source with a+b>1, the double-error identity gives c=E[ST XY]≥a+b−1>0. Hiding the three moments A, B and AB forces the three corresponding j coefficients of K to vanish, because each outgoing parity moment is c j. Write the means of A,B as d+lX+rY and f+sX+gY. Boundedness on four inputs gives |r|≤1−l and |s|≤1−g. Averaging XA+YB≤1+XY AB on uniform X,Y gives l+g≤1. This last average is a four-row inequality and needs no physical supply of uniform X,Y.

The source bounds |E[SY]|≤1−b and |E[TX]|≤1−a follow by the same two-sign marginal inequality. Therefore

    a u ≤ l a + (1−l)(1−b),    b v ≤ g b + (1−g)(1−a).

Choose t in [0,1] between l and 1−g. Replacement of l by t and g by 1−t enlarges both right sides when a+b≥1. At lower-score preparations the resulting bounds follow from u,v≤1 and a,b≥0. Taking the two scalar caps gives the criterion, including t=0,1. If no preparation beats the line then rX=rY=1, so the criterion is automatic.

**Sharpness and optimality.** For X choose S with probability a, T with probability rX b, and a fair sign otherwise. Independently conditional on S,T choose Y to equal T with probability b, S with probability rY a, and a fair sign otherwise. Choose X with probability t and Y otherwise. Emit the selected sign twice, with two independent attenuations to reach the stated gains, using a fair sign for a zero target if appropriate. The selected sign hides parity even when the choice and independent reader coins are retained. The reference scores are optimal even against unrestricted processors of both encoded bits. Indeed E[S XY]=E[T XY]=0 for this construction, so any response for S gives a(l+r rY)≤a, and the T argument is symmetric. A processor with both bits can still reveal parity. A supply of *all* processors would destroy hiding at any source beating the line.

**Formal scope.** BinaryRows.lean proves both directions between valid moment tables and four-row probability kernels when 4q=1. JointLaw.lean computes actual composition by summing over X,Y, checks equal rates against mixed coefficients, and derives the normalized double-error identity. GainBounds.lean gives the coefficient estimates and leakage bound. MenuBounds.lean and GainMenu.lean prove necessity and the constructive converse. ExactMenu.exact_menu is the iff over actual conditional laws with uniform source and the two greatest scalars supplied. It covers the case with no advantage as well. GainMenu.fixed_encoders and ExactMenu.optimal_references state the uniform construction and optimality separately. The ordered-field theorem applies mathematically to the reals. Existence of the greatest scalars over the reals is the written argument above. There is no formal claim of attainment of irrational probabilities by finite equal-weight lists.

## Decisive controls

For H=(a,b), J=(b,a), 1≥a≥b>0 and a+b>1, both scalar caps equal ρ=(1−a)/b. The two corner gains (1,ρ), (ρ,1) are joined as t varies, and attenuation fills the region below. Thus the exact ceiling is b(u+v)≤1+b−a. On the circle the excess at u=a,v=b is (a−b)(1−a), strictly positive away from the diagonal and axes when a>b. The diagonal is a genuine equality case.

A stronger necessary estimate uses only the first actual score on J and second on H. Require source single-rate matching and output single-rate matching on H. No such matching on J enters this estimate. With the two actual scores at least b u−ε₁ and b v−ε₂, and E_H[ST AB]≤δ with δ≥0, GainBounds.calibration_gap gives

    b(u+v) ≤ 1+b−a + δ + ε₁ + ε₂.

Indeed the mixed AB coefficient k of the reader can increase l+g to at most 1+k. Its contribution (a+b−1)k is bounded by δ because ck=E_H[ST AB] and c≥a+b−1. For H=(4/5,3/5) this requires δ+ε₁+ε₂≥1/25 at reciprocal gains. It assumes exact reference scores and exact matching of the indicated single rates. It gives no tolerance for unmodelled reference drift or changed kernels.

* **Missing pairing.** On H alone choose X=S with probability 4/5 and T otherwise, Y=T with probability 3/5 and S otherwise. Select X with probability 3/5 and Y otherwise, emitting the selected sign twice. This gives 16/25 and 9/25 with e=0. AccessControls.reciprocal uses a five-way source coin shared by X,Y, and an independent five-way selector. Correlated reference errors are allowed. On J alone the same target gains are feasible using its own maximal caps 1/2,1/3, selector 3/4 and both attenuations 24/25. Changing the kernel with the preparation evades the comparison.
* **Tangent directions.** The disk contains ((1−t²)/(1+t²),2t/(1+t²)) and the swapped points for 0<t<1. The first ratio there is t. Thus both caps vanish. Any menu with these two ratios arbitrarily small forces u+v≤1 in this class, as checked from the criterion by ExactMenu.axes_limit. Exact closure of the preparation set is unnecessary for this exclusion.
* **Richer ordinary register.** For a finite menu with all p·m≤1, store one sign Z per signed direction (R u,Q v) with conditional mean R u a S + Q v b T. This is a valid sign law. Source randomness can be independent across addresses conditional on the source. A permitted reader chooses independent fair R,Q, accesses that one address and returns A=RZ,B=QZ. The address and sign hide parity. Averaging gives both calibrated scores and E[AB | S,T]=0. Include the coordinate axes as references. Each reference is optimal for its task under this single-address menu. Access to a second address or a retained copy with the same payload can defeat hiding, for instance by reading the two independently encoded axes. The menu and its isolation are imposed assumptions.
* **Quantum consistency check, written.** With the usual Pauli X,Z, take the state (I+a S X+b T Z)/2 and four effects (I+A u X+B v Z)/4. Anticommutation and unit squares give positivity for p,m in the disk. The effects sum to the identity and output probabilities are (1+A a u S+B b v T)/4. Both parity mixtures are I/2. This illustrates compatibility using supplied quantum structure. It has no two-bit sufficiency premise and supplies no OI derivation.

## Polarity and equality

Let F(p,m) list the feasible pairs in specified units. Polar.Calibrated requires an actual hidden output law for each listed pair with the two indicated product scores. Polar.sound_of_trials proves p·m≤1 there. Conversely, for nonnegative coordinates PolarControls.pairwise_iff supplies a valid row law whenever the inequality holds, with conditional means a u S and b v T and zero product moment. The existential laws alone need no common realization. The swapped-pair obstruction shows exactly what can fail on requiring one.

Full coverage yields P⊆M°. For missing tests a sufficient certificate is coordinatewise domination of the target gain by a convex combination of two gains available **on that preparation**. No mixture apparatus is required for this numerical implication. With only the diagonal targets p so covered, P⊆D follows, where D is the closed quadrant disk. Polar.one_sided gives P=D if in addition M⊆P and M°⊆P. Indeed D pairs safely with all of D by 2p·m≤p·p+m·m. This allows M to contain only the unit arc with a radial test available at each preparation. A physical argument for the tests and attainable completeness is still required.

Polar.exact_self_polar proves the owner's exact implication P=M and P=M° imply P=D. The proof uses diagonal substitution for one inclusion and the same quadratic inequality for the other. Polar.disk_dual checks D°=D over an ordered field by separating any exterior p with 2p/(1+p·p). An initial ring-only converse failed for good reason. Over the integers D contains just the origin and two positive unit axes and its positive polar also contains (1,1). The implication from exact self-polarity itself needs only the ordered ring.

For an actual reciprocal trial Polar.reciprocal_trial gives p·p+4e=1, with unit radius exactly at zero double error. Conversely if p,m already belong to D then zero error under the exact cost forces m=p on the unit arc. More generally

    ||p−m||² + (1−p·p) + (1−m·m) = 2−2p·m.

Under 1≤p·m+4e+δ the sum and hence the squared distance are at most 8e+2δ, as proved in Polar.near_contact. The exact distance bound is met by two unit directions with the indicated joint law. Absolute errors in both product scores and in the output parity moment may be summed into δ. These bounds do not turn approximate density into exact preparation.

**Falsifiers in PolarControls.lean.** On the full square allow F whenever either argument lies on an axis. Each device serves both axes and both axis devices serve every preparation. All listed inequalities hold, but (1,1) violates its missing self-test. Even with all pairs, P=M the triangle obeys the full inequality while missing the disk point (1/2,3/4). If only M⊆P and P=M° are known, the two axis devices and square preparations likewise suffice. Changing the pairing to x y′+y x′ makes the quadrilateral 0≤x≤1, 0≤y≤1−x/2 self-polar. It contains (1,1/2) outside D. Independently rescaling matching preparation and gain axes inversely preserves product data wherever labels remain in range. The pairing 4x x′+y y′ gives the correspondingly weighted ellipse. Reference units and axis identification need their own calibration.

## Where the inference stops

The two-bit result beats the ordinary line on some restricted menus, excludes some circle gains once calibration extends to a swap, and leaves only the line on a full disk of preparations. The richer ordinary menu and supplied quantum benchmark both allow disk contact. Neither exact self-polarity nor a single common source derives a physical menu. Grounding any option requires supported histories, effective input and detector parentage, matched absence and sham controls, costs of timing, records and recovery, exclusion of bypass labels and a genuine later response. An analyst-defined response or an edit of a history supplies none of these by itself.

The registered signed additive control at (4/5,3/5) gives 1/10, 0 and −47/1000 for one, two and three answers. The third negative weight excludes that source together with the stated test and fresh product rule. No such product or third contact follows from this binary analysis. Retained, correlated or recovered copies require explicit composition and access assumptions. Extension stability, uniqueness, an OI source and empirical relevance remain open.

Initial failures and fixes are in the metered snapshots. Besides the ring counterexample, a first menu draft omitted nonnegative preparation coordinates in the step for lower-score preparations. The final type states this hypothesis explicitly. The finite list controls use ordinary kernel reduction, with a larger recursion limit on the 100-row control. No added axioms or native reduction are used. The ten final source files are the ten named modules in this report. TrialFeasibility.lean is a preselection pilot. The finite access module imports the approved Coaction. The generic probability and geometry branch uses Std. Independent reconstruction, clean checking and owner decision are separate gates.
