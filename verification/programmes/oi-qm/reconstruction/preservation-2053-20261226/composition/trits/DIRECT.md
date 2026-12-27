# #2037 · All split contacts on signed trits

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

### Two preliminary constraints

Apply $X_n$ and read the retained $y$. A nonnegative distribution has
first Fourier coefficient of modulus at most its mass. This gives

$$
|B^n+2\operatorname{Re}C^n|\le H^n+2A^n .
\tag{3}
$$

Do the same on $2n$ copies with $n$ offsets zero and $n$ offsets one.
At fixed first coordinate one multiplies the data of two successive
rows, raised to power $n$. Summing over the retained $x$ gives

$$
\big|\,|C|^{2n}+2B^n\operatorname{Re} C^n\,\big|
\le A^{2n}+2(HA)^n .
\tag{4}
$$

There are arbitrarily large $n$ with $\operatorname{Re}C^n\ge0$.
For $C\ne0$, take powers of $C/|C|$ in one of finitely many arcs
shorter than a quarter circle that contains infinitely many powers,
and take differences of their exponents. The case $C=0$ is immediate.
Along this sequence (3) implies $B\le\max(H,A)$ by taking $n$th
roots, so $H\ge B>A$. Likewise (4) implies $|C|^2\le HA$.
This already disposes of every zero-mass case under the putative strict
violation. In particular $H>0$ was proved before any rescaling.

Write

$$
a=A/H,\qquad b=B/H,\qquad z=C/H.
\qquad 0\le a<b\le1,\quad |z|^2\le a .
\tag{5}
$$

If $b=1$, the row masses of $X_n(w)/H^n$ approach $(1,0,0)$ and
its first Fourier coefficients approach $(1,0,0)$, since $|z|<1$.
Fourier inversion gives a point at the origin, contradicting (1).
In the remainder $b<1$.

### Cancelling the off-row coefficient when $z\ne b$

For $n\ge1$ use the positively scaled block
$R_n=3X_n(w)/H^n$. For each column $j$ let $E_n(j)$ be its mass and
$F_n(j)$ its first Fourier coefficient in $x$. Put
$r_j=\cos(2\pi j/3)$ and $s_j=\sin(2\pi j/3)$. The three entries
in the column, in order, are

$$
1+2b^n r_j,\quad a^n+2\operatorname{Re}(z^n\omega^{-j}),\quad
a^n+2\operatorname{Re}(z^n\omega^j).
$$

In particular

$$
\begin{aligned}
E_n(j)&=1+2a^n+2b^n r_j+4r_j\operatorname{Re} z^n,\\
F_n(j)&=1-a^n+2b^n r_j-2r_j\operatorname{Re} z^n
            +2i\sqrt3\,s_j\operatorname{Im} z^n.
\end{aligned}
\tag{6}
$$

Take the real polynomial

$$
P(X)=(X-z)(X-\overline z)=\sum_{k=0}^2 p_kX^k .
$$

Here $P(b)=|b-z|^2>0$. Fix $t>0$ and choose

$$
m_{k,N}=\left\lfloor\frac{t|p_k|}{P(b)b^N}\right\rfloor .
$$

Make a single agreement on $y$ with the following inputs and offsets.

* If $p_k>0$, use $m_{k,N}$ blocks $R_{N+k}$ at offset zero.
* If $p_k<0$, use $m_{k,N}$ blocks at offset one and **another**
  $m_{k,N}$ at offset minus one, of the same width $N+k$.
* Omit zero coefficients. For sufficiently large $N$ there is a block
  at offset zero since $p_2=1$. Use it as the first wire.

The resulting column masses and first Fourier coefficients are
respectively the products of the indicated $E$ and $F$ at shifted
column indices. For either product we claim the limit at column $j$ is

$$
\exp(2t r_j).
\tag{7}
$$

To see this, set $q=\max(b,|z|)<1$. All factors are $1+O(q^N)$,
uniformly in the three widths and three offsets. Use the local complex
logarithm near one. Summing the quadratic errors in
$\log(1+u)=u+O(|u|^2)$ costs $O((q^2/b)^N)$, tending to zero since
$b^2<b$ and $|z|^2\le a<b$. The terms in $a^{N+k}$ cost
$O((a/b)^N)$. Replacing floors by their arguments in the linear
terms costs $O(q^N)$. For the remaining terms the shifts one and
minus one together negate each of $r_j$ and $s_j$, since each of
these functions sums to zero over the three residues. Thus the signed
coefficients $p_k$ are implemented by **positive numbers of blocks**.
The terms in $z^{N+k}$ vanish by $\sum_k p_k z^{N+k}=0$, including
both real and imaginary parts. The terms in $b^{N+k}$ give
$2tr_j\sum_k p_kb^k/P(b)=2tr_j$. Exponentiating the sum of the local
logs proves (7) without choosing a logarithm of the product.

Since each table is real, the second Fourier coefficient is the
conjugate of the first. Inverting (7), the limiting table is supported
at $x=0$ with weights $e^{2t},e^{-t},e^{-t}$ on $y=0,1,2$.
After a further positive scaling by $e^{-2t}$, (1) is strictly negative
at this limit for a sufficiently large **fixed** $t$. Then it is strictly
negative for some finite $N$. This contradicts the record hypothesis.

### The exceptional case $z=b$

Now every row has the same Fourier coefficient. In particular the
table is a sum of an $x$ function and a $y$ function. As shown in
the breadth note, point distillation cannot work for this linear
space. We instead produce a negative record directly.

Take $M=\lfloor t/b^N\rfloor$ copies of $R_N$, with $t>0$ fixed, and
apply $Y_M$ at offset zero throughout. From (6) the three column
masses and first Fourier coefficients before taking powers are

$$
E_N=(1+2a^N+6b^N,\ 1+2a^N-3b^N,\ 1+2a^N-3b^N),
\qquad F_N=(1-a^N,\ 1-a^N,\ 1-a^N).
$$

After the powers they converge to $(u^2,u^{-1},u^{-1})$ and $(1,1,1)$
where $u=e^{3t}$. This uses $a<b<1$, or the same logarithm estimate.
In original row coordinates the limiting masses and common coefficient
are

$$
H'=(u^2+2/u+6)/3,\quad A'=(u^2+2/u-3)/3,\quad
B'=(u^2-1/u)/3.
$$

Use three independent copies of that output. Record
$x_2-x_1=1,\ x_3-x_1=-1$ and $y_1+y_2+y_3=1$.
At each $x_1$ all three rows occur once. The convolution has mass
$H'A'^2$ and real first coefficient $B'^3$, so the limiting record
weight after summing over $x_1$ is $H'A'^2-B'^3$. Set
$t=\log(4/3)/3$. The three parameters are $(334,10,37)/108$ and
the record weight is

$$
\frac{334\cdot10^2-37^3}{108^3}=-\frac{17253}{108^3}<0.
$$

The record is a polynomial of the entries. Thus some finite $N$ gives
a negative record already, regardless of the external witness $v$.
This exhausts (5) and proves (2).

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
