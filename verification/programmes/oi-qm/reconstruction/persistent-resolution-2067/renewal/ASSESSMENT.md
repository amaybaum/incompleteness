# What can an observer renew?

**WP-2. Non-blind scientific assessment for draft
[#2076](https://github.com/amaybaum/incompleteness/pull/2076)
under #2067.** The answer is conditional on the physical law,
target and initialization. All distances below are total variation
(TV), the supremum of event probability differences. A gap $D$
means optimal equal-prior success $(1+D)/2$ given the requisite
tests. Persistent resolution means the supremum gap tends to zero
with the separation, uniformly over the permitted experiments.

## 1. Scientific verdict

An observer can keep constructing equipment indefinitely yet have
access to only one noisy view of a particular physical quantity.
In a binary wave on an infinite lattice, this can happen even
though the whole configuration contains the exact quantity forever.
We prove a bound against every intervention within a growing causal
region. The proof allows the receiver to observe both physical slots
of every site there. One pre-positioned control, at a distance chosen for
each test, can defeat it. The initial spatial reach of the
apparatus turns out to matter as much as the later operating time.

There is no universal deduction of the restriction from OI.
Even in this example the target is a deliberately chosen physical
difference of two streams. Its conditional signal law is derived
from an iid fair world. We have no autonomous means of setting
that target to a requested real value with the same protected law,
and no proof that the wave supplies a ready receiver. For binary
linear targets with full raw access the same fair world has an
obstruction to any informative response **with continuous
supremal discrimination over the full raw trace**. A suitably
coarsened individual reading can still be continuous.

The proposed countable-state obstruction is **correct**. It
concerns all setting-dependent information jointly. A finite
write correlated with an infinite background can leave a
statistically uncountable input to later experiments. The
earlier adaptive sampling characterization is also correct
when delivery is predictable and support escapes are accessible.

## 2. Three physical tests using the published update

We use the binary cubic instance in the base references specified
in [NATIVE](NATIVE.md). The infinite-lattice analysis does not
assert that a finite torus supplies an infinite stream. Let
$Y_t$ be the current bit at the origin. In the independent fair
initial law the sequence is iid because each new observation
has one new outer bit entering with coefficient one. The following
tests distinguish an ensemble label, an actual internal quantity,
and access to its source.

| Physical condition | Consequence for one unknown setting |
|---|---|
| Write one bit indicating whether a background uniform is less than $x$ | The whole prepared field has TV $d=\lvert x-y\rvert$ on the unit parameter interval. One site streams an exact uniform on $[x,x+1)$. |
| Retain the actual setting under a reversible update, even at an unknown finite tick | The full-state gap is one against almost every alternative in the sense of at most countably many exceptions per reference. This does not give the observer a global snapshot. |
| Use the relational quantity in the unedited fair field with fixed initial receiver reach | The complete permitted experiment is equivalent statistically to a short uniform of width $2^{-L}$. Its gap is $\min(1,2^L d)$. |
| Allow initial reach to grow without bound between tests | A single distant reset and two timed local readings separate $0$ and $2^{-j}$ perfectly. |
| Supply indefinitely many biased layers or independent comparison tags | One site can access an unlimited stream. The additional information is already in the initial ensemble. |

**How the protected example works.** Write
$Z=Y_0+0.Y_1Y_3Y_5\ldots$ in binary. Each bit of a second stream
$V$ is the bit that would arrive at an even date $r_j=D+2(j-1)$
after clearing the corresponding initial current at $r_j e_1$,
where $D\ge2$ is even. These are functions of the initial
configuration. Under the fair law $Z,V$ are independent uniforms
of widths two and one. Conditional on the actual difference
$X=Z-V=x\in[0,1]$, $Z$ is exactly uniform on $[x,x+1)$.
This defines the conditional versions used for each label.

The rule has an outgoing solution $b_{v_1-t}$. Adding it can
toggle chosen exterior digits of $V$ while leaving the entire
growing receiver record unchanged. If the observer starts within
radius $R$ and can reach radius $R+t$ by time $t$, only
$L=\#\{j:r_j\le R+1\}$ such digits can affect even the enlarged
readout. Equal histories cause matched interventions, so an
adaptive construction inside cannot change the comparison.
Reading the first $L$ digits and $Z$ attains the bound for
the granted receiver. A single snapshot at tick one suffices
for the worst pairs, with further time allowed for processing.
When $L=0$ all permitted histories have a common statistical
simulation from $Z$. At positive finite $L$ extra information
is available and resolution still holds. See [CONE](CONE.md).

An earlier helper can violate this protection. A single
preloaded bit, itself fair at every setting, reveals the needed
comparison when combined with two origin bits. Independent
marginals do not establish independence from the field.
[RETURNS](RETURNS.md) also identifies distributed returns of
one stored bit, prices noisy echoes, and gives reciprocal,
irreversible and nonlinear attacks. The same bit learned
repeatedly need not constitute independent evidence about
the parameter of its distribution.

**A limit on the positive example.** With raw passive records
and a target whose digits are finite XORs, the fair conditional
laws are uniform on translated subgroups. Either a change in
the initial bits preserves every permitted reading or already
some finite joint trace separates the two fibers perfectly.
On an interval, persistent resolution therefore forces *zero*
information for such targets. Ordinary subtraction in $X$
uses binary borrows and escapes this dichotomy.
[VISIBILITY](VISIBILITY.md) identifies the assumptions. Neither
binary linearity nor the physical choice of that real difference
is derived from observer limitations.

## 3. The difference between precision and fresh information

Let $h=2^{-L}$ and use a common subsequent channel. The following
are statements about output distributions at each setting.

* With a **fixed** finite $L$, one short uniform always gives
  a width-one draw by a random discrete offset. No mechanism
  giving this first draw exactly can also provide a second
  conditionally fresh one with positive probability, even using
  all of its additional input for the decision. The first output
  channel is unique up to null sets. Under predictable delivery
  a separate argument excludes occasional pairs even without
  guaranteeing the first. For two approximate outputs the optimal
  worst-case TV error lies between $\max(h/8,h^2/6)$ and $h/4$
  on the unit setting interval. It is exactly $h/4$ on the full
  translation line. See [COPIES](COPIES.md).
* With a **random** publicly known $L$ having probabilities
  $\Pr(L=j)=2^{-j}$ for $j\ge1$, two exact independent outputs
  are possible. Given $j$, generate a uniform complementary
  spacing with digit $j$ set to one. Add its preceding prefix
  to the short draw to get the smaller output. Add the spacing
  to get the larger, then order randomly. The binary intervals
  tile the required rectangle at every spacing. Independence
  holds for the returned pair averaged over the original reach.
  It does **not** hold given the announced reach. An adaptive
  use treating the pair as fresh even conditional on that extra
  record would be unjustified.
* For the abstract short-interval experiment over the real line,
  $\Pr(L>k)\ge2^{-k}$ for all $k\ge0$ is necessary and sufficient
  for that pair simulation. [PROVISION](PROVISION.md) gives
  the general $n$-draw tail criterion. Over the unit interval the
  sharp lower bound for a **single chosen cutoff** is
  $\Pr(L>k)\ge 1-\sqrt{1-2^{-k}}$. The [cutoff construction](CUTOFF.md)
  realizes equality for each specified cutoff with a finite-mean
  law. For example, up to $1/\sqrt2$ of the runs can use level
  one, compared with $1/2$ on the full line. It remains open
  here which bounded-domain laws work simultaneously at every
  level. Thus finite mean reach can suffice for two outputs even
  though a finite mean of $2^L$ cannot.
* Any one finite-almost-sure independent reach has gap
  $\mathbb E\min(1,2^Ld)$, continuous at zero. No channel from
  it can supply arbitrarily many independent draws of the same
  setting. For families of such experiments the precise condition
  is uniform tightness of $L$. The optimal Lipschitz constant is
  $\sup\mathbb E 2^L$.
* A closed class of finitely branching setup policies, with a
  finite footprint at each finite stage and almost sure completion
  at every setting and policy, gives a uniform tail by compactness.
  [SETUP](SETUP.md) permits correlations with the field and tests
  selective admission. A menu of arbitrary finite programs need
  not be closed. The fair lattice can provide a geometric index
  internally. It does not thereby position distant instruments
  before observation starts.

These results compare statistical experiments. Their exact
channels need not be implementable by the native mechanism.
Even a perfect downstream simulator cannot renew an independent
input from the same physical source without the required initial
information or a new access path.

## 4. Countable preparation and the origin of the law

**Independent verification.** The uniform tail step in the
proposed proof can be justified by common refinement of finitely
many coordinate partitions. The sum of the separate positive
variations is bounded by the TV length. A second proof uses the
fact that one decoder label can pay for at most one exiting
strip of a fine grid. A third formulation in [ENCODING](ENCODING.md)
weights decoder atoms by the variation of the input laws.

* Finite total TV length already fails on any interval. An exact
  countable encoder with a finite Lipschitz constant exists on a
  menu in $[0,1]$ **exactly when its closure has measure zero**.
  Dense dyadics fail, and an uncountable null menu can work.
  Exact countable codes can be uniformly continuous with
  modulus arbitrarily close to linear. The upper right slope
  must still diverge almost everywhere on an interval.
* With $M$ possible intermediate states the sharp uniform
  approximation error is $1/(2M)$ with unconstrained encoders.
  A different smooth profile changes the problem. The translated
  densities admitting countable Lipschitz encoding are precisely
  those with integrable weak derivative, with infimum slope
  $\|f'\|_1/2$.
* At optimal slope one, even an uncountable handoff must already
  determine the actual uniform sample almost surely if that
  sample is obtained by common processing. A setting-independent
  conditional law of the handoff given the sample then exists
  on standard Borel spaces. Neither direction of a statistical
  simulation amounts to a physical actuator.

[HANDOFF](HANDOFF.md) gives a different impossibility. If the
complete handoff allows a countable measurable list containing
the actual initial value, each reference law sees only countably
many such values with positive probability. Reversibility at
an unknown finite time suffices, as do finitely many local edits
in an otherwise reversible evolution. Complete handoff laws
made by finitely changing one countable-site finite-alphabet
background are dominated by one common probability. They cannot
also have this recovery property for uncountably many values.

[LOADING](LOADING.md) gives a finite-alphabet loader that attains
the one-edit *distribution* with a geometric input word, finite
work per run and a local activation pulse. The input command
itself is discontinuous as a function of the setting in TV.
Irreversible erasure, a dormant prepared environment and a release
without a surviving outside clock are substantive premises. Starting
with an actual infinite setting ray, one extension erases its
unused suffix everywhere simultaneously. Finite local deletion
would not suffice for that full-state conclusion. Neither extension
is the unmodified binary update.

## 5. Adaptive sampling, control and geometry

With predictable deliveries of fresh width-one draws, accessible
support tests and no extra information except common tapes,
let $N$ be the delivered count. [RENEWAL](RENEWAL.md) proves
$$
 \lim_{d\downarrow0}\sup_{\pi,\,|x-y|\le d}D_\pi(x,y)
   =\lim_{m\to\infty}\sup_{\pi,x}\Pr_x^\pi(N\ge m),
 \qquad
 \sup_{\pi,x\ne y}\frac{D_\pi(x,y)}{|x-y|}
   =\sup_{\pi,x}\mathbb E_x^\pi N .
$$
These claims use a full interval or the stated dense domain.
Persistent resolution needs uniformly vanishing tails. Finite
mean is unnecessary. For independent quotas one can realize the
exact gap $1-\mathbb E(1-d)^N$ on the unit interval under the
binary wave using finitely many edits almost surely. The previous
steady source permits fresh requests. A single reusable latch
defeats resolution when those requests are unrestricted.

For the abstract short observations on the **full line**, adding
a signed shift to the short sample while retaining the level
does give an exact statistical shift. The gap is translation
invariant, continuous at zero for a fixed finite-almost-sure
level and one beyond unit separation. A bijective control with
a common channel in each direction must preserve it. The earlier
[completion result](../COMPLETION.md) gives affine isometries
on the dyadic line, with extensions $x\mapsto\pm x+b$.
In finite dimension it gives a common positive definite real
form under the stated translation, resolution, coarse visibility
and control hypotheses. Fixing the blank removes the offset.

On the **bounded physical domain** of CONE, its exact gap is
strictly increasing for sufficiently small separations for any
one such reach law. Hence a bijection preserving the full gap
preserves ordinary distance locally. Subdivide a segment into
short steps and apply the same bound to the inverse to obtain
global distance preservation on this interval. Only the identity
and reflection remain. This does not implement either operation
or produce unrestricted shifts of physical settings. Approximate
replacement of a record still requires the stability conditions in
[the earlier control analysis](../wp2/CONTROL.md). Nonlinear
or irreversible dynamics can preserve an upper bound on information.
No inference to general microscopic linearity, quantum probabilities
or complex Hilbert space follows.

## 6. Ranked next tests

1. **Prior apparatus and target choice.** Specify a target and
   a population of physical receivers before choosing a conditional
   ensemble. Trace preparation, actual ready records and all possible
   earlier helpers in that law. Test whether allowed setup histories
   are compact and terminating, or a charged rare event can be
   turned into routine long-range access.
2. **Autonomous intervention.** Build a receiver and its renewal
   in one specified update, including the source of blanks, causal
   placement of detectors, finite-time comparisons, waste and
   changing settings. Try to realize the passive attack, then
   attempt the full spatial distribution needed for a second draw.
3. **Stability and formalization.** Perturb the outgoing symmetry,
   finite-volume returns and preparation correlations. Determine
   the bounded-domain laws admitting exact pair simulation, the
   optimal bounded-domain approximation error and the earlier
   general history coefficient. Formalize conditional laws and
   channel comparisons beyond the discrete components.

The [replay guide](README.md) and [criticism record](REVIEW.md)
state what was checked. The last sharp cutoff extension came from
the fresh reading and follow-up algebra. It has not received
another independent review. These are conditional research results.
No scientific premise is adopted.
