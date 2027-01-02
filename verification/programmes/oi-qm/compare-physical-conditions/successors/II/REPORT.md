# II · How much does an imperfect record exclude?

**Finding for #2177 and #1973.** Keep the two directions of recording error separate. They give an exact boundary for a projected common-mixture problem and a finite-sample witness. In a noisy copy family with pointer endpoint error γ the exact distance to product-mixture tables is γ/18, measured by the largest total variation (TV) over settings. Yet another device producing only product mixtures reproduces both original four-preparation tables, even as γ tends to zero. These are analytical controls with supplied qubit kinematics. No empirical data or claim of priority.

## Breadth and choice

I used [Main §3.2, lines 404–415](../../../../../../papers/Main.md), the prior [assessment](../../ASSESSMENT.md), [B](../../B/REPORT.md), [D](../../D/REPORT.md) and [review response](../../review/RESPONSE.md). No Claude or #2176 input.

* Midpoint propagation works. For an affine recorder and centrally symmetric inputs, nonnegative disagreement m satisfies m(x) ≤ m(a)+m(a′) for opposite endpoints, since both opposite sums equal twice the center value. Endpoint pointer error γ and first-answer error ε each give m(x) ≤ 2(γ+ε) by a union bound. This controls a frequency only.
* The single-cell dimension test retains B's deterministic margin under a common affine model. A small nonzero contact determinant, however, can now arise without any strong link.
* D's calibrated bound constrains one residual pair. Pooling orthogonal residuals addresses the review's white-noise example. Splitting the record errors as well yields the stricter test below. This is where I pursued depth.

## Exact projected criterion

Measure the complete binary record distribution q=(a,b,c,d) in order 00,01,10,11. On identically prepared trials also measure the matrix T of joint moments of signed transverse responses. Each local response vector u at record probability p of label 1 satisfies

    ‖u‖² ≤ 4p(1−p).

Use the analogous calibration for v at probability r. This is a **uniform** hypothesis on every allowed local state, including conditional states. Qubit X,Y with record Z satisfy it. No step assumes local readings separate all joint states. Product components give T=uvᵀ. A different mixture for each setting is disallowed.

**Theorem.** Every common mixture of products obeys

    ‖T‖_* ≤ 4 min(√(ad), √(bc)),

where the nuclear norm is the sum of singular values. If both local response sets contain the full balls at every p,r, this inequality is also sufficient for the projected data (q,T). The construction even gives zero transverse means and zero transverse–record moments. Arbitrary extra margins or tests need separate checks.

**Necessity.** On a product, ‖uvᵀ‖_* = ‖u‖ ‖v‖ ≤ 4√(bc) = 4√(ad) by calibration and factorization. Use the triangle inequality and Cauchy–Schwarz on the same weighted list. Equivalently any matrix M of operator norm at most one and tilt t>0 give

    t ⟨M,T⟩ ≤ 2(t² b+c),

also with a,d in place of b,c. Here the pairing sums corresponding entries. The bound follows by multiplying the geometric-mean bound by t and completing a square. Optimizing recovers the norm criterion, including zero corners by limits. Using t=1 gives the pooled disagreement bound.

**Sufficiency.** Suppose 0<bc≤ad. Extract a subtable H=(a,b,c,bc/a) entrywise under q. It has determinant zero, so after normalizing by its mass it is a product record distribution. Use its local probabilities and transverse vectors of maximum length along any chosen left and right unit vectors. Average over a common sign to cancel transverse means and mixed moments. Including the mass, this realizes 4√(bc) times the specified outer product. Split H among singular vector pairs in proportion to their singular values divided by 4√(bc), using zero vectors for any unused share. Fill q−H with deterministic record products. Relabel one bit for ad<bc. If either product vanishes, T must vanish and deterministic record products suffice.

**Controls.** For a Bell pair diluted by white noise at visibility w∈[0,1], T=diag(w,−w), b=c=(1−w)/4 and a=d=(1+w)/4. The criterion becomes 2w≤1−w, reproducing the review boundary 1/3. With calibration uncertainty, suppose balls of radii 2Lᵢ√(p(1−p)) are attainable and radii 2Uᵢ√(p(1−p)) are upper bounds on side i. Multiply the right side by L₁L₂ for sufficiency or U₁U₂ for necessity by scaling each vector. Between those bounds the calibration alone may be inconclusive.

**Calibration stress.** If the first envelope has additive slack α≥0, set k=√(1+α). Flip its record label independently with probability (1−1/k)/2 and divide its signed vector by k. Then 2p′−1=(2p−1)/k and the ideal bound holds. Do this algebraically on both sides with their respective slacks, applying the criterion to the resulting classical q′ and T/(k₁k₂). Only necessity is asserted. R1 alone gives no such unit calibration. For example x⁴+z⁴≤1 with signed response x and p=(1−z)/2 has x²/(1−z²) unbounded at the pole. Applying ball calibration before deriving or measuring it would be circular.

## Sharp example and competing recorder

Use the center,+Z,+X,+Y and Z,X,Y input readings with positive sign counted as yes. Record labels 0,1 mean +Z,−Z. Start a controlled flip with blank 0. Damp the second qubit by γ (1 decays to 0), then attenuate coherence further by a random phase flip so the **total** surviving factor is λ=4γ/9. Take 0<γ≤3/4. The extra factor λ/√(1−γ) is at most one. The first Z question is preserved on all pair inputs. The pointer errors at +Z,−Z are 0,γ. Damping makes this an imperfect channel outside exact R3.

For input Bloch coordinates (x,y,z) put A=(1+z)/2, D=1−A. The output diagonal and transverse moments are

    q = (A, 0, γD, (1−γ)D),       T = λ [[x,y],[y,−x]].

