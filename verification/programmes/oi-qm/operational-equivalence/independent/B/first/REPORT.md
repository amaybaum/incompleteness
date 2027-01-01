# B | Reachable joint records | OE-WP2-20270101-01 v1

**Status.** Independent preliminary AI result. The abstract substitution
implication, a conditional converse and a transfer rule for a separately
specified execution were checked in standalone Lean. Exact finite examples
test the premises. The physical instantiation is untested. No scientific
acceptance, independent review or joining of apparatus is claimed.

**Exposure.** I used my brief, the common prospective protocol, the public
source index and the two screened Lean inputs from #2093. The supplied
digests passed their manifest check. I saw the public setting for A in the
protocol and no other participant's return, private work or probe choices.
I did not test a proposed ring implementation, a directly prepared versus
physically selected pair, or a cross-model identification. The joint
comparison belongs after the first seals and published mapping.

## What was proved

In `Reachable.lean`, namespace `Joint`, fix one `Model`. Its carrier P may be
a disjoint union of weighted joint preparations at different cuts. Use
observable type, clock, installation and controller information as explicit
coordinates or restrict a comparison to one public context with those
settings fixed. A tag in P alone does not make it observable. A missing
operation is different from an enabled operation returning failure.

Let Rch be any reachable predicate. The mathematical inputs are p and q
in Rch with the same mass m and the same vector w of predeclared joint
probe weights. No dependence on future tree agreement enters `Same` or
`Matched` (lines 43–47). Supply the following local facts.

| Premise | Evidence required at the same physical cut |
|---|---|
| `Menu` | At every matched pair both the intervention menu and the terminal menu agree, including timing and resource restrictions. |
| `Branch` | For every common action u and every visible b, the two actual subnormalized updates K have equal mass and equal w. This includes every accessible output, spectator, clock and returning system in the chosen description. |
| `Closed` | At positive updated mass r, the normalized posterior exists, belongs to Rch, has mass one and has weights w(K)/r. |
| `Composition` | A leaf is legal exactly for an available terminal. A step is legal exactly for an available action with legal children at all positive posteriors. |
| `Coverage` | Each common terminal test has the same weight for each reply at every matched pair. |
| `Balance` | Reachable mass is in [0,1]. Each legal one-step or terminal table has nonnegative weights totaling the incoming mass. |

`Joint.reachable_joint_records` (line 222) proves that each finite tree is
legal for p iff it is legal for q. If legal, both **entire ordered lists of
weighted complete records are equal** and have nonnegative entries summing
to their respective input masses. The theorem covers rational weights,
finite common report and reply alphabets with complete, duplicate-free
enumerations, and arbitrary sets of actions, terminals and probe indices.
An absent report can be padded with zero. Different subtrees can have
different lengths. Each path records every action and report in order,
then the terminal test and reply. An observed timeout, loss or failure must
be represented within these alphabets. The empty continuation must be made
available as a tally terminal if an experiment may stop without reading.

The proof of `transfer` (line 101) transports legality in the forward
direction simultaneously with table equality. At a leaf, use menu and
coverage. At a step, transfer the action, then use the branch premise to
match the mass r of each report. If r is positive, `normalized_match`
divides both updated vectors by that same r. Recur at the reachable
posteriors. Prepend the action and report to each child record and multiply
its weight by r. Concatenate in the common report order. If r is zero,
both blocks are empty. Any event confined to them has weight zero and no
posterior is evaluated. `valid_records` (line 191) separately proves sign
and mass conservation by summing the blocks, using unit posterior mass.
Reverse the inputs for the other direction of legality. For positive
incoming mass m the conditional report probability is r/m on both sides.
The same division gives conditional record probabilities. Incoming mass
zero gives a zero measure. Equality of table entries implies equality
after summing over any event or discarding an internal controller log.

### Execution and interpretation

`Composition` checks legal trees. The recursion for `records` also makes a
specific assumption about the physical law of repeated use. To make that
assumption auditable, `Realizes` (line 408) takes an independently given
execution score for one preparation at a time. A leaf must score its
actual reply table. A step's score must be the sum over positive reports
of updated mass times the child's score at the actual posterior, with the
report prepended. This is the law of total expectation on an adequate
joint state. It compares no two starts. `realize_table` proves by induction
that any such score is evaluation against the constructed table.
`realized_scores` proves equality for every rational scoring function,
including event indicators. These scores only analyze already observed
records. They grant no additional physical probes. The algebraic equality
uses no sign premise here. Balance is still required for an interpretation
as probabilities.

Realization can fail if an implementation silently refreshes a reused
auxiliary in the model. For example, two fair recorded tosses match at
each marginal while reusing the same stored fair bit gives 11 with
probability 1/2 and independent replacement gives 1/4. A projected
memoryless coin table has the wrong second conditional law for reuse.
This observation is an additional analytic check of the execution
hypothesis. The fix is to carry the memory in the actual state and derive
its conditional transition, or establish an actual independent reset.

