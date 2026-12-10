# Independent plan review: `gravity-successor.md` (𝒜_Δ readout class on the F3 ring, #873)

Reviewer: independent, non-author. Read-only. Sources read at `origin/main` and, for the
predecessor, by commit `70bb125b` (`verification/programmes/gravity/exchange-offset-873-20261210/`).
My scratch check is in `an unretained reviewer file`. It is review evidence only and is used here
only to confirm facts that the review also derives on paper. The planner's probe (`an unretained planning file`)
was read to see what it computed. It is not treated as evidence.

## Verdict: REJECT (reframe)

The question is decidable, and its formal set-up is mostly sound. But its answer already follows
from records on `main` and from the predecessor, by a few lines of algebra. Neither outcome branch
needs the planned execution to reach it. A D-SYM-SUBTRACTABLE result would sharpen AW-OFF-1 only as
coherence, which is below §A.31's propagation bar. The plan's claim to be "the highest-yield
successor" (§1) and its "discovery-capable: either outcome" claim do not hold. A higher-yield
question exists. It is named in finding B3.

## Verification of cited facts

- **Subgroup chain (Q-Y): correct.** On C ≅ 𝔽₃², L = [[0,1],[−1,2]] has characteristic polynomial
  (λ−1)². L − I = [[−1,1],[−1,1]] has rank 1, so L is a single Jordan block. Its only invariant line
  is the eigenline a = b, which is Δ. The L-invariant subgroups are therefore exactly 0, Δ and C. For
  linear M, the translation σ_B commutes with M iff MB = B, so the uniform-offset symmetries form
  exactly Δ. On O-K, (a′,b′) ↦ (b′,a′) is fixed only on the diagonal, which again is Δ. My scratch
  enumeration agrees: one invariant line, {(0,0),(1,1),(2,2)}, which is also the fixed set.
- **𝒜_Y definition.** A5-LINEAR-AFFINE §3.3.1 defines 𝒜_Y as the commutant of {T_V(y_V) : y ∈ Y}
  in B(ℓ²(G_V)), for L-invariant Y, and requires instruments, each acting at one time, to have
  Kraus operators in it. "Per instrument" is a fair reading. 𝒜_Δ is well defined because Δ is
  L-invariant. The plan's G-glob reading is different: it treats "the whole record" across cuts
  0–10 as one readout with one constant. That is not an instrument in the §3.3.1 sense (see N1).
- **Owner ruling.** #1049 c.6624263637 is quoted correctly via A5-LA §6 Q1: 𝒜_abs is the baseline
  and 𝒜_C is a "legitimate conditional alternative". The plan respects the ruling. 𝒜_Δ is
  evaluated, not adopted. C9 is not planned, no premise is adopted, and the scope is the finite
  ring. hzm REPORT-r3 §4.2 item 2 and §4.4, reassess REPORT-r5 §2.2 / §7.6 (V-7), SM:96,
  Substratum:270–272 and the predecessor's RESULT §6 item 4 / AW-OFF-1 are all cited accurately.

## Findings

**B1 (blocking): the answer is fixed at planning time by existing records.** Three facts settle it.
1. A5-LA §3.3.1 (line 388 at `origin/main`) already records that the single-site velocity
   x(t) − x(t−1) is invariant under the common shift (c,c) but not under (c,0). So the velocity is
   in 𝒜_Δ and not in 𝒜_C. On the C side, the whole difference between the two classes is the
   uniform velocity coordinate u = b − a, which is the coordinate of C/Δ.
2. Δ (a = b) lies inside O-K, the kernel of the characteristic map (p,c) ↦ (r,ℓ). This is
   predecessor RESULT §3 S2. The predecessor records H-BLIND for O-K (§3 S4). So quotienting by Δ
   removes nothing that any mover density depends on, H included. H's offset coupling is through u
   alone.
3. On the support, p = 0 at cut 0. The predecessor's own formula is
   Φ^H_{−6} = n(d_{−6}+u) − n(κ+u) (RESULT §4 S7(b)). Its two arguments are exactly the G-pair
   𝒜_Δ readouts c − p of the cut-0 pair at −6 and of the declared cut-0 pair at −5. So H is
   decodable under 𝒜_Δ at G-pair with A = {−6}, by inspection. The value at −4 follows through the
   cut-2 record, as under 𝒜_abs.

Also, the predecessor's own 𝒜_C collision witness, offsets (0,0) against (0,1), differs by a
non-Δ element. Every c − p readout separates the two. My exhaustive scratch check (3·2⁸ support
points × 18 offsets in O-U ∪ O-K, three cuts of K) gives the same Dec_H pattern under 𝒜_Δ at
G-pair as under 𝒜_abs: ∅, {−3} and {−8} collide; {−6} and {−4} decode. The planner's probe found
the same. So rule 3 (D-SYM-SUBTRACTABLE) is a foregone conclusion. Rules 4 and 5 can be reached
only by an error. The S7 pressure test is aimed at D-SYM-COLLIDES, a branch that is excluded
before execution.