Indeed the only off-diagonal pair is 00,11 with upper entry λ(x−iy)/2. All transverse means and transverse–Z moments vanish. The direct difference table is I/2. With j the X,X joint yes probability, j=(1+λx)/4. The +Z,+X columns of the contact minor give γ/18. At +X the pooled test passes since 2λ≤2(b+c)=γ, whereas the split test excludes every product mixture.

**A false positive for the ranks alone.** With probability 1−γ read Z and prepare both matching poles. Otherwise choose φ uniformly from the four quarter turns, rotate the first input by −φ around Z, attenuate its transverse vector by 8/9 via a phase flip, and independently prepare the second at the equatorial unit vector (cos φ,sin φ) given φ. Discard the old second cell. This affine channel preserves first Z also on arbitrary pair inputs. Every output is a product mixture. The quarter-turn average gives exactly the same T and vanishing transverse means. Thus even every transverse pair of settings agrees. Its record table is (A(1−γ/2), Aγ/2, Dγ/2, D(1−γ/2)), with endpoint errors γ/2 and identical total disagreement γ/2 on both equatorial probes. The original tables cannot distinguish these devices. Neither channel is claimed reversible or an independence model for Main.

**Distance.** Compare all nine pairs of Pauli settings on each preparation. The competitor may choose a mixture per preparation, shared across settings. No common affine extension to untested inputs is required. At +X use

    S = 3(XX−YY) − 18b − 2c.

Every competitor has S≤0 by t=3 and M=diag(1,−1). The example gives S=5γ/3. TV error e per setting can change each correlation by 2e. The record term costs at most 18e, since 18b+2c=16b+2(b+c) and each event changes by at most e. Thus e≥S/30=γ/18. At +Y use XY+YX instead.

For equality, set h=γ/18. On either equatorial probe use H=h(3,1,9,3) of mass 16h, normalized record probabilities p=3/4,r=1/4, and transverse lengths √3/2. Use the same quarter turns as above on the two transverse directions, without phase attenuation. Add masses 1/2−4h and 1/2−12h at 00 and 11. These are nonnegative. This moves h from 00 to 01 and replaces λ by γ/3, changing each active correlation by 2h. The other settings change by at most h in TV, including the mixed settings by marginalization and vanishing mixed moments. Center and +Z already have diagonal outputs. This proves the exact distance and shows that unconstrained setting-dependent drift of that size can mask the obstruction. A stronger competing class requiring one physical channel across all inputs inherits the lower bound only.

## Sampling, drift and scope

Preselect +X and draw a fresh independent setting each trial after preparation. Use XX, YY, ZZ with probabilities 1/5,1/5,3/5. Score one for agreement on XX or disagreement on YY, zero otherwise on these two. On ZZ score 0 on 01, 8/9 on 10 and 1 otherwise. Conditional mean score equals 4/5+S/30. For a common product mixture conditional on the past with setting-specific deviations at most η in TV, it is ≤4/5+η. Memory and time-dependent mixtures are allowed. Independent assignment and the same calibration on every trial matter.

With n fixed trials and failure probability α, subtract √(log(1/α)/(2n)) from the observed mean. With confidence at least 1−α this lower-bounds the average conditional mean. Indeed a centered [0,1]-range score has conditional log moment generating function bounded by t²/8 since its second derivative is a tilted variance ≤1/4 and value and slope vanish at zero. Iterate conditional expectations and optimize the exponential Markov bound. The excess over 4/5+η lower-bounds the distance of the averaged underlying conditional tables from the common-mixture set, clipped below at zero. No conditioning on a selected subset of successful replies is allowed. Score missing outcomes zero for a conservative lower test when a valid underlying completion exists, or model losses explicitly. A postselected event of mass at least ρ can amplify joint TV error e to at most 2e/ρ by normalization when both conditionals exist.

For example, 10,000 trials, α=0.01, η=0.01 and observed mean 4/5+1/24 give a distance lower bound 0.01649. This is a design calculation. For the direct table use n₀ trials per raw entry and two-sided radius √(log(24/α₀)/(2n₀)) for all 12 entries by union bound. Add a bound on drift from a **single fixed affine model**. If every measured difference entry is within r of I/2, rank three follows when r plus twice the total raw-entry budget is below 1/6 by row dominance. Allocate separate failure probabilities and sum them. Arbitrary time-varying low-rank models need not average to low rank.

**Implications.** This gives a sampling and preparation obligation (M1), a conditional lower dimension check (M2) and a common-mixture exclusion (M3). For any number of spectators the same bound applies to the reduced two-cell data when the reduced null remains a mixture with the same calibration. It gives no uniform estimate on full spectator states, reversibility, R6, or distance to a reconstructed theory. Physical inclusion and emergence (M4–M5) still require constructing and renewing the devices, references and independently chosen settings under the microscopic law. No robust version of Main follows here.

## Verification

Run `lean -j1 Joint.lean` and `python3 control.py` in this directory, using Lean 4.33.0 and Python 3. [Joint.lean](Joint.lean) uses Std. It proves the two-coordinate product estimate, tilted common-list inequality, TV budget algebra, sharp family lower bound, arithmetic of the attaining subtable, and score and minor identities. Negate or permute the second coordinates for the stated witnesses. All printed theorem dependencies are among propext, Classical.choice and Quot.sound. The operational assumptions, general singular-value argument, physical constructions and concentration proof are paper arguments. [control.py](control.py) checks all 36 setting/preparation laws and the TV claims by rational arithmetic for four γ values, then prints sampling examples. No external packages or data.
