# What can four preparations tell us about reversible records?

Independent comparison for #2177 and draft #2178 · 2 January 2027 · Goal #1973 M1–M5

**Finding.** With the exact cell framework and R1–R3 in place, two small tables on the same four input preparations are enough to certify R4 and R5 together. Conversely, if R4 and R5 hold, such tables exist. The inputs may be mixed. One table tests the number of independent directions available on one cell. The other asks whether a pair of outputs can be explained by simply mixing the two records of definite answers. Neither test requires that local readings distinguish all joint states.

This is a conditional mathematical reduction. It puts the main physical difficulty earlier. An inhabitant would have to prepare the same states across settings, implement the required interactions and retain independently usable outcomes. No surveyed theory supplies that chain from OI dynamics. A and C give concrete ways that a proposed implementation can fail. The qubit example below calibrates the calculation only.

## Conditions and construction

Use exactly the setting in [Main §3.2](../../../../papers/Main.md), lines 404–415 at 0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc. In particular use one affine state space for the cell, fixed affine readings, compatible products, marginals and conditioning, all finite groups and extensions of contacts to spectators. All qualifying mathematical maps count. Keep R1's designated endpoint questions, R2's product rule for sharp marginals and R3's **universal** existence of reversible recording contacts, with first-question preservation on every pair input. The following experiment uses just one such contact. It cannot verify those universal premises.

Choose a designated first question P with one R3 contact, fixed ready state r and record question Q. On the same four input preparations s₀,…,s₃ define p(s)=P(s). On separate trials apply the contact to s paired with r and let j(s) be the joint yes probability of two further local readings E,F immediately afterwards. Keep E,F fixed. For any scalar response f put Δf = (f(s₁)−f(s₀), f(s₂)−f(s₀), f(s₃)−f(s₀)). Use two more input readings L,N.

| Table | Rows | Passing condition |
|---|---|---|
| Single cell | Δp, ΔL, ΔN | Rank 3 |
| Contact | Δp, Δj | Rank 2, equivalently any one nonzero two-column determinant |

“Four” counts input preparations. Separate trials, settings, the ready cell, calibration states, reference systems and the resources to repeat the test are additional. A single failed choice is inconclusive. All existential choices here are mathematical.

### Why it works

1. **Record first.** [D](D/REPORT.md) shows that the recorded answers agree perfectly for every input by affinity, positivity and the common midpoint. The only mixture of products that could reproduce their record statistics uses the two definite product records with weights p and 1−p. Its prediction for j is the line joining the two endpoint values. Indeed the actual endpoint tables are products by conditioning on a sharp first marginal, also by R2. Local separation of full states is unnecessary.
2. If no sharp input witnesses a strong link for this contact, every sharp input lies on that line for this pair of readings. Every mixed input does too, since the compact body is the convex hull of its relative boundary and the responses are affine. Thus rank 2 implies R4. Conversely R4 gives a sharp input and some E,F off this line, since if every entry agreed the one candidate would match the whole table. The two endpoints and that input already give rank 2. In fact one may choose a discrepant sharp input with p=1/2. The affine residual vanishes on the endpoint axis and at the center. A nonzero linear part must then be nonzero in some direction in the kernel of the linear part of p, since this kernel and the endpoint direction span. Follow that direction from the relative interior center to the boundary.
3. **Geometry second.** R1–R4 give a cell that is a Euclidean ball in suitable affine coordinates, of dimension two or three. The dependency matters. In the pinned OIBridge sources, CellsTwo.lean uses Common and StrongLink in blank_everywhere to obtain records with blank starts. Use those records with Unlinked and Exact in CellsRound.lean, cell_ball, and use CellsTwo.lean, two_or_three. Neither R5 nor R6 nor the later local tomography conclusion enters here. Rank 3 forces dimension at least three by affine factorization. In the three-ball each designated question with its unique 0 and 1 endpoints has the form (1+u·x)/2 for its unit direction u, by the equality case for the norm bound. An orthonormal triple gives R5. This removes the separate smoothness assumption needed in [B](B/REPORT.md) for the dimension-to-R5 argument on general bodies.
4. **Same inputs.** Conversely R4 gives the above ball and R5 excludes dimension two by strict diagonal dominance as in B. Choose the R4 contact, P,E,F as in step 2. Complete the P direction to an orthonormal frame for P,L,N. Take any four affinely independent cell states. Differences from the first form a basis, so both the three independent linear parts of P,L,N and the two of p,j keep their ranks in these tables. Four is minimal for this particular single-cell difference test. There is no claim of a general minimum experimental cost.

