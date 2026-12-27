# #2037 · Exact split records and resource limits

## Reading order and scope

1. **PROOF.md** gives the main written proof for all finite mixed products.
   The two cases use a positive sum of shift tests and an iteration of
   two-copy agreements respectively.
2. **DIRECT.md** preserves the first proof route, which uses different
   widths together in one agreement. **BREADTH.md** records the candidate
   in advance and explains why the exceptional case cannot yield a point.
3. **verify.py** reproduces the finite checks below. **EXACT.txt** is its
   output. They test particular instances. The general argument uses
   neither a numerical threshold search nor an assumed finite cutoff.

From this directory run the following command during the authorised run.

~~~sh
python3 ../meter.py compute trits-replay python3 -B verify.py
~~~

The check uses only the Python standard library. In ordinary independent
reproduction the inner command suffices. No external data, seeds,
floating-point comparisons or Lean dependencies enter these checks.

## Tables

Every displayed row triple gives the numerators at $y=0,1,2$. The three
rows are ordered by $x=0,1,2$. The denominator is per input cell. In
particular a record using $m$ copies has denominator $D^m$ before
reduction. The last column gives the **minimum numerator** across all
maximal split tests for one, two and three identical inputs respectively.

| Table | $D$ | Row 0 | Row 1 | Row 2 | Minima |
|---|---:|---|---|---|---|
| point | 1 | 1,0,0 | 0,0,0 | 0,0,0 | 0,0,0 |
| line | 3 | 1,1,1 | 0,0,0 | 0,0,0 | 0,0,0 |
| Vs | 6 | −2,1,1 | 1,1,1 | 1,1,1 | 0,0,0 |
| W50 | 50 | 16,−2,−2 | −3,8,14 | −3,14,8 | 10,68,276 |
| W12 | 12 | 2,1,1 | −1,2,3 | −1,3,2 | 0,0,−9 |
| edge3 | 13122 | −1460,2917,2917 | 1458,1458,1458 | 1458,1458,1458 | 1456,2119936,3086626816 |
| axes | 45 | 17,8,8 | 8,−1,−1 | 8,−1,−1 | 6,36,216 |
| boundary | 345 | 119,112,112 | 5,−2,−2 | 5,−2,−2 | 1,1,0 |
| complex | 7 | 5,0,0 | 1,1,−1 | 1,−1,1 | 0,−1,−15 |
| two-negative | 6300 | 1730,−742,−742 | 1215,−21,−21 | 2039,1421,1421 | 246,−268569,−1338547896 |

The first three give O only, the overlap and Q only. The others lie
outside both by the two reviewed polynomial tests and a negative entry.
The last table has positive determinant but fails the square test.
It controls the need for more than the determinant on signed inputs.
The inherited controls come from review §§2–3. The axes, boundary and
complex examples were chosen for this comparison.

## How to reproduce the records

For $m$ cells a maximal split test specifies a subspace $U$ of row
vectors for $x$ and its orthogonal complement for $y$. Choose a basis
of $U$, extend it to a basis of the row space, then the complementary
dual rows span $U^\perp$. A basis change only relabels outcomes. Read
all coordinates to refine a partial test. Up to three cells, every
proper nonzero subspace is a line or the orthogonal complement of a
line. Normalise its generating vector to have first nonzero entry one.
The resulting counts of subspaces are $2,6,28$ and of outcomes
$6,54,756$. Sum the product numerators on each fibre. This covers all
single-table split tests to that width. It does not enumerate every
mixed list. Comparing point with Vs by $x$ difference and $y$ sum both
zero gives the mixed weight $-1/3$.

Use the following wiring throughout. Each named block takes fresh inputs.

* **D** keeps $(x_1-x_2,y_2-y_1)$ and discards the other wire.
  **T** records $\sum_{i=1}^3 x_i=\sum_{i=1}^3 y_i=0$ on separate
  wires and keeps $(x_1-x_2,y_2-y_1)$. The implementing matrices are
  in PROOF.md §3. On each table the code checks both by literal input
  enumeration, by the correlation formula, and by the square and
  determinant identities for the centre excess.
