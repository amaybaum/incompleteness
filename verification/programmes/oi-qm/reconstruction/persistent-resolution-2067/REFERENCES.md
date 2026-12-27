# Can the reference be prepared like the signal?

A fixed processor implementing distinct exact translations by taking one
fresh independent classical reference per call needs mutually singular
input laws for the different commands. This rules out the full real
translation group if the references themselves are made by finite changes
to a common countable, finite-alphabet background. The restriction is on
the complete physical input available to the processor. A particular
macroscopic detector need not be able to read the command perfectly.

## What is counted

Fix one processor, the initial signal, the distribution of any other initial
apparatus and a terminal test. The processor can have memory, use additional
randomness, change its internal organization, or destroy its inputs. For each
fixed number of calls it must be one common stochastic channel from the list
of program records to the result. The word of requested labels must have no
other path to that channel. Each record supplied is independent of the
processor's initial state and of the other records conditional on the requested
word. Include timing and accessible correlated data in the accounting.
Independence can fail even with identical one-call calibration.

A reference programmed by $a$ must add $a$ to the signal in every permitted
continuation. This includes words of unbounded finite length. Write
$D(x,y)=\sup_t |p_t(x)-p_t(y)|$ for the binary probability gap. Equal-prior
success is $(1+D)/2$. We need only that the two words below have some fixed
positive ideal contrast for arbitrarily large lengths. Shift-invariant $D$
gives contrast $v=D(0,b-a)$. This is positive for $a\ne b$ under visibility
of all sufficiently large differences. Otherwise the triangle inequality
gives $D(0,k(b-a))=0$ for every integer $k>0$. Prepending the same shifts
and their inverses to every test gives shift invariance. These facts concern
observable laws alone.

## A comparison with one extra command

Let $p=\mathrm{TV}(P_a,P_b)$ in the convention between zero and one.
Draw a word uniformly in random order from each of two inventories.

| Word length | Copies of a | Copies of b |
|---|---|---|
| $2m-1$ | $m-1$ | $m$ |
| $2m-1$ | $m$ | $m-1$ |

The final ideal signals differ by $b-a$ in every ordering.
The same terminal test is used for both inventories and all permutations
at a given length. The analyst can average over words even if the apparatus
has no device for uniform random ordering.

Suppose $p<1$. With probability $1-p$ emit an erasure, and with
probability $p$ emit the correct letter. This more informative experiment
can simulate each requested program law. Take the minimum of the two
densities relative to $P_a+P_b$, normalize that part to generate a common
record on erasure, and use the residuals on revealed letters. For $p=0$
the two laws coincide.

Given the numbers $i,j$ of revealed letters of each kind, their placement
among erasures is uniform in both experiments. Hence the two count laws
bound the total variation of the full physical input, and therefore bound
every terminal probability gap. Writing $B_k$ for the binomial law with
parameters $k,p$, the count laws are $B_{m-1}\otimes B_m$ and
$B_m\otimes B_{m-1}$. For independent $U,V$ with law $B_m$, use
$B_{m-1}(i)/B_m(i)=(m-i)/(m(1-p))$ on the support. The count bound is

$$
 C_m=\frac{\mathbb E|U-V|}{2m(1-p)}
 \le \sqrt{\frac{p}{2m(1-p)}}.
$$

The inequality uses $\mathbb E(U-V)^2=2mp(1-p)$. This tends to zero. Thus
an exact processor with fixed positive contrast requires $p=1$. No
assumption that the stored signal returns to its original microscopic
law was used. Nor was access to the inverse needed in the counting step.

**Finite error.** Suppose replacing any one call by its ideal action changes
the final probability by at most $\epsilon$ in every required mixed sequence
of physical and ideal calls. It suffices to have a one-call operational
guarantee on each ideal prefix and every actual suffix, including its memory
and ancillary state. Telescoping separately on the two words gives

$$
 v \le C_m + 2(2m-1)\epsilon .
$$

For $p=1/2$, $v=1/4$ and $m=32$, the second-moment bound yields
$\epsilon\ge1/1008$. An isolated one-call calibration cannot certify the
mixed-sequence hypothesis. When a source is approached again during
execution, the program supplied to the processor can depend on the
intermediate signal. The independent program model must then be rechecked.

