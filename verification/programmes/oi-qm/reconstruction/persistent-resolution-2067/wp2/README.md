# Records available to an embedded observer

**WP-2 • #2076 • WIP / unverified.** Codex is the sole writer under
[the scoped authorization](https://github.com/amaybaum/incompleteness/issues/2067#issuecomment-8131978672).
This is an exposed, non-blind investigation. Its work and personnel
are excluded from any claim of a blind first reading of this material.
The previous checkpoint is 0afea1c2ddbabf126ee3619d27bbb4538d9b4e6e.
No change to an adopted premise or manuscript is proposed.

Start with the [consolidated scientific assessment](ASSESSMENT.md).

The question is whether a receiver can simulate **all** accessible
preparation records given the received draw, and whether the dynamics
of a physical world forces that property. Require a common causal
simulation through the stated interventions. A reachable extra
distinction refutes the claim. Check the same condition after renewal,
including silence and any access acquired later. Require matching
upper and lower bounds to call an error sharp. An unsupported physical
input stops the claim at a conditional result.

| File | Question and evidence |
|---|---|
| [Statistics](STATISTICS.md) | Results A and B, proof from one anchor, a failure with separate tests and the independent two-sample calculation |
| [Bounds](BOUNDS.md) | Sharper constants under joint processing and under transport of the actual sample |
| [Clocks](CLOCKS.md) | Result C, general report laws, the integer carry and the difference between a numerical timestamp and a causal deadline |
| [Physical mechanisms](PHYSICS.md) | Counterexamples with recycled work registers, a finite-origin obstruction and a release with irreversible erasure |
| [Steady source](SOURCE.md) | Slot timing, adaptive calls, the causal cut and an attack using one shared bit |
| [Finite active implementation](FINITE.md) | Vacuum initialization, private switch to a fresh tail, bounded activity at a fixed dyadic setting, matched negative control |
| [Reversible update](REVERSIBLE.md) | Invertible embedding, consumption of blank tracks and recovery by an enlarged observer |
| [Control and geometry](CONTROL.md) | Distortion, renewal, accumulated effects, stable geometry on bounded regions and an exact affine channel bound |

## Local replay

Run inside this directory with Lean 4.33.0, Node 24.22.3 and
Python 3.12. No additional packages are needed. Routine GitHub CI does not run these
specific modules.

~~~sh
for file in *.lean
do
    lean -j1 -M2000 -DwarningAsError=true "$file" || exit 1
done
node verify.mjs
node source.mjs
node finite.mjs
python3 -I -B crosscheck.py
~~~

**Formal boundary.** Cost checks a rational complementary path budget
given step and triangle bounds, a histogram identity, equality at
zero variation and assembly of common rows from vanishing local
variation. Clock checks finite nested shell counts and positivity,
the two endpoint inequalities given contraction, a row refresh
calculation and the rational limiting inequality given arbitrarily
small input gaps. The nine reports in these two files use only subsets of
propext, Classical.choice and Quot.sound. Neither file formalizes real
measure disintegration, Markov minimax optimization or the physical
premises. Those are written arguments. The exploratory checks do not
certify the theory.

**Reconstructed evidence.** The two named attachments were unavailable.
The original grid was itself described as reconstructed. The following
integer calculations use newly specified cases. Matching counts do not
authenticate or reproduce the contents of either unavailable file.

| Check | Grid and control | Count |
|---|---|---:|
| Prefix | All setting and threshold bins at depths 0 through 7 in eight signed integer blocks. Check output support, every tail and complete coverage. | 174,760 |
| Noisy flag | Four depths, sixteen commands in units of 1/32, five noise pairs including one ternary report, five input separations on a 256-bin grid. Check carry, source and target gaps and two update rules. | 1,600 |
| Capped clocks | Every binary report table on depths capped at 2 through 9. Direct threshold enumeration and comparison with the shell sum and the zero-jump criterion. | 1,020 |
| Two samples | Thirteen origins and nineteen separations in sixteenths. Count intersection of translated squares and check shared read tails. | 247 |
| Partitions | All ordered compositions of 16. Check the peak bound and the integrated bound by integer squaring with sign control. | 32,768 |

The quarter-shift example additionally tests the projected bit
permutation on every input and threshold bin of a 64-point grid.
The full-record increase is 30/64 at the specified finite pair.
The script throws before reporting on any control mismatch.

## Further evidence and its limits

The six Lean modules together print 24 axiom reports. Expected
dependencies are subsets of propext, Classical.choice and Quot.sound.
The following boundaries supplement the two original modules.

| Module | Kernel-checked part | Additional written step |
|---|---|---|
| Partition | A bound from the three width contributions and the sharp per-partition peak inequality for integer lengths totaling $4h$, with the sub-unit geometric tail represented by one final unit | Flow decomposition, averaging, the integrated simulator estimate and limits |
| Deadline | Sliding-window sum identity, the $2E$ adjacent-cell bound and constancy at zero error when the fine window exceeds a common integer score denominator | General events and continuous probabilities use the direct continuity proof |
| Source | First mismatch conditional on the local update, diagonal disjointness, time arithmetic, response recurrence, signed carry and induction given a cone-preservation step | Physical neighborhood, purge assumption, independence, stationarity, trigger and exterior simulation |
| Belts | Two inverse identities for arbitrary work updates and exact forward work from an incoming blank half-track | Finite range, resource availability, directed access and attacks |

**Finite transmission checks.** source.mjs compares the local update
with a receiver given only the accepted packet. It varies five signed
integer parts, all eight three-digit fractions and all triples of
three-bit candidate thresholds. Eight fixed request masks and one
adaptive rule give 184,320 cases. Two backgrounds for unused bits give
368,640 traces, all over six slots. The termination protocol here is
a finite observation budget. Two leak controls and eight reversible
work-register cycles are checked separately.

finite.mjs tests continued service with private activity lengths of
one, two and three. Two independent four-bit words are enumerated for
each of 40 signed settings, with three schedules including preemption
and a second request depending on a previous digit. There are 30,720
cases, with 2, 10 and 28 settings at the three lengths respectively.
The script computes the least active set, then initializes that private
circuit. The signal-dependent switching point is checked internally
and is absent from the receiver's transcript. A visible switch is a
negative control. Both scripts check finite circuits. Neither simulates
an infinite stationary world or a universal constructor.

**Separate arithmetic check.** crosscheck.py uses exact rational
histograms and piecewise integration separately from the JavaScript.
It checks 132 marked pairs, 243 ternary clock contrasts, 15 symmetric
flag radii, ten shared-bit selection comparisons and 144 affine
channel densities. Nine independent noisy reads of one flag at bit
error probability $1/4$ yield joint TV $59123/65536$ between its two
possible values. These are deterministic finite cases and existence
examples. The affine minimax lower bound remains a paper proof.

See [the investigation record](REVIEW.md) for independent first
attempts, corrections, scope and remaining verification work.