* **$X_n$** records $x_i-x_1=0$ for $i=2,\ldots,n$, keeping
  $(x_1,\sum y_i)$. **$Y_m$** records $y_i-y_1=0$ for $i=2,\ldots,m$,
  keeping $(\sum x_i,y_1)$. Each agreement uses the split matrices of
  PROOF.md §1. In sums below, use the coordinates of the surviving wires.
* **Balanced** records $x_2-x_1=1,\ x_3-x_1=2,\ y_1+y_2+y_3=1$.
  **Comparison at $(r,s)$** records $x_v-x_w=r,\ y_v+y_w=s$
  for a fresh $v$ and branch $w$.

### Short checks

**W12.** Its first failing width is three. The record
$x_1+x_2+x_3=1,\ y_2-y_1=1,\ y_3-y_1=2$ has weight
$-9/12^3=-1/192$. All one- and two-cell records pass.

**Boundary.** In numerator units the row parameters of PROOF.md §2
are $(H,A,B)=(343,1,7)$ with $C=B$. The first balanced record is
exactly zero. Apply $Y_2$ on three disjoint pairs. The new parameters
per pair are $(39315,327,1659)$. The balanced record now has weight
$$
\frac{39315\cdot327^2-1659^3}{345^6}
=-\frac{362120544}{345^6}.
$$
For a direct check put $s_i=x_{2i-1}+x_{2i}$ for $i=1,2,3$. Sum over
the 81 words satisfying $s_2-s_1=1,\ s_3-s_1=2$ and the nine words
with $y_{2i}=y_{2i-1}$ for each pair and $y_1+y_3+y_5=1$. All 729
terms reproduce this numerator. This decides failure by six copies.
Widths four and five have not been exhausted.

**Axes.** This is the fixed $a=b=3/5$ candidate of BREADTH.md, where
the letters there describe mixture coefficients. On three disjoint
blocks use $X_6$ on each group of six, then $Y_{47}$ across 47 groups.
The balanced record uses 846 inputs in all and is negative, with
absolute weight between $10^{-188}$ and $10^{-187}$. Using $Y_{64}$
instead, implemented by six rounds of $Y_2$, gives a negative record
at 1,152 inputs. Both checks use literal cyclic convolution of entries.

**Complex.** In numerator units $H=B=5,A=1,C=1+i\sqrt3$.
The polynomial $X^2-2X+4$ gives four terms indexed by
$(n,\text{shift},\text{coefficient})$ equal to
$(1,0,4),(2,1,2),(2,-1,2),(3,0,1)$. For each term compare $X_n$
with a fresh original input at $(1,2-\text{shift})$.
The numerators are $-1,23,23,-115$ over denominators $7^{n+1}$.
Their specified positive sum **in numerator units** is $-27$.
Equivalently, absorb $7^{n+1}$ into each positive weight in a sum of
record probabilities. The filtered numerator table has rows
$(145,50,50),(3,3,3),(3,3,3)$. This checks the complex cancellation
and different arities. The negative sum certifies the existence of
a failing individual outcome.

### Longer sequences

For each row below let $w=X_n(T)$ on $n$ triples. The first record
either reads $y_w=1$ or compares with a fresh copy of the original
table at the displayed offset. The column $e$ means the absolute
weight of this negative record lies in $[10^e,10^{e+1})$. All signs
and exponents were determined with integers. Each $n$ is first only
in the indicated sequence scanning from one.

| Source | Final record | $n$ | Inputs | $e$ |
|---|---|---:|---:|---:|
| W12 | $y_w=1$ | 4 | 12 | −7 |
| W50 | $y_w=1$ | 4284 | 12852 | −4312 |
| edge3 | $y_w=1$ | 506 | 1518 | −728 |
| W50 | comparison at $(1,0)$ | 630 | 1891 | −638 |
| edge3 | comparison at $(0,0)$ | 4 | 13 | −11 |

