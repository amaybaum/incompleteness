# Formal alignment audit of the five Lean modules

Returning non-author reviewer, QR-WP2-20261229-01, WP-2, #2100 under #1973 M1–M5. The supplied snapshot is identified as author commit `9021e628b15184f283b61414e6fc23ddd461ca0b`. Its manifest SHA-256 is `0a446e0b11ebbf3f054604d328d5268f60157e901b50080262553776d843766f`. I verified that digest and all 14 entries before reading FORMAL.md. The commit attribution is the supplied one.

## Verdict

**All five sources passed isolated Lean checking. I found no blocking discrepancy between the principal Lean statements and the scoped account in FORMAL.md.** The deterministic exact communication result and the finite-list inequality are direct theorems. The remaining results apply to algebraic representations with explicit hypotheses. In particular the presence of a formal theorem leaves the task of justifying the physical reduction to its interface assumptions. I recommend the small clarifications below.

| Module | Explicit declarations | Explicit theorems | What the original source establishes |
|---|---:|---:|---|
| Screen | 31 | 22 | Deterministic feasibility for a full binary table and an upper bound on the number of distinct symmetric query labels |
| Finite | 22 | 18 | Transfer of integer moments and a finite alphabet inequality conditional on a reference moment cap |
| Return | 5 | 5 | Strict separation of scalar inequalities at error 1/20 |
| Groups | 11 | 6 | Upper bound for both coordinates of the product and sign choices attaining the first-coordinate upper bound |
| Precision | 10 | 7 | An unclipped one-step fidelity bound under scalar support inequalities, including finite history averaging |
| **Total** | **79** | **58** | |

I read the five sources and inspected the hypotheses and proof steps. I then regenerated the explicit declaration inventory from the sources, including names, kinds, imports and line numbers. All 58 explicit theorems have precisely one axiom report. Both inventories match the supplied files byte for byte. The union of reported dependencies is propext, Classical.choice and Quot.sound. These counts concern explicit declarations and exclude generated constructors and recursors. The source scan found only Std imports and no admissions, project axioms or native numerical proof calls. My eleven additional Lean controls are separate from both inventories.

## Exact communication

In Screen.lean lines 297–302, a protocol uses a single encoder before the query. For each listed message and query there must exist one fixed pair of distinct vertices and one parity correct on every input sent to that message. In particular one cannot choose the pair separately for each input within a message. The alphabet bound concerns the number of listed labels. Long Boolean-list names cause no saving or extra charge since the names can be reindexed. The range condition applies to listed inputs. Correctness quantifies over **all** x sent to a listed message, including any x outside the supplied input list. For the intended finite domain this causes no change. Extra unlisted inputs can also be sent to a fresh unlisted name.

In `iff_basis` at line 369 the listed inputs are distinct, their number is two to the length of the vertex list, and their listed bit patterns distinguish them. Every vertex is listed. These assumptions force all patterns, and would preclude a duplicate vertex because it would force an equality between two coordinates in every pattern. A nonzero menu is required in the sense of excluding zero displacements. The list may be empty or have repetitions. The counting theorem `exact_limit` at line 248 separately requires distinct query labels and a symmetric label function.

In the proof, fixed edge parity implies an equivalence of coordinate agreements within a message class. The representatives plus the message recover the input. Counting gives a class with at most a dependent coordinates for an alphabet of size at most 2^a. Offset each dependent coordinate by its representative. The two endpoints of any required edge have the same representative, so these offsets and the free origin supply the witness. In reverse, relative bits on a witness decode each parity, for any fixed translation. The witness in Lean is a list. Deduplicating its entries and translating a nonempty witnessing set to contain zero identify the usual minimum for the nonempty CUT menu. Uniform translation for the full answer law, conditioning tapes and the entropy optimum are paper arguments. The inequalities alone give no bound on compiling the decoder or on uncharged side paths.

My four additional `AuditScreen` controls use the two-vertex case. They prove one bit necessary on the full table, one bit sufficient even for the same label repeated twice, a zero query covered by the origin despite having no valid distinct pair, and zero bits sufficient on a restricted singleton domain. Thus the distinct-label hypothesis for counting, exclusion of zero for the equivalence, and full-domain qualification each matter.

## Finite alphabets

In Finite.lean lines 117–182 the atom predicate is on integer-valued functions. It contains the unit and is closed under pointwise multiplication. The excess bound is one-sided on **sums**. Signed parity atoms with both signs make that sufficient for absolute excess. A natural-valued score has a representation by a positive number s of atoms, using multiplicities. The transfer holds for any natural power via multiplication by an atom followed by the additive bound. The encoder theorem uses P=2^k via repeated centered squares. For u a lower bound on the achieved average scaled score and b an upper bound on each separate reference moment sum, its conclusion is

    |xs| u^P ≤ |ms| (b + s^P δ).

The two input lists may have different lengths in the formal statement. Equal nonzero lengths N are needed for the SEED normalization. Repeating an item gives additional weight, while the encoder has the same value on equal items. Keeping the preparation label in the underlying type preserves the ability to distinguish programs yielding equal signs. Uniform independent query weights and deterministic strategies after conditioning coins are part of the application.

For m shifts the proposed score is the sum of 50mP constant atoms and 50λ copies of each signed edge atom. It is a natural number when the integer λ lies between zero and P, and the atom count is 50m(P+λ). At signed score at least 49/50 the mean weight is at least m(50P+49λ). The supplementary `AuditFinite.applied` instantiates the exact powers, coefficients and alphabet 2^a while retaining the required premises. `AuditFinite.repetition` checks the list semantics.

