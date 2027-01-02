# A one-cell comparison and the price of a cosine

Two four-valued messages travel in the same direction and meet a separately prepared device. Its output is one threshold on one raw cell. For this particular device and independent encoders the maximum exact planar cosine visibility is $1/\sqrt2$. With a shared random reference, unit visibility is possible even for arbitrary unit three-vectors. This distinguishes a limitation of the device from a limitation of its preparation. Neither result identifies a microscopic electromagnetic wave.

## The physical table

Use the rounded rule of the [report](REPORT.md) with $q=48$. Write $l=\sigma(x+y+z)$, $\sigma=\pm1$, and $j=(x-y)\bmod3$. Each site has one neighbour of each color on each adjacent layer. The two inputs occupy different slots of the same spacetime parity and advance one layer per tick, at normal speed $1/\sqrt3$.

Set the slices at $t=-D,1-D$, $D\ge12$, from

$$
U_t(l,j)=24+f(l-t)+g(l+t)+\cos(\pi(t-(l\bmod2))/2) W_l(j).
$$

The first sender writes $X$ at argument zero, chosen in order from $(6,-6,-3,1)$. The second writes $Y$ at argument two, chosen from $(-5,6,3,-1)$. To keep squared input displacement fixed, write the other three entries of each list in their original order at successive offsets $-4,-8,-12$ from its own slot. The squared sum is $82+71=153$ per transverse site per initial slice. It is a norm of the signals relative to the installed device. The trailing symbols never enter the output's backward cone because $l-t$ cannot increase on a future path. Removing a sender removes its four entries. All unlisted entries are zero.

Device settings are independent of both senders. Each triple lists colors 0 through 2.

| Setting | $g(2)$ | $g(4)$ | $W_1$ | $W_2$ | $W_3$ |
|---|---:|---:|---|---|---|
| Compare | −18 | 18 | (−9,−2,11) | (−7,−1,8) | (1,5,−6) |
| Scramble | 0 | 5 | (−14,17,−3) | (−20,−1,21) | (9,−19,10) |
| Gate off | 0 | 0 | as compare | as compare | as compare |

Without modular reduction the formula solves the recurrence. Each color triple sums to zero, its time factor changes sign after two steps and the traveling terms contribute multiples of three to each neighbour sum. Until $t=0$ all representatives fit. The only possible encounters with nonzero clock triples at negative times are $Y-W_1$ and $g(2)-W_3$ above the baseline at $t=-1$, each in range. The two trains first meet at $t=0$.

Write $M_i(d)=\sum_j\lfloor(24+d+W_i(j))/48\rfloor$ and $G=g(2), H=g(4)$. At $t=0$ only layer 2 can wrap. Each signed wrap subtracts 16 from the next update on both adjacent layers. At $t=1$ those layers can also wrap. The signed counts are

$$
u=M_2(Y+G),\qquad v=M_1(X+G-16u),\qquad w=M_3(Y+H-16u).
$$

At $t=l=2,j=0$ the older raw term differs from the lift by a multiple of 48, immaterial after reduction. The six current neighbours give the raw output

$$
Z=(24+X+H-W_2(0)-16(2u+v+w))\bmod48.
$$

Read a click when $Z<32$. With Compare, the rows indexed by $X$ and columns by $Y$ are

$$
Z=\begin{pmatrix}7&23&39&39\\43&43&11&27\\46&30&46&30\\2&34&2&34\end{pmatrix},
\qquad
2[Z<32]-1=\begin{pmatrix}1&1&-1&-1\\-1&-1&1&1\\-1&1&-1&1\\1&-1&1&-1\end{pmatrix}.
$$

Label the rows $(r,s)=(+,+),(-,-),(-,+),(+,-)$ and the columns $(i,d)=(1,+),(2,+),(2,-),(1,-)$. The signed response is $d$ times the $i$th row sign. Scramble reverses the first sign alone. Gate off gives $31+X$ for every column. With Compare a missing second sender mimics the fourth column, even in the raw sample. A blank gives 33. A threshold click alone cannot certify presence of both signals.

## Independent encoders

Let planar unit vectors $a,b$ be independently chosen directions. The first sender uses only $a$ and private randomness, the second only $b$ and private randomness. For the fixed Compare table, put