Each application has a fixed resource model. A finite horizon can be
encoded by a countdown in P that disables further actions at expiry.
The result then ranges only over trees passing that bound. If even
impossible outcomes must have installed circuitry, cost all required
circuitry before use. A common externally restricted set of trees can
be intersected with the proven set of legal trees. A state-dependent
global scheduling constraint may require an enlarged controller state
and a fresh composition proof. Private randomization needs the same
law on both sides. A finite independent choice can be represented by
a coin step with subsequent projection of its internal log. Correlated
auxiliaries require joint dynamics. No claim here covers an infinite
protocol, an unverified irrational-weight instance or a change of device.

### When a converse holds

The additional theorem `reachable_iff` (line 349) makes the reachable
criterion two-sided under stronger access. With closure, composition
and balance fixed, assume `Access` (line 255) and decidable report and
reply equality. There must be a uniform legal immediate terminal for
each coordinate at every reachable cut, including a tally for mass.
A distinguished reply must have the corresponding weight. Null updates
must give zero probe weights. These are extra premises of the converse.

Under those conditions, equal legal trees and equal tables at all
matched pairs are equivalent to Menu, Branch and Coverage together.
An action followed everywhere by the tally recovers its availability.
A terminal tree directly recovers terminal availability and reply
weights. To recover one output coordinate, choose its immediate test
on every child. Sum the records with first report b and the designated
terminal reply. `recover_branch` (line 318) proves the sum is that
coordinate of K. A positive mass cancels the posterior normalization,
and a null block uses the explicit zero premise. This argument never
inserts an inaccessible starting law. A coordinate requiring a delayed
acquisition, a missing detector or a different installation does not
automatically satisfy Access. The forward theorem needs no such uniform
test. The converse uses equality of the canonical tables, with the common
enumeration fixing the order.

## Scope of the two starting results

* `Retain.Adaptive.protocolIff` (Closure lines 731–739) uses all normalized
  laws on a complete enumerated microscopic carrier, one fixed kernel,
  a common action menu and the specified tree language with listed
  readings and no additional terminals. Its equivalence is with
  invariance of the affine span under each reported pullback. In
  `predictIffSpan` (210 onward) testing every point law and mixing all
  laws allow the descent from preparation functions to microscopic
  functions. A verified full-space closure certificate can imply
  sufficiency for a subset using the same machinery. A failure of
  full-space closure need not yield a reachable witness. The bounded
  word result also has its own fixed kernel and menu hypotheses.
* `Retain.exactSpan` (Replace lines 88–94) works on the given preparation
  type with its ordered commutative ring and positive division, a common
  mixer for every allowed scalar between zero and one, and affine laws
  for each listed statistic and the target. Its span contains constants.
  It needs no point masses. A physical randomizer must realize that
  mixer with the same accessible flags, resources and reference.
  Arbitrary conditional probabilities are ratios and need not be
  affine. A fixed branch weight is a better candidate when linearity
  of the physical update is established. No such mixer was supplied
  for A. Neither starting theorem is imported by this proof.

A separate exact counterexample uses six preparations of (X,H,W).
For each of the pairs (Pr[X=1],H) equal to (1/4,0), (1/2,1), (3/4,0),
take each fixed W in {0,1}. Read X at a terminal, or report H and reset
to the first preparation. The retained X frequency predicts every
continuation on this family. H is constant on each fibre, and after
the first action the law is fixed. No point mass is a preparation.
The report-one weight 0,1,0 cannot be affine in the X frequency.
The half mixture of the two extremes at W=0 has X frequency 1/2
and H frequency 0, absent from the family. Full-space point laws with
the same X and opposite H also distinguish immediately. Thus both
stronger necessity arguments would overreach here.

## Exact diagnostic experiments

These are stipulated bit devices, independent of A. The normalized
inputs are all 36 equally weighted unordered pairs with replacement of
the eight (X,R,H) states. The pair selector is inaccessible thereafter.
The test scales are zero, one half and one, giving 73 distinct weighted
inputs. The positive posterior domain needs only the normalized family.
The same operations are enabled throughout. Each action takes one tick,
reports either a nondestructive sample of X or R, a fresh independent
fair coin, or a deterministic idle zero, then flips R once. H stays
isolated. The timeout label 2 has weight zero. Terminals read X, R or
the simultaneous AND of X and R at the current cut. This diagnostic assumes
no controller bound other than a finite tree. The tests do not cost
or implement any ring hardware.

J0 retains m and the two bit-one weights x and r. The equally likely
00,11 pair and the equally likely 01,10 pair of (X,R), both with H=0,
give the same J0. The terminal 11 weights are 1/2 and 0. Reporting X=1
has probability 1/2 in both, yet the updated weight of R=1 is 0 versus
1/2 because R flips. Reporting X=1 followed by reading R=0 has weights
1/2 and 0. The conditional final probabilities are 1 and 0.