**B2 (blocking): the productivity test is not met, and the classification is overstated.** The
§1 claims ("either outcome changes what a G3-C argument from offset blindness must supply") and
the §8 reading of D-SYM-SUBTRACTABLE are already implied by B1(1)–(2):
- a σ_c gauge quotients only by Δ;
- Δ ⊆ ker(r,ℓ);
- so a physical amplitude-scale gauge cannot supply the u-quotient on which AW-OFF-1 operates.

The S6 generalization is just as immediate. For any (N,q), u is the c − p reading of a blank pair
(it needs no inverse of 2). The static subgroup {(c,c) : (κ−2)c = 0} is hzm §4.2 / A5-LA N8′. The
plan fixes no productivity test (§A.31 DFS form), and its expected output would be
CONFIRMING/ELABORATING at most. Execution would spend reviewer and owner bandwidth on a
coherence relabelling. §A.47 item 2 counts against starting it while a higher-yield question
(B3) is unstaffed.

**B3 (blocking, reframing required): name and plan the question that is actually open.** B1
reduces the readout-class hinge for vacuum offsets on this class to one coordinate: can the
observer register the uniform velocity u (the C/Δ coordinate)? That is a same-site, two-slice
comparison, which 𝒜_C excludes and 𝒜_Δ includes. The open, higher-yield question asks which side
the framework's own observer falls on. This is V-7 (reassess-1049 `REPORT-r5.md` §2.2, §3 row
"Embedded-apparatus readouts automatically relational", §7.6 remediation row V-7: "a paper
derivation, independently reviewed, or a counterexample"; #1049). It is also the first named gap of
hzm-energy-sourcing `REPORT-r3.md` §4.4: "an established derivation that the SM §4.1 observer
registers only shift-invariant functions". A concrete finite, decidable form:

  On the 32-site 𝔽₃ ring (linear rule as a conditional model), add apparatus sites that coevolve
  under the same rule and carry the same unknown O-U offset as the system. Records are formed only
  by rule-generated propagation into the apparatus region. Under a stated terminal read model, fixed
  in advance with its own status, decide whether the joint statistics of apparatus-referenced
  readouts can depend on u, which would put them in 𝒜_Δ or larger and refute V-7 on this class, or
  are u-independent, which would put them in 𝒜_C and give V-7 a witness on this class only.

The candidate mechanisms named in advance as controls should include:
- the cross-time slot comparison by which the predecessor's record already decodes u (cuts 3 and
  4 give 2u);
- the edge values of localized offsets (predecessor S2, O-V edges r = −a, b), which supply a
  u-free reference only where an offset has an edge.

The terminal-read model is the hard part. It must not assume 𝒜_abs at the apparatus, which would
be circular. It must not adopt an embedded-apparatus principle as a premise. Any choice must be
labelled and its status stated (§A.29), and the question must stop if no model is sourced from
Main §1.4 or SM §4.1. A negative result must be scoped to the class tested (Bridge and no-go
scope). This question belongs to #1049 (V-7), with #873 G3-C as its Goal link. It needs its own
owner authorization (§A.45 rule 3).

**N1 (non-blocking, moot under REJECT).** G-glob, "one common constant" over cuts 0–10, is not a
§3.3.1 instrument class. Instruments act at single times. Because Δ is L-fixed, a multi-time
common constant is consistent, but it is a readout class outside the definition. That triggers the
plan's own §8 stop ("readout class outside {𝒜_abs, 𝒜_Δ, 𝒜_C}"). G-cut is the largest per-time
reading.

**N2 (non-blocking).** The proposed gauge (SM:96, Substratum:270) is affine, x ↦ λx + c with λ a
unit, not translations alone. The plan models it as σ_c only. For H this makes no difference,
since n(−x) = n(x). A successor should state the restriction.

**N3 (non-blocking).** Decision rule 2 calls STOP-LATTICE "issue no Q-H label". The lattice is
already fixed by the 2×2 matrix, so the rule is vacuous. That is harmless, but it is a sign that
the outcome is predetermined.

## Required changes

1. Withdraw this plan as a successor. Do not seek execution authority for it.
2. If AW-OFF-1 is to be sharpened at all, record B1's three-line argument in the next result note
   as an ELABORATING observation, with no execution round. It should cite A5-LA §3.3.1:388,
   predecessor S2/S4/S7(b), and Δ ⊆ O-K.
3. Draft the V-7 plan of B3 under #1049, with Goal link #873 G3-C. It needs:
   - a terminal-read model stated in advance with its status, and a stop if it is unsourced;
   - controls including the cross-time slot route and the O-V edge route;
   - an invariant→checkpoint table (§A.41);
   - a preregistered rule whose outcome is not fixed by inspection;
   - a productivity test fixed in advance.