$$
m(a)=\mathbb E(r,s),\qquad n(b)=\mathbb E(d\,e_i).
$$

Here $e_i$ are coordinate vectors. All points of the square $\|m\|_\infty\le1$ and diamond $\|n\|_1\le1$ are achievable by mixing their vertices. Independence makes the mean signed response $m(a)\cdot n(b)$. Require this to equal $V a\cdot b$ for **every** pair, with constant visibility $V>0$.

The responses on the two axes form $VI$, so both sets of two axis vectors are bases. Testing against those bases forces $m(a)=Aa$, $n(b)=V A^{-T}b$ with invertible $A$, even for arbitrary nonlinear encoders. Each row of $A$ has norm at most one. For any sign pair $z$, the diamond bound gives $V\|A^{-1}z\|_2\le1$. Averaging its square over the four pairs yields

$$
1\ge V^2\|A^{-1}\|_F^2\ge 4V^2/\|A\|_F^2\ge2V^2,
$$

by the two singular values. Taking $A=I$ and $n=b/\sqrt2$ attains equality. This is a sharp result for a pure cosine and this table. It does not bound general detectors or arbitrary response shapes.

## Shared preparation

Draw independent uniform unit vectors $R,S$ on the ordinary two-sphere, shared by the two senders and independent of the chosen unit three-vectors $a,b$. Write $r=\operatorname{sgn}(a\cdot R)$ and $s=\operatorname{sgn}(a\cdot S)$. The second sender selects the vector $T$ with the larger absolute projection on $b$ and sends its index and $d=\operatorname{sgn}(b\cdot T)$. Break zero and tie cases consistently. They have measure zero. Each sender's four messages are marginally uniform for every direction.

Since $|b\cdot S|$ is uniform on $[0,1]$ by the area of spherical bands, the selected density relative to uniform area is $2|b\cdot T|$. Hence

$$
\mathbb E(2[Z<32]-1)
=2\mathbb E[\operatorname{sgn}(a\cdot R)(b\cdot R)]=a\cdot b .
$$

Indeed the mean of $R\operatorname{sgn}(a\cdot R)$ is parallel to $a$ by symmetry and has projection $1/2$. Thus planar inputs at angles $2\alpha,2\beta$ give click probability $\cos^2(\alpha-\beta)$. Scramble gives exactly one half by exchange symmetry of the two equally contributing choices. Independent redraws of the two senders' references also give one half by the uniform marginals. The fixed detector never receives the random directions. The inputs carry the correlation into one joint causal event.

**Precision cost.** Replace each random vector by a representative within Euclidean distance $\epsilon$ from a finite partition, weighting cells by area. Only a sign within $\epsilon$ of zero or two absolute projections within $2\epsilon$ of each other can change the answer. A union bound over four signs and the selection gives uniform probability error at most $8\epsilon$. The ideal external reference can thus be approximated.

In contrast, no **finite** shared label with conditionally independent private coins, fixed finite message sets and a fixed response table can give this exact continuous law. At equal settings the click probability is one. For each positive-weight label every combination of the two message supports at that setting must click with certainty. There are only finitely many lists of these supports across labels. Two distinct unit directions share a list. Cross them and every message pair still clicks, contradicting the required probability below one. This argument assumes the label distribution is independent of the settings. It also applies to any fixed finite schedule averaged uniformly.

## Controls

The devices were found by search. The [integer replay](comparison.py) checks the formula independently by direct six-neighbour evolution, with all 25 input pairs including missing senders, three settings, both path directions, two flight distances and three backgrounds. There are 900 raw events. It uses a period of 12 in the in-plane coordinates and 96 layers, beyond wraparound influence at the sample. For the two [mirror templates](../structure/em.md), encode a base representative $Z'$ by $8Z'+3+s_t F$ at $q=384$, where $s_t$ cycles through $(1,1,-1,-1)$. The offset lies between 1 and 5. Every base neighbour sum remains divisible by three by the three-color geometry. The template has zero neighbour sum. Thus the larger rule preserves the encoding exactly and a threshold of 256 gives the same bit. The angular results are mathematical expectations, separate from the finite integer checks.

This is communication by separately prepared slots in a common causal sector. There is no spacelike measurement pair, intrinsic angle label on one pulse, randomness generated by the rule, autonomous click recorder, or distance-dependent rotation in this example.
