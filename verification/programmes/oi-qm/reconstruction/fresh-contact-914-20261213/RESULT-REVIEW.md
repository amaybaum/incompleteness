# Independent result review · [#914](https://github.com/amaybaum/incompleteness/issues/914) · [PR #1926](https://github.com/amaybaum/incompleteness/pull/1926)

**Signed by Codex, independent non-author result reviewer · 13 December 2026 UTC**

**Author commit** `ddccf3ad6170a535d3cc67e794ed6a93a7a71895`

**[RESULT.md](RESULT.md) SHA-256** `ecbc0674f9c73eefc6f4e23996d555c0e89737ce62d230b94a323d425ce517c7`

**Goal link (§A.47).** Decide when the cut-3 response warrants attributing a negative answer to a fresh encounter, and whether the same interaction supplies usable evidence of trial validity.

**Verdict — pass for the conditional comparison.** No blocking finding or correction. The author and [frozen plan](PLAN.md) digests match the review assignment and [owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7672936298). The recorded admission at 13:15:04 UTC followed the 13:13:57 freeze within the gate. Prior clean calibration leaves the fault comparison open. Without a forward source, the paper correctly stops at the specified preparations. I checked all twelve starts by hand through cut 5.

## Causal and arithmetic checks

* The W2 phase gives lag $+1$ at $x=1$. Its omission changes the tick-1 wire drive from $-1$ to zero. At fixed clean stock, changing vacancy to $a=+1$ changes the right flank sum from $-1$ to $-2$, hence $R$ from zero to $-1$. Only $R$ changes among the outward parents. The same threshold crossing then writes $D=-1$. Under omission the outward wire remains $-1$ because the extra unit rounds to zero. The failure occurs at the flank.
* With a positive residual, subtraction of the flank lag gives $R=-1$ for all three labels. The outward sum is $-1$, so the lag $p=1$ alone produces $D=-1$. The pair at cut 3 is identical even on vacancy. With a negative residual the right flank currents in order $(+1,-1,0)$ are $(0,1,0)$ and $D$ is always zero.
* As intermediate checks I get $\ell=-1+j$, $q=b$ and $W=-1+h$ throughout the table. The central updates must include all three transverse neighbours. For $o=-2$, the $U_0$ currents at 2 and 4 are $-1,+1$. Their shared neighbours reach $+2$ at 5 and $U_1$ reaches $+1$. For $C=2$, the $V_0$ currents at 3 and 5 are $+1,-1$, with the common neighbours excited at 4. The separate $A=-2$ drives $U_{-1}$ to $-1$ at 5. These returns and lag signs agree with the table. The decision sites' backward cones need at most $|x|\le 8$ within the supplied margin of 10. An unmatched end unit rounds to zero.
* The first free-orbit departures for negative targets are at 3, 3, 5 and 1 in table stock order. Only the negative residual changes the positive target through 5. The sign reversal at $X_+$ after a cut-3 pulse and the late positive responses on negative-residual stock supply no second occurrence of the specified event.

## Decision and limits

The clean flank vectors distinguish all three labels at 2 and survive as lags at 3. The clean outward pair already merges the negative target with vacancy. Within each defective stock, positive target and vacancy agree through 5 on both flanks and both outward sites, including the initial slots. This defeats even a common decoder of those histories. A reader with further inputs would require a separate comparison.

Of four cut-3 indications, only the clean one certifies fresh acquisition given its stock. The others include a coincidentally correct answer, a wrong answer and a false assertion on vacancy. The hypothetical rule misses two requested negative answers and never indicates yes. Only clean stock supports both specificity and coverage among the crossed alternatives.

The conjunction $D=-1$ and $p=0$ settles provenance on this finite domain. It requires no chain of trusted observers in the proof. The earlier distinction is lost locally at cut 3 and no timed veto or later use is shown. Physical preparation, independent choice, readiness and failure handling remain open. The result establishes neither a general solution to the validity regress nor a quantum restriction. Physical measurement sourcing remains **NOT PASSED**.
