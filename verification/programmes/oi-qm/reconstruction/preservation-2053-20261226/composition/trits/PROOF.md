# #2037 · All split contacts on signed trits

The direct argument in DIRECT.md is preserved as the first proof
route. The version here uses the coordinator's simplifications by a
positive sum and a two-copy iteration, checked by the trit author.

## Claim

Take any family $S$ of real one-cell tables $W(x,y)$ on $\mathbb F_3^2$
with total weight one. For every finite list from $S$, including repetitions
and unlike members, take the product of the entries. Allow every invertible
$G$ over $\mathbb F_3$, acting by $x\mapsto Gx$ and $y\mapsto G^{-T}y$.
Read $x$ on a set of output coordinates and $y$ on a disjoint set. The
weight of a specified record is the sum over its fibre.

**Under these hypotheses every record has nonnegative weight if and only
if $S\subseteq O$ or $S\subseteq Q$.** Here O means entrywise nonnegative
tables. Q means positive semidefinite matrices under the reviewed map

$$
\rho_{ij}=\sum_y W((i+j)/2,y)\,\omega^{(i-j)y},
\qquad \omega=\exp(2\pi i/3).
$$

Consequently O and Q are the two inclusion-maximal families. This is a
written mathematical argument for scrutiny, with no new Lean verification
or claim about physical availability. Its new step relative to review
§2 is the centre bound below. It works without mixing the two coordinates
of any cell.

## 1. Which calculations correspond to records

Fix a transcript. Keep an unmeasured wire after a split operation and sum
over the unused coordinates of all other wires, with the recorded values
held fixed. Call the resulting real table a branch. Its mass may be zero.
Use disjoint blocks of original inputs for independent copies. Later
contacts on kept wires extend by the identity on every earlier dropped
wire. The product of all these matrices is invertible and its inverse
transpose is exactly the product acting on $y$, in the same order.
Every recorded coordinate is on a distinct dropped wire. Thus any final
scalar record in the calculation is a single permitted record, with
unobserved coordinates summed out. Positive scalar multiples of branch
tables merely multiply that scalar record by a positive number. These
arguments use distributivity of sums and products. No division by a
probability, physical conditioning, adaptation or randomisation is used.

We also use finite nonnegative linear combinations of possibly
translated branches. This is legitimate for testing. Expand every
input occurrence separately by multilinearity, each time using disjoint
original blocks. In each term a fixed shift of a retained pair simply
adds a known constant to every later linear reading, and can be
subtracted from its prescribed value. Thus a final scalar is a
nonnegative linear combination of permitted record weights, possibly
at different arities. A strictly negative sum would imply a strictly
negative individual record. This argument does not supply any physical
translation or averaging operation.

For an agreement on $m$ first coordinates, take rows $e_1$ and
$e_i-e_1$ for $2\le i\le m$ as the $x$ matrix. Its first dual row is all
ones, for every $m$, including multiples of three. Record the differences
$x_i-x_1=s_i$, taking $s_1=0$. The kept pair is
$(x_1,\sum_i y_i)$. For $x_1=j$, multiply the row masses from rows
$j+s_i$ and multiply their first Fourier coefficients separately. This
is just cyclic convolution on the second coordinate. Interchange the
roles of $x,y$ in this recipe by taking the inverse transpose as the
$x$ matrix. This second agreement convolves columns. With all offsets
zero call the two operations $X_m$ and $Y_m$. A last read on the kept
wire is allowed. Each width and each offset is fixed in advance.

Finally a table $v\in S$ with $v(r,s)<0$ can be compared with a branch
$w$. Record $x_v-x_w=r$ and $y_v+y_w=s$. These are readings on distinct
wires, using $x$ rows $(1,-1),(0,1)$ and dual rows $(1,0),(1,1)$.
The resulting weight, up to any positive branch scaling, is

$$
\sum_{i,j} w(i,j)\,v(r+i,s-j).
\tag{1}
$$

The comparison is strictly negative at $w=\delta_{(0,0)}$. Thus a
sequence of positively rescaled branches converging entrywise to that
point would refute the record hypothesis at some **finite** stage.

## 2. A centre bound from agreement

Assume all records pass and fix such a negative $v$. Take any centrally
symmetric branch $w(i,j)=w(-i,-j)$. Its three row masses are $H,A,A$
and their first Fourier coefficients, using $\sum_jw(i,j)\omega^j$,
are $B,C,\overline C$ with $B$ real. Reading $x$ gives $H,A\ge0$.
We prove

$$
3w(0,0)\le\sum w.
\tag{2}
$$

Since $3w(0,0)=H+2B$ and $\sum w=H+2A$, suppose to the contrary
that $B>A$. In particular $B>0$.

### The case $C\ne B$ · cancelling the off-row coefficient

