# Exact cost at one cutoff on the unit setting interval

This extension arose in the fresh read of [PROVISION](PROVISION.md).
The reader supplied the sharper upper bound on the coarse mass,
the first nontrivial equality case and a residual construction.
The coordinator checked these steps and extended the equality
construction to every dyadic cutoff. This extension postdates
the independent reviews.

Use $0\le x\le1$. Let $L$ be a nonnegative integer with fixed
law. The input consists of $L$ and a uniform sample on
$[x,x+2^{-L})$ conditional on $L$. Require a common channel to
return two independent width-one uniforms at $x$, **averaging**
over $L$. For each specified $k\ge0$, $h=2^{-k}$, the sharp
necessary bound is
$$
            \boxed{\Pr(L>k)\ge 1-\sqrt{1-h}.}
$$
For each $k$ there exists a finite-mean law achieving equality.
This is a separate optimization for each cutoff. It is **not**
a sufficiency claim for an arbitrary law satisfying the inequalities.
Over the full line the answer is $h$ and the geometric law works
simultaneously at all cutoffs. For example, on the bounded domain
one can put $1/\sqrt2$ of the mass on level one, versus at most
$1/2$ on the full line.

## 1. A necessary condition by trimming both boundaries

Let $m=1/h$ and $p=\Pr(L\le k)$. Level zero must have probability
zero by PROVISION §2. Thus assume $m\ge2$. Coarsening a width-$h$
input on the branch with probability $p$ gives, for some probability
kernel $K_t$,
$$
       \frac p h\int_x^{x+h} K_t\,dt\le U_x^{\otimes 2}
                    \quad(0\le x\le1).
$$
Sort the outputs and use coordinates $u=\max-1$, $v=\min$.
The target density relative to $2\,du\,dv$ is one where
$0<v-u<1$ and $u\le x\le v$. The endpoints are null at fixed
$x$. A device producing the sorted law can restore the ordering
with a fair coin.

Disintegrate $(p/h)\,dt\,K_t(du,dv)$ for $0\le t\le1+h$
relative to $2\,du\,dv$, writing $\mu_{u,v}$ for the finite
measure on $t$, with the density of the projection absorbed
into this measure. Absolute continuity follows by covering
the input range by finitely many setting windows. Use a countable
dense set of windows including both endpoint settings. For
almost every output, each such window has mass at most one
and windows at settings outside $[u,v]$ have zero mass. Thus
apart from null input endpoints, the only possible $t$ satisfy
$$
                [t-h,t]\cap[0,1]\subseteq[u,v].
$$
Indeed any strict violation is visible in a window with a dense-set
label in the interior of the offending interval.

Fix $0<s<h$ and retain $s\le t\le1+h-s$. There are three types
of output. Boundary equalities between types have zero area.

* **Interior**, $0<u<v<1$. Feasible inputs lie in $[u+h,v]$,
  covered by $\lfloor(v-u)/h\rfloor$ windows of width $h$.
* **Left**, $u<0<v<1$. The retained inputs are in $[s,v]$,
  covered by $\lfloor v/h\rfloor+\mathbf1_{\{v\bmod h>s\}}$
  windows, taking the count zero for $v<s$.
* **Right**, $0<u<1<v$. Reflect the preceding case using
  $(u,v,t)\mapsto(1-v,1-u,1+h-t)$.

The displayed counts can use windows with labels in the dense
set because exact multiples determining tight endpoints occur
only on area-null lines. In the left case the output weight
projected onto $v$ is $2(1-v)\,dv$. The three floor terms
integrate to $(m-1)(1-h/2)$ by the phase integral in PROVISION.
Each extra term integrates to $(1-s/h)(1-s)$ by summing the
left weights for $v=ih+w$ over $s<w<h$. The actual retained
mass is $p(1+h-2s)/h$. Therefore, writing $z=1+h-2s$,
$$
 pz\le (1-h)(1-h/2)+2(h-s)(1-s)
       =\frac{1-h+z^2}{2}.
$$
Use $z=\sqrt{1-h}$, within the permitted range. This proves
the necessary bound.

## 2. How to build a channel from placements