Only after adding R6, separation by allowed continuations, does the cited main route give local tomography and the complex-qubit state and cell-by-cell probability representation via notes_of_two_facts and two_facts_rules. That conclusion does not give physical access to every instrument or derive the premises. This synthesis uses existing baseline results by their statements and proof dependencies. The new composition above is a paper proof. [Contrast.lean](Contrast.lean) checks the affine-line determinant and a perturbation bound, independently of the project definitions.

## Controls and error budgets

For a supplied qubit use the center, +Z, +X, +Y. Read Z,X,Y with yes for the positive sign. Copy Z by a controlled flip with a zero blank and read X on both outputs for j. The output is supported on 00,11 and j=(1+x)/4 for input Bloch coordinate x. The first table is half the identity. The second has rows (1/2,0,0) and (0,1/4,0), giving determinant 1/8 on the first two columns. Erasing the off-diagonal terms leaves the same perfect record and makes j constant. That negative control is irreversible. A real qubit retains the two-column positive test but its disk cannot give single-cell rank three.

For a general measured minor with entries in [−1,1], absolute determinant greater than 4δ suffices if every measured difference is within δ of the true one. Expand each product difference one factor at a time. For the illustrated tables one can do better. If each true difference is within δ of its displayed ideal value, both ranks survive for δ < 1/6. For the first table use row dominance. For the second the determinant is at least

    (1/2 − δ)(1/4 − δ) − δ² = 1/8 − 3δ/4.

At equality subtract 1/6 from every entry of the ideal square blocks to make each singular. This is sharp for independent entry intervals on the blocks. There is no claim of simultaneous realizability within the physical model. Raw probability errors bounded by ε give δ ≤ 2ε when subtracting a measured reference. These are deterministic error boxes conditional on exact underlying R1–R3. They do not turn a noisy recording process into R3. For imperfect records use D's separate, one-sided calibrated inequality. A violation excludes product mixtures within its calibration. A pass can miss nonseparability.

## What transfers and what stays open

| Goal | Result and evidence | First remaining physical obligation |
|---|---|---|
| M1 · Observation | [A](A/REPORT.md) shows exactly when arbitrary hidden preparation refinements preserve target possibilities. Reuse of an unknown orientation can reveal agreement while each sign remains unknown. | Derive the allowed preparation family, timing records, joint histories and renewal resources. The single-class necessity needs the specified refinements. |
| M2 · One cell | B separates the dimension test from the inputs used by published reconstructions. [C](C/REPORT.md) excludes certain symmetry-respecting implementations of exact records, even with an asymmetric pointer. | Establish an affine cell and R1. Test conservation and the actual controller before inferring R3. A restriction on laboratory operations alone cannot disprove abstract R3. |
| M3 · Composition | B gives a sufficient pure-state discrimination route to R2 and a rebit example separating R6 from local tomography. D and the two ranks test R4–R5 conditionally. | Prove the required extension and conditioning rules and R6 for all sizes. A single Bell score does not test those claims. |
| M4 · Physical inclusion | In C, at perpendicular ball axes exact covariance requires maximum component error at least 9.76% across the specified endpoint readout and preservation tests. A separate finite-controller argument requires stronger assumptions. | Account for the reference, switched blanks, hidden coordinates, failures and returned waste. Determine which qualifying maps can actually be built. |
| M5 · Emergence and departures | A classical repeated reader and a quantum positive control isolate distinct assumptions. Neither establishes a physical departure. | Derive a regime in which the same dynamics supports durable ordinary records and a restricted family of quantum-compatible experiments. |

**Recommendation.** Before seeking more axioms, pick a candidate cell and give an operational definition of equality under every permitted continuation. Check that mixing preparations respects it. Try to break it by reusing a reference or retaining another output. For any surviving candidate, test whether one proposed recorder changes the input question on other blanks or violates the symmetry bound. Only then interpret the two small tables, recording which universal assumptions remain conditional. This is a proposed decision sequence, with no successor started.

## Evidence and independence

The four [initial accounts](FIRST.sha256) preceded comparison. A–C had separate fresh briefs. D and this assessment were written by the coordinator, who had seen the opening discussion and earlier owner summaries. No consultation of Claude or #2176. The opening comparison's R4 route used tomography. D replaces it with a direct table test. Author texts are preserved under [author.sha256](author.sha256). Read them together with the review dispositions. The literature comparisons are selective and make no priority claim. The formal checks concern individual implications. No premise adoption, scientific acceptance, merger or closure is implied.
