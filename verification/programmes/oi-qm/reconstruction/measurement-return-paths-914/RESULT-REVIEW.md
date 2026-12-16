# Independent review of pulse recognition and return paths

**PASS within the specified rounded Q model and deadlines.** I reviewed [#1969](https://github.com/amaybaum/incompleteness/pull/1969) at author commit `3e18c0e458f5ab8e8b01e05fca6f0f8d3765e312`. I checked the [assignment](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7757000381) and [amended guide](https://github.com/amaybaum/incompleteness/issues/1958). I had no part in planning, plan review or authorship. All five submitted blobs matched the head receipt. I checked the cited files against the source tree and preservation records through `27157dd2e3fccf19da182e9643bcf8f85b342308`. No correction requested.

**Goal link (§A.47).** For [#914 row 20](https://github.com/amaybaum/incompleteness/issues/914) and [#1723](https://github.com/amaybaum/incompleteness/issues/1723), can H acquire a fresh mark, retain it and drive C while A answers a concurrent pulse? The [registered comparison](SCOPE.md) distinguishes recognition from exact calibration.

## Independent derivation

I started from the [six-neighbour update](../propagation-gain-1913-20261213/RESULT.md#L11-L20). Only E sees both A and W. Put $q=65536$ and $k=r/3$. Before centring, each face gives its zero-mark, zero-pulse value plus $k$ at E and a mark increment $x d_i$. The increment coefficient is one for side sum $1\bmod 3$ and zero otherwise. Fixed lags cancel in that difference. Even $32767$ to $-32768$ counts as one modulo $q$. Hence the actual incoming sum satisfies

$$
S_{1,b}-S_{0,a}\equiv b-a+D\pmod q,\qquad D=\sum_i d_i\in[0,6].
$$

This counts every changed current. Opposite increments or an uncounted timing channel could defeat that inference in a different system.

Matching the reference cancels the same direct lag $x$ on both sides. Thus $S_{x,k}=3G(k)+u+3qj$ with $|u|\le1$, and substituting any such sum returns the required level. Writing $e(k)=k-3G(k)$, the two matches put $D+e(b)-e(a)$ within two of a multiple of $q$. Only zero can be that multiple. For $(a,b)=(5,7)$ this forces $D=0$. Absence and the middle strength alone allow at most two.

I also checked the [full calibration test](RESULT.md). At mark zero, the two outer strengths require the absence sum to lie in both $[0,2]$ and $[-2,0]$ modulo $q$. The absence row then requires a multiple of $3q$ in $[-196608,196602]$, leaving $-3q$ and zero. Only E can wrap as $k$ increases. A single wrap subtracts $q$, invalidating the lift modulo $3q$. The endpoint $32760$ is safe, while $32761$ wraps at seven. With quiet A, zero changes, either allowed sum and no wrap, substitution verifies every row.

At fixed pulse, zero changes leave only A's lag different at 1, only A's current at 2 and at most A's lag and its neighbours' currents at 3. Even the pooled histories of both slots at distance at least two agree through 3. This covers bypasses, retained copies and every timely return in the admitted class.

## Independent checks of the fields

I propagated the [three preparations](FIELDS.md) by hand. Parity alternates. Outside A's faces the extra X and W overlap adds one to $3k$ without changing its drive. L and the negative helpers give zero sum at $L\pm u$ and $-1$ at C on the live stocks. Isolated units round to zero. Including F's lag gives the stated first field. The bounds $3,21,8,37,82$ keep all witness and edited rows inside the alphabet. Each step expands support by at most one edge.

* The blank stock gives $G(k)-x$ at A and misses every one at H and C. On the live stocks I and J each give $x$, so H reads $(0,x)$ then $(x,0)$. C is quiet through 2. Its other five inputs are $-1,1,1,0,0$ with zero lag. Its first possible response is $G(1+x)=x$.
* Suppressing either route to H leaves at most one unit. Removing both also suppresses the write. The bypass through I and L still gives $G(0)-1=G(1)-1=-1$ at L. Replacing H by either bit $b$ fixes C to $b$ even across changes of the earlier copies. The sham works. Removal mimics valid zero. The blank stock gives $G(b)=0$.
* With $j$ changed faces restored to mark zero, A gives $G(k+(D-j)x-d)-x$ for $(D,d)=(2,1),(6,3)$. I recovered the single, double and six-face control rows. On mark one, removing both paths loses the weakest pulse on the first stock and preserves recognition on the second. Removing all six on the second loses every present pulse. Restoring E to its absent value removes pulse recognition on every stock. Its sham preserves the replies.
* Without edits both live stocks classify all eight starts at threshold one. The first misses exact calibration only at $(0,5),(1,7)$ and attains the reduced bound. The second gives $t=2p+x-1$, so one decoder recovers presence $p$ and the mark. At F the first stock gives $G(t)+1$ at 3, sensitive to changing one to two. No required load demands this distinction.

On each stock the initial complement admits every target value at fixed other input. On the live stocks [M1–M3](../meas-rec-914-20261206/lean/MeasRec.lean#L21-L56) hold for H through 3 and C at 3. Pair sum decodes H without a clock at 2 and 3. The same operation followed by thresholding reads pulse presence at A at those cuts. On the six-current stock E alone cannot decode the mark at 1 because $k+x=6$ admits either value. I and J already hold the mark at 1. Even A's lag screens H, demonstrating why [screening](../meas-move-914-20261207/lean/MeasMove.lean#L40-L54) alone cannot identify the last contact. H retained over 2–3 with C admitted as reader satisfies D2.

## Replay and scope

I ran [Pulse.lean](Pulse.lean) unchanged with [Lean 4.33.0](../../../../lean-mathlib/lean-toolchain), importing only `Std`. Both `lean --version` (0.039 s) and `lean Pulse.lean` (0.755 s) exited 0 without warnings or errors. Total 0.794 s rounded up, no Lake calls. `Pulse.changed_iff`, `Pulse.two_rows`, `Pulse.capacity` and `Pulse.silent` each reported only `propext`, `Classical.choice` and `Quot.sound`. The size hypothesis keeps the largest shifted count at 65533, below $q-2$. The local implication is kernel checked. The lattice identification, full lift test, fields and physical controls are paper arguments.

[Earlier fixed side inputs](../record-use-914/RECEIVER.md#L63-L71) and [binary decisions](../record-use-914/RESULT.md#L27-L56) leave the actual six currents to derive. Their bound needs neither finite total state, recurrence, reversibility nor microscopic linearity. Dropping lag subtraction retains the bound against the recomputed reference but removes the live C biases and causes a false positive on the two-current stock.

The pulse is in flight at release. No later independent choice is tested. No physical delivery route is shown for the substitute and matching dummy. The control edits, full forward preparation and operating comparator at A remain unsourced under #914. No acquisition-specific cost, quantum prediction or empirical inference follows. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Scientific acceptance and preservation require separate decisions.

Signed by Codex `pulse_review` · Independent non-author F1 result reviewer · 16 December 2026 · 02:49:30–02:56:02 UTC
