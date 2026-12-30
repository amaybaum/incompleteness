# A finite test for too many coordinates

A second derivation of the dimension obstruction, conditional on the tensor generator in [CONTACT §2](CONTACT.md). Its purpose is to exhibit particular settings and an error margin instead of optimizing the test direction given a fitted tensor.

Let $F$ be any nonzero alternating three-form and $C,C_a,R$ as in CONTACT. Set $r=\operatorname{tr}R=\sum_{ijk}F_{ijk}^2>0$. In the inferred unit-ball metric choose any orthonormal basis. Use every ordered pair of distinct axes $a,b$, each with both signs of $b$. Test opposite $a$ on the first port and along $u=(-4a+3b)/5$ on the second, where $b$ includes the sign. Each is a unit test. The probability and first derivative vanish at zero contact time. The second derivative in CONTACT gives

$$
 20p''=a^\top Ra-3b^\top Rb+2a^\top Rb+6|C_a b|^2 .
$$

Indeed $a^\top C_a^2 b=0$ and $b^\top C_a^2 b=-|C_a b|^2$. Average over the sign to cancel the off-diagonal term. Sum over ordered pairs. Each diagonal appears $d-1$ times in either slot, and the squared norms sum to $r$ since equal-axis terms vanish. Thus

$$
 \operatorname{avg}p''=\frac{4-d}{10(d-1)}\frac{r}{d}.
$$

For $d\ge5$ at least one of these $2d(d-1)$ tests has $p''\le-r/(40d)<0$. Given exact zeros of the lower orders it would predict negative probability for all sufficiently small positive times. Even uniform additive errors strictly below $r/(40d)$ in the second derivatives alone cannot fix this. Initial leakage or changes in earlier reductions require separate bounds. This is a derivative test on ideal preparations, not a finite-sample or finite-time rejection threshold. Dimension four gives zero average for these weights, but rank already implies odd dimension and CONTACT has a separate optimized argument.

The result is an obstruction to extending the *specified* generator. The dimension formula on its own does not imply existence at $d=3$, proved instead by the swap realization. For a normalized seven-coordinate cross product the finite average is $-3/10$, while optimizing the direction for one orthogonal pair gives $(6-\sqrt{52})/4$.

**Formal scope.** In `Curvature.lean`, each entry records $R_{aa},R_{bb},R_{ab},|C_a b|^2$ and the two scaled second derivatives $20p''$ for one ordered pair before sign averaging. With $k=d-1$ and scaled per-entry slack $s$, `budget` proves the summed inequality on any finite list of rational entries, `deficit` uses the three stated sum identities to bound the total slack below by $2(k-3)r$, and `noContact` excludes the list at zero slack for $k\ge4$. The identities, generator, choice of tests, derivatives and real statement are paper mathematics.