For sufficiency, at almost every sorted output place a random finite
set of unit atoms on the input axis $[0,1+h]$. Each $t$ must meet
the containment condition in section 1. Within a set keep distances
at least $h$. Average those atoms over the choices and $2\,du\,dv$.
If the input marginal is $c\,dt$, where
$$
        c=m\sqrt{1-h},\quad B=m-1/2-c,\quad n=m-1,\quad
        \rho=B/(2h),
$$
disintegration gives the required coarse channel with $p=ch$.
Indeed each setting window collects at most one unit at any
output, up to endpoint ties. For every fixed $x$ those ties
have integrated mass zero by the continuous input marginal.
This gives exactly the submeasure inequality in section 1.
For the bounds below note
$$
     B/h=1/[2(1+\sqrt{1-h})^2]<1/4,\qquad nB<1/4 .
$$

We first fill the **central cells** $t=jh+w$, $j=1,\ldots,n$,
$0<w<h$. Then we fill the end cells $(0,h)$ and $(1,1+h)$.
All choices below are measurable, by the displayed finite
rules and a quantile rule for the end cells. Ignore equality
sets of area zero at grid boundaries.

## 3. Central atoms

For a left output $v=bh+\beta$, $0<\beta<h$, begin with the
$b$ atoms at $h+\beta,2h+\beta,\ldots,bh+\beta$. For a right
output use reflection. There is one removal in section 4.

For an interior output write $u=ah+\alpha$, $v=bh+\beta$,
$0<\alpha,\beta<h$, $0\le a\le b\le n$. Put no atoms if
$a=b$. If $a<b$ use the following two placements.

| Fraction order | Early placement | Late placement |
|---|---|---|
| $\alpha<\beta$ | $jh+\alpha$, $a+1\le j\le b$ | $jh+\beta$, $a+1\le j\le b$ |
| $\beta<\alpha$ | $jh+\alpha$, $a+1\le j<b$ | $jh+\beta$, $a+1<j\le b$ |

All these atoms are between $u+h$ and $v$ with the required
spacing. Use $e=\mathbf1_{\{a=0\}}-\mathbf1_{\{b=n\}}$.

1. When $\alpha<\beta$, use the late placement with probability
   $1/2+(1/4-\rho)e$ and otherwise the early one.
2. When $\beta<\alpha$, use the early placement with probability
   $1/2+\rho e$ and otherwise the late one.

Here is the density calculation **before** the last adjustments.
All densities are with respect to $dt$ at $jh+w$.

**Start from equal chances.** The interior contribution is
$(m-j)(t-h)+j(1-t)$. For the late placement one has $v=t+ih$
for $0\le i<m-j$, and $u$ ranges from zero to $t-h$.
Reflection gives the early term. Left and right outputs contribute
$h(m-j)(m-j+1)-2(m-j)w$ and $hj(j-1)+2jw$ respectively.
Their total together with the interior is
$$
                m-1/2-(m-2j)(w-h/2).
$$

**Change the probabilities.** In the first fractional order
switching one whole block pair from early to late changes density
by $2(2w-h)$ at each covered cell, from integrating over the other
fraction. Summing $e$ over the covered pairs gives $m-2j$.
Thus the new total so far is
$m-1/2-2\rho(m-2j)(2w-h)$.

For the second fractional order, the nontrivial changes on the
left come from $a=0$, $2\le b\le n-1$. Moving probability $\rho$
to early adds $2\rho w$ at cell 1, subtracts $2\rho(h-w)$ at
cell $b$, and adds $2\rho(2w-h)$ at each intervening cell.
Use the reflected changes on the right. At $1<j<n$ these add
$-2\rho h+2\rho(m-2j)(2w-h)$. At cell 1 for $n\ge2$ the
addition is $2\rho(n-2)w$, with the reflected value at $n$.
For $n=1$ both changes of probability vanish. In all cases
the result is
$$
             c+nB\left[
               \mathbf1_{\{j=1\}}(1-w/h)
               +\mathbf1_{\{j=n\}}w/h\right].
$$
At $n=1$ both extra terms occur in the same cell.

## 4. Move and remove exactly the surplus

