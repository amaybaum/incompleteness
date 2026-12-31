# A finite decision test for a useful copy

Writer proof, #2131 · WP-2 · goal #1973 M2 and M4. Does an informative record require the observer to sacrifice a future measurement? Here is a test using only a table of ordinary conditional probabilities. The separation of labels, sharp tests and joint protection are hypotheses about access.

## What is restored?

Fix a set of physical preparation labels h, possibly infinite. A controller's initial state and all other relevant resources have specified laws at h. Let V be the finite-dimensional real span of 1 and a menu of accessible event probabilities $f(h)$ in [0,1]. The menu is chosen **before** the experiment. Only finite mixtures are needed. Call two mixtures equivalent if they agree on V. Assume that each comparison used in the proof can be prepared and is protected for the *joint* record of the proposed protocol. Each h has a common response across these implementations. Sender-dependent apparatus is an extra channel.

For each event B in the retained archive let $r(h)=P(B|h)$. On each later test f, use the **same** saved record with a free choice of test. Impose

$$
P(B,\text{later yes}\mid h,f)=r(h) f(h). \tag{1}
$$

This is operational restoration even after conditioning on the record. It is stronger than checking the late statistics with the record ignored. It follows when the complete variables determining the next test have returned to their old law at h even conditional on the archive, and new controls and noise have their old independent laws. It may also follow without microscopic renewal. For example, suppose returned conditional test vectors lie in one fixed convex set of possible vectors. If the unconditioned restored vector at h is extreme there, then its decomposition according to B and its complement has that vector on every branch of positive probability. This argument requires actual closure for post-measurement branches. It is invalid if a controller can supply test vectors outside that set. For a late deterministic test at h, restoration in the mean already gives (1) at h for that test.

## A graph one can compute from the menu

Take a basis $f_1=1,f_2,\ldots,f_d$ from the tests and write $a(h)=(f_j(h))_j$ as a row. Choose d physical pivots $h_i$ for which the rows form an invertible matrix A. Existence follows from linear independence. Write uniquely

$$
a(h)=\sum_i c_i(h)a(h_i), \qquad \sum_i c_i(h)=1 .
$$

Join h to pivot i whenever $c_i(h)\ne0$. Ignore self loops. This graph has at most d components. The edges are a calculation with preparations, not a statement about physical wiring. For each h compare the two mixtures formed by moving negative coefficients in this equality to the left and normalizing. Only these comparisons are required.

**Criterion.** Under (1), the archive and one free later test respect the protected comparisons if and only if the *entire law of the archive* is constant on each component.

For an event B, protection applied to each product event in (1) gives

$$
r(h)a(h)=\sum_i c_i(h)r(h_i)a(h_i).
$$

By invertibility, $c_i(h)(r(h)-r(h_i))=0$ at every pivot. Conversely this edge condition gives the displayed equality. Thus every product $rf_j$ lies in V, because its values away from the pivots are obtained by the same interpolation as the unique member of V matching it there. This includes r by the constant test. Complements and finite linear combinations give all joint events for a binary later test. This actually protects *every* mixture equality on V. Other later measurements need inclusion in the span. The same conclusion is the requirement $rV\subseteq V$. It does not depend on the pivot choice.

The converse is statistical. A physical model can realize the table by storing a component label and drawing a record from its law while leaving h available to a fresh decoder. Treating h or a component label as directly readable in a given world would beg the access question. No such accessibility follows from the test. If a record was already calibrated, its actual probabilities must obey the criterion. For independent sequential records given h with laws constant on components, products of those probabilities remain constant on components and the same argument applies to every finite sequence ending in a test from V. An uncontrolled history or an enlarged test menu needs a new analysis.

## Tolerance and implementation

Write $M_h=1+\sum_{c_i<0}|c_i|$. For each of the stated comparisons suppose the joint-record TV is at most $\delta$. Suppose the actual joint probabilities differ from (1) by at most $\eta$ uniformly over h, B and basis tests, including any earlier-record drift across choices. On subtracting the unnormalized sides the vector defect is bounded entrywise by $M_h(\delta+2\eta)$. Multiplying on the right by $A^{-1}$ gives the edge budget

$$
\operatorname{TV}(R_h,R_{h_i}) \le
\min\left(1,\frac{M_h\,\|(A^{-1})_{\cdot i}\|_1}{|c_i(h)|}(\delta+2\eta)\right).
$$

$R_h$ denotes the archive law. Sum costs along any path and cap at one. Near-zero coefficients and poorly calibrated pivots make this bound weak. This is a sufficient tolerance estimate, not a universal sharp constant. For finite labels, tests, archive events and comparisons the exact inequalities can also be optimized as a linear program in event probabilities for fixed tests. A measured comparison must include mixture creation errors. A basis consisting of formal linear combinations instead of actual test columns would require separate error factors.

## How little protection can suffice?

* With a simplex of d independent labels and no others, every pivot is isolated. No equivalence between distinct mixtures constrains a record. Measurement by reversible classical copying can work.
* With the two X and two Z poles of [the cut experiment](CAUSAL.md), choose columns $(1,P(X+),P(Z+))$. There is just one relation, $a(Z-)=a(X+)+a(X-)-a(Z+)$. **One mixture equivalence and two binary later tests** connect all four preparations. No information in a retained record can coexist with (1). If conditional returned vectors remain in the diamond spanned by those four preparations, marginal restoration on the four extreme points already suffices. In the hidden-table implementation the conditional predictions can sit outside that diamond, for example $(P(X+),P(Z+))=(1,1)$, even though averaging returns the original vertex. An extra constraint on the conditional range is substantive.
* For unit directions in any finite dimension at least two with V exactly the span of the constant and coordinate functions, affine responses give $r=\alpha+b\cdot h$ and the edge condition is equivalent to requiring $rf$ affine for every coordinate. If $b\ne0$, then $(b\cdot h)^2$ is affine on the sphere, an impossibility since it is even and nonconstant. The finite comparison result needs no spherical assumption.
* At d independent rows plus **one** extra physical row with all coefficients nonzero, all d+1 vertices are linked. In a two-dimensional probability table a single four-row circuit with no three collinear already suffices. Conversely rank d with only d rows has no such restriction. Equalizing just the marginals does not implement the circuit test.

**Why this supplements the previous result.** The earlier [triangle bound](../both-outputs/READINGS.md) allows unknown conditional survivors but needs a geometric menu. The graph trades that geometry for a condition on the restored process or on the states it can deliver. A larger span need not give the same conclusion. For example allow separate affine laws on two hemispheres with the equator assigned to one side. Multiplication by a hemisphere indicator preserves that larger span. A connected graph can exclude a fresh independent reread of a protected state even when exact classical restoration of its microscopic realization is possible.