**Rounding clarification.** Use δ=⌊Nζ⌋ since each signed list excess is an integer bounded above by Nζ, or choose N making Nζ integral. Using a larger ceiling would require substituting δ/N for ζ in the logarithmic corollary. The given dyadic example admits an exact common denominator. The same floor reasoning permits the stated b. The Gaussian moment estimate, field bias, logarithms and information bound do not occur in this Lean theorem.

As a separate rational check conditional on the paper premises, `bridge.py` verifies that the finite-power correction leaves a positive margin over 979 ln 2. It uses L<24/25, exp c(L)≤5, ζ exp λ<1, ln 6<2 and a geometric tail bound on the series for ln 2. With P=2^20 and λ=695 the loss is at most (0.98λ)^2/(2P). This check does not evaluate the enormous integer moment or certify the generator. The theorem concerns finite alphabet size. Expected description length and Shannon information need their own arguments.

## Precision and histories

In Precision.lean the two nonnegative unit-circle coordinates per history are t,u. For the common arc c,z and outgoing f the hypothesis at line 13 is

    c(ℓ+rt)−T ≤ rf
    for r≥0, ℓ≥rt, T≥0, T²=ℓ²+(ru)².

For real quantities and r>0 this is B §2 equation (5) at the paper's variable (ℓ/r+t)/2, multiplied by r. At r=0 it follows from c≤1 and T=ℓ. Conversely r=1 recovers the paper inequality for all permitted real arguments. Lean uses the homogeneous inequality directly over the stated ordered rings. Division, square root existence, the channel description and the reduction from Kraus operators are outside that algebraic statement.

The line follows by taking r=1, ℓ=t and T=1. For t≤c, set r=z, ℓ=cu, T=u. The arc order gives zt≤cu. This yields the curved expression when z>0. For an aggregate arc x,y with x≤c the proof supplies the same supporting line

    (yc+zx)t−z ≤ yf

on both sides of t=c. The weights are nonnegative and sum to at most one. At line 102, `aggregate` requires exactly x=∑ wt and an envelope for every listed history, including any zero-weight history left in the list. Zero-weight histories may be omitted. Summation yields the curved bound cx−zy when x≤c and the straight bound 2cx−1 unconditionally. Substitution of a lower bound for x requires a monotonicity argument in the intended real model. The clipped result uses the extra physical fact f≥0, and the zero-loss case needs separate handling.

This last distinction is strict. `AuditPrecision.support_only` proves that t=0,u=1,c=3/5,z=4/5,f=−4/5 satisfies the entire scalar support condition with positive z. Indeed 3ℓ+4r≤5T by a square. Thus clipping would not follow from the original algebraic premises alone. `AuditPrecision.weighted_nonnegative` proves the additional averaging fact with nonnegative f. The source correctly excludes calibration, fidelity interpretation, adaptive iteration, final trace distance and sharpness from the kernel claim.

## The return obstruction

At Return.lean line 41 the output is strictly 1<20ε. The input is a set of inequalities over an ordered ring. Under the small-error assumption take i=√ε, j=√(2ε), y=‖T(XZ)‖, s=g(X²), b=g(ZX²Z), and a,q as in RETURN.md. The three absolute summands u,v,w satisfy squared bounds aq, (s−a)(b−q), and (1−s)(1−b). The third uses g(Z²)≤1. Their sum must be at least 1−2ε. The required moment order is a≤s≤1 and 0≤q≤b≤1 with q≤y². The paper supplies the lower bound (1−2ε)²≤a and the small-norm estimate 2y≤2i+2j+3ε for this regime.

The rational certificates check independently. If 20ε≤1 then i≤2237/10000 and j≤3163/10000 give y≤123/200. Thus q≤15129/40000 and a≥81/100. Combining the first and remaining linear majorants gives

    180(u+v+w) ≤ 212−102a+85q < 162,

contradicting u+v+w≥9/10. My `AuditReturn.conditional` proves that witnesses only under the small-error hypothesis suffice. The analytic reduction uses real-plane compression, positivity with the idle qubit and scalar Cauchy inequalities. Lean supplies no matrix-map proof, finite tomography, 1/300 statistical test or guarantee against a bypass around the tested register.

## Physical groups

Groups.lean lines 45–95 use the real pair multiplication rule for complex numbers. The recursion folds from the tail, which leaves the real interpretation unchanged by commutativity. Both coordinates are bounded by the cap for every finite list in the unit box. The sign witness for the first coordinate works already over commutative rings. The cap begins at 1 and 2 and doubles every two steps. My supplementary `AuditGroups.closed` and `AuditGroups.denominator` prove the identities

    cap(m)=2^⌈m/2⌉,       2^⌊m/2⌋ cap(m)=2^m.

These two identities are derived separately from the original recurrence. The real bias interpretation divides by 2 once per group. Independent uniform settings give each nonempty group's parity equal mass, yielding the factor (u+iv)/2. Conditional independence of group responses permits multiplication. These are physical assumptions. A coordinated path carrying the settings or a partition chosen after the settings can violate that reduction. Mixtures, a bound on group size, the quantum benchmark, calibration and trial statistics are outside the two original Lean theorems.

## Reproduction and remaining qualifications

The supplied replay.sh also invokes Python sources absent from this scoped packet. I inspected its Lean command and used the assigned standalone toolchain on clean copies. The script compares AXIOMS.txt only. For a self-checking full replay I suggest adding an explicit declaration-inventory comparison or specifying that INVENTORY.tsv requires a separate check. My independent `verify.py` does both comparisons. Also state the unit-atom premise and dyadic exponent explicitly in the short FORMAL summary, and distinguish the normalized bias corollary from the original recurrence if listing kernel declarations individually. None of these points changes the verified scalar statements.

The test logs, preliminary failures in my own controls, successful controls and scope are recorded in EXPOSURE.md. I did not audit the broader paper proofs or unprovided experiments. These results should be cited within the boundaries of the verified reductions.