For $a=0$, $b\ge1$ and $\alpha<h/2<\beta$, reduce the
**unconditional** probability of the late placement by
$$
                 d(\alpha,\beta)=
                 (4B/h)(\alpha/h)(1-\beta/h).
$$
On this part move only the first atom from $h+\beta$ to
$h+\alpha$. The spacing can only increase. For $b=n$ reflect
this rule, taking the specified mass from the early placement
and moving just the last atom later. When both rules apply,
use disjoint portions. Each has enough mass available since
$d\le B/h<1/4$ and the affected original placement has
probability at least $1/2$.

Per left block pair this adds density $Bw/h$ for $w<h/2$
and subtracts $B(1-w/h)$ for $w>h/2$. For example the added
density is $2\int_{h/2}^h d(w,\beta)\,d\beta$.
There are $n$ pairs. Now the surplus at cell 1 is the constant
$nB$ on the **lower half** only, with its reflection at cell
$n$. Remove the atom for left outputs with $v=h+w$,
$0<w<h/2$, at density $nB\,dw$. In other words, remove it
with conditional probability $nB/[2(1-h-w)]$. This is at
most one since the denominator is at least $1/2$. Reflect for
right outputs. The central marginal is now exactly $c\,dt$.

## 5. End cells

Each left output can provide one more atom in $(0,h)$ up to a
cap $A$. Initially the cap is the remainder $v\bmod h$, including
when $v<h$. If its sole central atom was removed, increase its
cap to $h$. This ensures the containment and spacing conditions.
The left output measure has total mass one. Its cap tail is
$$
     \Pr(A>s)=(1-s/h)(1-s)+nB\min(s,h/2)
                              \ge c(h-s),\quad 0<s<h .
$$
Up to $h/2$ the first term suffices since $1-h/2\ge\sqrt{1-h}$.
Above $h/2$ the maximum possible deficit against that term is
$$
 \frac{(\sqrt{1-h}-(1-h))^2}{4h}=\frac{nBh}{2},
$$
by maximizing the quadratic in $s$. Thus the cap dominates
the distribution of density $c$ on $(0,h)$ with remaining mass
$1-ch$ at zero. Couple by a common quantile, randomizing within
any jump of the cap distribution. Place the resulting point
when it is positive. The reflected rule fills the right end.
This completes the input marginal and the coarse subchannel.

## 6. Fill the remainder with finer levels

It remains to turn a subchannel into an exact pair simulation.
For previously allocated widths $h_i$ and probabilities $p_i$
write $r=1-\sum_i p_i>0$ and $C=2+\sum_i p_i/h_i$. All previous
output submeasures together are dominated at every setting by
the original product target. Choose the largest dyadic width
$d\le r/(2C)$. This is strictly smaller than $h$ for the first
addition and decreases thereafter. For each input $t$ let
$[a,b]=[t-d,t]\cap[0,1]$.

On output space start with area measure on $[b,1+a]^2$ and
subtract, for each earlier channel, its submeasure integrated
over the enlarged input window $[a,b+h_i]$ with coefficient
$p_i/h_i$. Take the positive part. It is dominated by every
residual target at settings $x\in[a,b]$, since the original
square common to these settings contains the starting area and
the enlarged windows subtract at least every earlier contribution.
Its mass is at least
$$
 (1-(b-a))^2-\sum_i p_i(1+(b-a)/h_i)
                      \ \ge\ r-Cd\ \ge\ r/2 .
$$
This is a measurable kernel of finite measures. For example,
on each Borel set the mass of the positive part is the supremum
of the signed mass on intersections with a countable generating
algebra, by approximation in the variation measure. Normalize
the positive part to a probability kernel at $t$ and allocate
probability $r/2$ at width $d$. Integrating over the short
window preserves the required domination at each setting.

The residual halves at each step, while $C$ increases to less
than $3C$ since $d>r/(4C)$. Hence the successive depths grow
at most linearly in the step index and have finite probability
weighted mean. The unallocated mass tends to zero, giving the
exact product law. At $k=0$ the existing geometric construction
suffices.

This construction supplies statistical channels. It assumes
neither computable conditional kernels nor an autonomous
physical method for selecting the necessary initial radius.
