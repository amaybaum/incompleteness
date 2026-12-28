# A restriction on what the unknown quantity can be

The [causal example](CONE.md) uses a **real difference** of two
streams. Is positive but finite resolution typical of a binary
linear observation of a binary linear target? There is a precise
obstruction for a fair world.

## 1. Equal or disjoint

Use the same iid fair initial bits on both slices. Let $T$ take
a configuration to a sequence of target bits and $O$ to all the
passive bits in the permitted observation region over time. Assume
for now that every coordinate of both maps is a finite XOR of
initial bits. In particular this covers every coordinate of the
passive wave trace in any fixed expanding cone, and a target
stored as a ray of binary digits. Fixed offsets can be subtracted.
A physical quantity with numerical value $x$ has the specified
target string $b(x)$, using a fixed binary convention, assumed to
be in the range of $T$. Use the fair conditional law on that fiber.

For any two strings in the range **exactly one** of the following
holds.

1. Some change $u$ of the initial bits has $Tu=b(x)\oplus b(y)$
   and $Ou=0$. XOR with $u$ is a measure-preserving correspondence
   between the conditional ensembles that preserves the entire
   observation. The operational gap is zero.
2. The traces of the two fibers are disjoint. Indeed a pair $s,t$
   with the same trace would give $u=s\oplus t$ as in case 1.
   Each trace set is compact, since the initial product is compact
   and both maps are continuous in the product topology. Hence
   disjointness already holds on some finite set of observed bits.
   Otherwise pairs agreeing on successive finite prefixes have
   a convergent subsequence giving a common trace. If those bits
   can be jointly tested, a finite decision has gap one.

To justify the conditioning even at individual settings, the
initial product is the invariant probability on the compact
group of configurations under XOR. The fibers are translates
of the closed subgroup $\ker T$. Translate its invariant probability
to a given fiber. For any continuous test the resulting integral
varies continuously with the string in the product topology.
Indeed it is continuous as a function of a chosen representative
by uniform continuity, is constant along each fiber and descends
through the continuous closed surjection onto the compact range.
Mixing against the actual law of $T$ gives the initial product
by invariance and uniqueness of the invariant probability. This
specifies a conditional law on every fiber. It also shows directly
that translation in case 1 transports one conditional law to the
other. These are applications of the Haar probability theorem for
compact groups. For a coordinate ray, one just fixes those bits
and tosses independent fair bits elsewhere.

Allow the same intervention class as in CONE. A change giving
zero passive trace has zero difference in the entire permitted
region at all dates. Identical records give identical edits there,
so the difference remains the passive evolution of the initial
change by induction. Additional independent resources and nonlinear
adaptive apparatus inside the region do not evade case 1. Case 2
needs only the joint passive readout. This statement requires the
specified raw access. With restricted detectors an inaccessible
disjoint trace need not give an operational gap one. For example,
query digit $j$ of a directly stored ray with probability $2^{-j}$
and discard the index. The observed bit has probability $x$ of
being one, a continuous statistic even though joint access to
arbitrary initial digits would separate every pair.

On an interval of settings or a dense menu in it, any two values
can be joined by chains of arbitrarily small steps. If even one
pair is separated, at least one step of each such chain has gap
one. Equality of conditional trace laws is transitive. Equivalently
add the hidden changes along the chain. Thus with these assumptions
**persistent resolution forces the readings to be wholly
uninformative**. This is stronger than failure of a Lipschitz
estimate. The same argument works on any domain with these chains.
Disconnected discrete menus and variable observation regions
chosen using the unknown label require separate treatment.

[Visibility.lean](Visibility.lean) checks the involution, the
disjointness implication and the finite-chain argument for arbitrary
index types under the XOR equations. Compactness, the invariant
law and the operational interpretation are paper arguments.

## 2. Where the positive construction escapes

In CONE each bit of the two individual streams is linear in the
binary field. Their numerical **difference**, including borrows,
is not a bitwise linear operation. The conditional law of the
trace therefore need not be uniform on a single translated binary
subgroup. Replacing the difference by a bitwise XOR of the
fractional digits instead gives a uniform hidden key when the
entire second stream is out of reach. It gives no information
about that XOR target. An accessible first digit of a directly
stored setting, on the other hand, gives a discontinuity across
the half-unit boundary.

One can extend the negative test to a nonuniform ensemble while
retaining exact target strings. If case 2 holds the support
separation survives **any** distribution confined to those
fibers. If every pair is in case 1, information can still enter
through changes in conditional weights within fibers. The
direct-ray preparation with a correlated tag in CONE is an
example. If the conditional laws are all within $\epsilon$ of
their respective fair fiber laws, the gap in case 1 is at most
$2\epsilon$ by contraction. That constant estimate alone gives
no small-distance limit.

In particular the native update by itself does not select the
right macroscopic variable. Its linearity over a finite field is
a feature of this test case. It supplies no deduction of real or
complex linear dynamics from observational incompleteness.