The W50 comparison uses offset $(1,0)$, or equivalently $(2,0)$ by
central symmetry. The zero offset belongs to edge3. In particular the
13-cell example has a useful generalisation.

## The reviewed finite cutoff has a linear upper bound on a failing width

Take the reviewed perturbation at any integer $N\ge1$ with
$\delta=1/(2N9^N)$ and $\lambda=1+3\delta$. Its table scaled by
three has row zero $(1-2\lambda,1+\lambda,1+\lambda)/3$ and both
other rows constant $1/3$. Its row masses are all one and its Fourier
coefficients are $-\lambda,0,0$. The review's finite-cutoff result
gives strict positivity through $N$ even under full contacts.

**Odd agreement.** On an odd number $m$ of unscaled inputs use $X_m$
and read $y=0$. By convolution the weight is
$3^{-m-1}(3-2\lambda^m)$. Any odd $m>N9^N/3$ suffices for strict
negativity by Bernoulli's inequality. The first failing odd width at
$N=3$ is 593 with absolute weight in $[10^{-286},10^{-285})$.

**Faster comparison.** Apply T to the scaled inputs. For either nonzero
retained $x$, every summand has one factor from row zero and two from
constant rows. Summing gives a constant row $1/3$. For retained $x=0$,
each original row contributes its three-fold convolution at zero to
the output row mass. This gives $H=1-2\lambda^3/3$. Its first Fourier
coefficient is $\lambda^2$, since for each original row $(p,q,r)$
the contribution is
$p^3+q^3+r^3-3pqr=(p+q+r)|p+q\omega+r\omega^2|^2$.
Thus the T row data are $(H,1,1)$ and $(\lambda^2,0,0)$.

Use $X_n$ on $n$ such triples, then compare at $(0,0)$ with one fresh
original input. Restoring all scalings gives the exact record weight
$$
\frac{H^n+2-2\lambda^{2n+1}}{3^{3n+2}}.
$$
For every $N\ge1$, $1<\lambda\le7/6$ implies $1<\lambda^3<2$,
so $|H|<1/3$. The sign of $H$ is negative for $N=1$.
For $n=2N-1$ this gives $H^n\le3/9^N$.
Strict Bernoulli gives
$$
2(\lambda^{2n+1}-1)>\frac{3(2n+1)}{N9^N}\ge\frac9{9^N}.
$$
Thus the record is negative with **$6N-2$ inputs**. For $N\ge3$ one
can take $n=2N-2$. Here $H^n\le9/9^N$. The strict inequality
above still holds. This gives
**$6N-5$ inputs** for $N\ge3$. The detailed rational check for $N=3$
is in EXACT.txt. These are upper bounds on the first failure for this
particular sequence of tables. They do not provide a universal cutoff.

## Interpretation and limits

All inputs, independent repetitions, contacts, choices of settings and
decoding are mathematical resources. A record of negative weight is
already inconsistent. It cannot be sampled as a probability. Its
magnitude is a lower bound on the necessary change to that event
probability for any valid distribution. No physical trial count,
success rate or measured time follows from such a gap. For comparison
only, an actual event of positive probability $p$ in independent trials
would take $\lceil\log(0.05)/\log(1-p)\rceil$ trials for at least a
95% chance of one occurrence when $0<p<1$. No such positive alternative
or sampling mechanism is stipulated here.

The comparison on $3n+1$ inputs consumes $2n$ recorded trits in T,
$n-1$ in $X_n$ and two at the end. The mathematical decoder tests
equality with those fixed values. This is a single joint test. No
stored retries, reset, conditional routing or persistent physical
memory are assumed. The tables, general contacts, independence and
physical readout remain to be sourced from a law before drawing a
physical conclusion. Neither a generation result nor an exclusion of
ordinary models in every representation follows. Mathematical priority
is unresolved. No literature comparison, new project axiom or project
status change is part of this check.