**Lean boundary.** [Counts.lean](Counts.lean) addresses the count inequality
by another argument for arbitrary rational scores in $[-1,1]$ on both
counts, with rational $p$. The operator avg adds pairs of independent trials.
The operator extra gives the difference of the two unpaired allocations.
The count identity equates $m(1-p)$ times the expected score difference
with the expectation of the score multiplied by the count difference.
The second moment and the pointwise inequality $2tdz\le d^2+t^2$ for
$|z|\le1$ give the square bound. Use the score $2f-1$ for a binary
probability $f$. For real parameters the same inequality follows by
continuity of the finite sums, or by the written proof above. The
simulation, independence premise and physical identification are separate.

## Why finite changes restrict the programs

Let $W$ have the same law for every setting on countably many countable-valued
sites. A prepared reference differs from it on a finite set almost surely.
The chosen sites and their contents may depend on the setting, the entire
background and random coins. List all fixed finite overwrites $R_j$ including
the identity. One probability measure

$$
 \nu=\sum_{j\ge0}2^{-j-1}\operatorname{Law}(R_j W)
$$

dominates every such reference law. If $\nu(E)=0$, the countable union of
events $R_j W\in E$ has probability zero. Adaptive selection still misses
$E$ almost surely. There is no assumed common bound on the number of edits.

A family of pairwise singular probabilities dominated by one probability
is at most countable. Their positive-density sets have positive measure
and pairwise null intersections. At most $k$ of them can have measure
at least $1/k$. Thus **uncountably many distinct exact shifts cannot be
programmed this way**. For a fixed register of $M$ sites of alphabet
size $q$, at most $q^M$ commands are possible even with correlated side
data whose marginal is independent of the command. For any finite selection
of commands, condition on that common side data. Simultaneous perfect
discrimination requires disjoint nonempty register supports for almost
every side datum. A known finite command may be supplied as a disjoint
string. Nothing here rules out a countable dense group of commands.

A sharp special case concerns using another copy of the data signal as the
reference. If its complete input law is uniform on a unit interval centered
at the command, shifts closer than one have overlapping inputs.
The processor above is impossible even for two such commands. A hidden
control flag accessible to the processor would change the input laws.

## A separate test on the finite-alphabet lattice

In the fixed-graph linear branch described in *SM*, section 4.1, two slices
evolve by a neighbor sum times a coefficient minus the earlier slice,
componentwise over a finite group. Compare two fixed deterministic additive
pulse schedules of the same duration. A linear update propagates each
pulse independently of the incoming state. Thus at the common deadline
the two outputs equal the same unforced output plus fixed offsets $u_a,u_b$.
This statement follows by induction on time. A single final pulse requires
no linearity. Any additional apparatus claimed as part of these outputs
must satisfy the same offset relation.

If these schedules implement shifts on the **complete preparation law**
$\mu_x$, the translation $\tau$ by $u_a-u_b$ satisfies

$$
 \mu_{x+a}=\tau_*\mu_{x+b},\qquad \tau^q=1
$$

for an exponent $q$ of the site group, including on infinitely many sites.
Consequently $\mu_{y+kq(a-b)}=\mu_y$ for every positive integer $k$.
This contradicts large-distance visibility. [Pulses.lean](Pulses.lean)
addresses the abstract recurrence contradiction and the pointwise two-slice
binary displacement. Passing from points to laws and identifying the
fixed input-independent pulse schedules are written steps. Complete-law
equality cannot be inferred from equality of visible statistics. A different
law for a controlled coupling, a different elapsed time, or state-dependent
feedback requires a new test. No universal exclusion of embedded controllers
or derivation of microscopic linearity follows.

## Context

The independent-program question is related to the no-programming problem
in Nielsen and Chuang, *Programmable Quantum Gate Arrays*, Phys. Rev. Lett.
79, 321 (1997), DOI 10.1103/PhysRevLett.79.321. The quantum gate theorem is
not used here. The proof concerns classical probability laws, a restricted
readout and repeated commuting shifts. No priority claim is made.

Within the repository, the [causal reference analysis](../hobs-causal-reference-resource-914-20261202/SYNTHESIS.md)
motivates including all side records and testing independence. The
[apparatus register example](../../../substratum/continuous-substates/native-apparatus-register.md)
separates a native coupling from the ability to prepare its input. Neither
provides the digit source or the processor assumed here.