Use the real polynomial
$$
P(X)=(X-C)(X-\overline C)=\sum_{k=0}^2p_kX^k.
$$
Here $P(B)=|B-C|^2>0$. For an integer $N\ge1$ make the following
**positive sum** of branch tables.

* For $p_k>0$ take $p_k X_{N+k}(w)$.
* For $p_k<0$ use the two translates in $y$ of $X_{N+k}(w)$ by
  $1$ and $-1$, each with coefficient $|p_k|$.
* Omit zero terms.

A translation of a row by $d$ multiplies its first Fourier coefficient
by $\omega^d$. Since $\omega+\omega^{-1}=-1$, the sum acts by $p_k$
on Fourier coefficients and by $d_k$ on row masses, where
$d_k=p_k$ for $p_k\ge0$ and $d_k=2|p_k|$ otherwise. Write
$D(X)=\sum_k d_kX^k$. By the agreement calculation the new row
masses are $H'=H^ND(H), A'=A^ND(A), A'$ and the new first
coefficients are
$$
B'=B^NP(B),\qquad C^NP(C)=0,\qquad
\overline C^NP(\overline C)=0 .
$$
For a finite sufficiently large $N$, $B'>A'\ge0$ since $0\le A<B$.

The sum is a test device in the proof. It need not be an allowed
preparation. Apply $X_m$ to this sum and read the retained $y$.
Its three outcomes are nonnegative by the expansion in §1. Therefore
the first Fourier coefficient has modulus at most the mass, or
$$
(B')^m\le(H')^m+2(A')^m .
$$
If $H'<B'$, division by $(B')^m$ contradicts this inequality for
some finite $m$. Thus $H'\ge B'>A'$. In particular $H=0$ was
impossible under the putative violation. By Fourier inversion the sum
is now **ordinary**. Its central row is
$(H'+2B',H'-B',H'-B')/3$ and both other rows are constant $A'/3$.
Its centre exceeds a third of the mass.

Here is the finite agreement argument for applying (1) to this sum.
This is the special case of review §3.3 with constant off-centre rows.
Fix $K\ge2$ and choose $n\ge1$ such that
$\eta=(A'/B')^n\le1/(2K(K+1))$. Put $h=(H'/B')^n\ge1$.
Apply $X_n$ and scale by $3/(B')^n$. The central row becomes
$(h+2,h-1,h-1)$ and both other rows are constant $\eta$. Apply
$Y_m$ with $m=\lceil K(h+2)\rceil$. The centre $G_0$ is at least
$(h+2)^m$ by taking centre entries throughout. The total mass $F$
is $(h+2+2\eta)^m+2(h-1+2\eta)^m$. Hence
$$
\frac F{G_0}\le
\left(1+\frac{2\eta}{h+2}\right)^m+
2\left(1-\frac{3-2\eta}{h+2}\right)^m
\le \frac K{K-1}+\frac{2}{1+2K}.
$$
Indeed $2m\eta/(h+2)\le1/K$ and $m(3-2\eta)/(h+2)\ge2K$.
The bounds $(1+x)^m\le1/(1-mx)$ for $0\le mx<1$ and
$(1-y)^m\le1/(1+my)$ for $0\le y\le1$ follow by applying
Bernoulli's inequality to the reciprocals, with $y=1$ immediate.

Writing $v(r,s)=-d<0$ and $V=\max|v|$, (1) is bounded above by
$-dG_0+V(F-G_0)$. Choose $K>3V/d$ at the outset. Then
$F/G_0-1<3/K$, so this is strictly negative. Expanding the positive
sum would give at least one negative permitted record. This is a
contradiction without needing to prepare the sum, choose among widths
in the laboratory or postselect a successful event.

### The case $C=B$ · a balanced record and a finite iteration

Now each row has the same real Fourier coefficient. The table is a sum
of an $x$ function and a $y$ function. Point distillation within this
linear space is impossible, as shown in the breadth note. A different
record detects the violation directly.

Use three copies of the branch. Record
$x_2-x_1=1,\ x_3-x_1=-1$ and $y_1+y_2+y_3=1$.
For each $x_1$ all three rows occur once. The convolution has mass
$HA^2$ and real first coefficient $B^3$. The outcome at $y=1$ has
weight $(HA^2-B^3)/3$. Summing over $x_1$ forces
$$
HA^2\ge B^3 .
\tag{3}
$$
Since $B>A\ge0$, this implies $A>0$ and $H>B$. In particular there
is no zero-mass exception.

Scale the branch by $1/H$. Its row masses are now $1,a,a$ and its
common first coefficient is $b$, with $0<a<b<1$. Let $r=a/b$.
Condition (3) is $b\le r^2$. Applying $X_N$ replaces $a,b,r$ by
their $N$th powers, with first row mass still one. Fix $N$ large
enough to have
$$
0<b\le1/1000,\qquad 0\le r\le1/100
$$
for the new parameters. The same balanced record must pass for each
independently repeated output.

Next apply $Y_2$ and rescale to first row mass one. Before agreement
the three column masses are
$(1+2a+6b,1+2a-3b,1+2a-3b)/3$, with common first Fourier
coefficient $(1-a)/3$ in the $x$ variable. Squaring these quantities
and inverting gives first row mass $(1+2a^2+6b^2)/3>0$ with the
same form after rescaling and parameters
$$
a'=\frac{2a+a^2+6b^2}{1+2a^2+6b^2},\qquad
b'=\frac{(2+4a)b+3b^2}{1+2a^2+6b^2}.
\tag{4}
$$
For $0\le a\le b\le1/1000$ and $b>0$ one has
$$
\tfrac32 b\le b'\le3b,\qquad r'=a'/b'\le r+3b .
$$
For the first two inequalities the denominator is between $1$ and
$1+8/10^6$, and the multiplier in the numerator is between $2$ and
$2+7/1000$. For the last inequality use
$2a+a^2\le a(2+4a+3b)$ and $2+4a+3b\ge2$.

If every balanced record passes, the following bounds persist under
each application of (4).
$$
0<b\le1/1000,\qquad 0\le r\le1/100+6b .
$$
They hold initially. They imply $r\le0.016$, so $a\le b$ and (3)
forces $b\le r^2\le0.000256$. Consequently $b'\le0.000768<1/1000$
and $r'\le1/100+9b\le1/100+6b'$. This proves the induction.
But the factor of at least $3/2$ in the growth of $b$ exceeds any
fixed bound after finitely many steps. Thus some balanced record
fails. This contradiction proves (2) in the exceptional case too.
No external comparison table is needed in this case.

## 3. From the bound to the classification

If $S$ has no negative entry it lies in O. Otherwise keep the same
negative $v$ throughout. For each $W$ in $S$ use the following two
centrally symmetric branches, as in review §§2.2–2.4. Define
$S_k=\sum_w W(w)^k$ and let $L$ sum the triple products on the twelve
affine lines.

1. Use $x$ rows $(1,-1),(-1,-1)$ and $y$ rows $(-1,1),(1,1)$.
   Their cross product matrix is the identity over $\mathbb F_3$.
   Keep the first wire and discard the second. At $(i,j)$ the
   output is $\sum_w W(w)W(w+(i,-j))$ with centre $S_2$ and mass
   one. Bound (2) gives $3S_2\le1$.
2. Use
   $$
   G=\begin{pmatrix}1&1&1\\0&0&1\\1&-1&0\end{pmatrix},\qquad
   G^{-T}=\begin{pmatrix}-1&-1&0\\1&1&1\\-1&1&0\end{pmatrix}.
   $$
   Record the first $x$ and the second $y$ as zero. Keep the third
   wire. At $(i,j)$ the output is
   $\sum_w W(w)W(w+(i,-j))W(w-(i,-j))$. This follows by taking
   the second input as $w$ and using both zero sums. The centre is
   $S_3$ and the mass $S_3+6L$, since each nonconstant triple
   counts its line six times. Bound (2) gives $S_3\le3L$, also
   for zero mass.

The reviewed identities are $\operatorname{tr}\rho=1$,
$\operatorname{tr}\rho^2=3S_2$ and $\det\rho=3L-S_3$. Thus
$\det(tI+\rho)=t^3+t^2+(1-3S_2)t/2+3L-S_3>0$ for $t>0$.
The Hermitian matrix has no negative eigenvalue. This applies to every
member of $S$, proving $S\subseteq Q$.

Conversely O passes by termwise positivity. For Q the matrix formula
factors on products. The split contact permutes the computational basis
by $G$ because $(Gi-Gj)\cdot G^{-T}y=(i-j)\cdot y$. A fixed $x$
corresponds to a computational projector and a fixed $y$ to the Fourier
projector with vector $(\omega^{jy}/\sqrt3)_j$ by character
orthogonality. On disjoint wires their joint probability is therefore
nonnegative on every positive product. Unread wires are traced out.

The origin point is in O alone. The table with centre $-1/3$ and the
other eight entries $1/6$ is in Q alone, representing the projector
on $(0,1,-1)/\sqrt2$. Their mixed comparison (1) has weight $-1/3$.
Consequently both families are inclusion-maximal and incomparable.
A uniform axis line lies in their intersection. No assumption selects
one of these alternatives as physically generated.

## 4. Limits of the statement

Every width and tensor power in a witness is finite, with no universal
copy bound. The reviewed perturbation for any fixed cutoff passes even
the full tests to that cutoff and so also the split tests. The proof
uses unbounded independent copies and freely supplied matrices. A common
cause across copies, a smaller collection of contacts, a physical update
law or a requirement for a lasting record is a separate question.
Neither physical selection nor any assertion about the priority of
the argument follows. No literature search was made for this note.
