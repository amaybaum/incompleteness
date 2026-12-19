# How to check the two-edge implication

**Goal link (§A.47).** For #914, #1723, #1958 and #1973 M1–M3, separate the certified support and operational bound from the physical assumptions and integration in [the analysis](RESULT.md). Use the [law](LAW.md) fixed before the comparisons.

## Reproduction

In an empty working directory with only [Renewal.lean](Renewal.lean), use the repository pin Lean 4.33.0, standard library only. No dependency build is needed.

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Renewal.olean Renewal.lean
```

Source SHA-256 `360931133d85a05fb09880de83a8558872ca0e51f26baf8b439fe4fe8825892a`.
The final author check exited 0. Combined command output SHA-256 `f31e78c307d41b9f0dc6aa49a1b4b2a9697ef9885aea0d42dde8cb64e80687e1`.
The thirteen printed declarations in namespace `Renewal` each report exactly the standard axioms `propext`, `Classical.choice`, `Quot.sound`. The only import is Std. Three author invocations included one development failure for unused section variables under warnings as errors. The final source removes those unnecessary instances from the affected statement.

## Interpretation of the declarations

| Names | Claim and physical correspondence |
|---|---|
| nearest, addPeriod, band | A phase turn is 32 units. Periods in the application are integer multiples of 32, containing zero, closed under subtraction and separated by 32. A rail is 16 units. A position on either side of its nearest period is admitted, including a tie. The congruence for elapsed phase includes error. The translated distance is bounded in both directions. |
| grid, noChange, row | Two closed bands of radius two leave a strictly clear adjacent pair. Inside either selected release the early cut, latency and threshold errors have total scaled radius at most two. Equal enabled rows use the same release. A common missing enable contributes no hit. The result applies to arbitrary selection weights, including zero. |
| transport, separation, rawBound | Couple the two recorded events at the ends of a clear segment. On good attempts the row theorem applies. A graph of integration requires addition and monotonicity only on its domain. Integrate the upper indicator against the lower plus an exceptional indicator. Use the two endpoint interpolation error inequalities to obtain the signed alternatives. |
| twoEdges | For any two folded advances there exists an interior adjacent pair chosen before the event data, with the raw bound for all qualifying measures and events. Its three possible witness segments prove existence. The general rawBound statement works for any clear pair. |
| integerPair, quarterPair | The two fixed installations have the prespecified clear pairs. The rate bracket and periods are explicit hypotheses. The integer result rules out every earlier left endpoint in the integer grid. The rival starts at the first interior point. |
| margin | A service floor of one hundredth and the stated two error ceilings imply a raw discrepancy at least 101/400000 at one of the tested points. |

More precisely, for a physical phase $t$ use $32t$ and rail $16F(t)$. A selected advance is $32\sqrt2 T_i$, allowed modulo the same period group. In a Sample, $r$ is the first folded distance, $E$ is the bound on the magnitude of the extra phase displacement and $\eta$ bounds the comparison offset. The condition $r+E+\eta\le2$ follows from the actual first indication because $16(1/10+a)+32b+16c\le2$. The actual second hit uses a non-strict cut. Coupled permits two different perturbed responses in the same band. It also includes the disabled case. The hypotheses require no distribution of the second fold and no sign of the inverse first fold.

Take the integration graph to consist of measurable integrable functions with their actual integrals on the joint experiment. Only indicators of the two events and a bad set and the relevant sum are needed. The value of the exceptional indicator is the debit $d$. The other four masses are $A(u), A(v), B(u), B(v)$ in that order, $u=i/16,v=(i+1)/16$. Supply base $A(0)$ and $g=A(1)-A(0)$. EndpointError states the two-sided residual limit for the independently randomized source. Its physical derivation and the common good-row coupling must be checked outside the kernel. The signed conclusion avoids extra absolute-value, division and probability library assumptions.

For the named instances $1.41421<\sqrt2<1.41422$ follows by squaring positive rationals. The adjacent period witnesses are $32\cdot91$ and $32\cdot92$. The proof requires the period spacing and existence of the stated folds. For physical phases a nearest integer gives the latter. Integration on the continuous torus, inverse-arc lengths, the fresh-stock calculation, comparator wiring, failure debits and the identification of each layer with real controls remain analytical. These hypotheses have no universal physical status. The earlier charge and exposure partition facts apply to a single full shutter and the integer reuse check to a special marginal. They do not supply this support result. Prefix closure requires matching conditional rows, which cannot be assumed for a running reference.