J1 adds the physical coincidence weight c. It reconstructs the four
joint weights in order 00,01,10,11 as
`(m-x-r+c, r-c, x-c, c)`. Every diagnostic action, free reference
evolution and terminal acts on that marginal alone. Conditional
selection among the two equiprobable atoms leaves one atom or both.
Consequently the positive posterior family is closed, and the forward
argument applies at every finite depth. This last model identification
is by direct reasoning and enumeration, separate from the abstract
Lean proof. One added binary terminal frequency is minimal by count
of added probes relative to J0 and this menu. Zero additions fail by
the copied and opposite pair, and one succeeds. This gives no bound
on discarded history in another setting.

For genuine loss take the copied pair with H=0 and the copied pair
with H=1. Their microscopic events H=1 have probabilities 0 and 1,
while J1 agrees. A fixed (1,0,0) input instead has X frequency 1
versus 1/2. Opening a new H port breaks the repair, with report-one
probabilities 0 and 1. Its inclusion as an operation would require
a new test on the enlarged menu.

| Exact check | J0 | J1 |
|---|---:|---:|
| Distinct unordered matched pairs | 128 | 96 |
| Pairs with an updated profile gap | 32 | 0 |
| Pairs with a terminal gap | 32 | 0 |
| Pairs distinguished by one adaptive tree | 32 | 0 |

The script checks 876 input, action and report combinations, including
424 positive updates. The adaptive tree reports X. After zero it reads
R. After one it tosses a coin, then reads AND on zero or X on one.
The copied start has three positive complete records of weights
1/2, 1/4, 1/4. Zero replies and different lengths are retained in
`check.json`. This enumeration alone tests one adaptive tree.

### Further attacks and smallest local corrections

These finite countermodels isolate different mistakes. Their small
numerical witnesses appear in `check.json`. These are direct tables and
hand arguments, separate from the enumeration of the joint device. The
minimality proof above
applies only to J0 and J1.

| Omission | Failure | Local correction to test |
|---|---|---|
| Availability | Two starts differ only in H. Both idle. Only H=1 permits unlock. All common trials can agree. | Include the observable enable flag or establish the same menu. |
| Branch mass | Report-one rates 1/4 and 3/4 can both reset to the same posterior. | Carry total mass of every branch, including failures. |
| Branch association | Fair Y and output X' = Y xor H give both marginals fair for each H. The event Y=1 and X'=1 has weights 1/2 and 0. | Retain the reported, branch-weighted read, including its outcome label. |
| Posterior closure | Audit only tick zero. A step advances to tick one preserving hidden H and visible X=0. The tick-one port then reports H with probabilities 0 and 1. | Add reachable positive posteriors and recheck there, or bound the claim before the port opens. |
| Terminal coverage | Constant visible X and identical idle actions do not control a terminal H read with rates 0 and 1. | Include that read in the comparison or justify its physical exclusion. |
| Legal composition | Both u and v are individually allowed, but only one controller admits installation of schedule uv. The local menus alone miss this asymmetry. | Include residual controller constraints and prove composition, or restrict both to a common verified schedule class. |

## Checklist for the later join

The first missing physical premise is a jointly specified reachable
family and a map of A's executable probes to the weights. For each
setting list the preparation law and allowed conditioning, the command,
installed reference and its free evolution, reachable clock and resource
states, accessible outputs, and every route by which waste might return.
Use separate carriers or a tagged union for distinct outputs. Carry the
same flag and timing convention under replacement.

Derive each action's actual transition and all terminal weights from
that one apparatus. Show sign and total mass before any normalization,
then test every matched pair for menu equality and branch equality.
Verify positive closure after each filter, cost the remaining controller
and show execution factors through the stated joint posterior. Treat a
direct preparation and a selected preparation separately until both
the conditional joint law and overall selection rate are compared.
A reset, replacement port, later contact or correlated auxiliary needs
a separate permitted intervention or a demonstrated exclusion. Without
these premises the result is conditional even for a single pair.

## Reproduction and corrections

With Lean 4.33.0, its Std library and Python 3, run `bash replay.sh`
in this directory. The script checks both outputs under separate
28-second limits, with one Lean worker. `axioms.txt` lists only
propext, Classical.choice and Quot.sound for the printed theorems.
I inspected the two screened baseline files without recompiling them.
The reference revision for both is
`4571d4065a3f3da1aeb09304954bade41599c197`.

The initial library probe found unavailable helper names for rational
order and list congruence. The final proof uses the available order
lemmas and function extensionality. The first converse draft left two
zero-addition goals and failed to rewrite a dependent reply equality
under an unfolded tag. Explicit rational zero lemmas and transitivity
through the isolating sum resolved these errors. The successful clean
checks supersede those draft failures. The additional access converse
and independent execution rule strengthen the originally planned
forward test. No physical counterexample was used to change a probe
after the diagnostic calculation.
