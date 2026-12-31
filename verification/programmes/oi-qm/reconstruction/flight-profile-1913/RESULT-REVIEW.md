# F5 · Independent non-author result review

**PASS for both exclusions.** I checked [the result](RESULT.md) line by line against the frozen [plan](PLAN.md). On blank centered rounded Q there is no nonblank finite pair satisfying $Y_{t+3}=\tau_{e_1}Y_t$ with magnitudes at most four and projection inside one fixed transverse $4\times4$ square, either with the nine-tick bound or with that bound removed.

**Goal link (§A.47).** This rules out one way for a finite record carrier to advance autonomously and clear its wake under the OI-superset objective. Other periods, widths and amplitudes remain outside the test. Formation, species identity, readout and #914's common preparation remain open. No physical premise, acceptance or preservation follows. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Claude remains suspended. All unrelated stops stand.

## Exact scope

I recomputed all five Git blob IDs against the coordinator's receipt for [#1953 at author head](https://github.com/amaybaum/incompleteness/commit/454310d42e588f6dca38bcdd7b6b836d5c634226) `454310d42e588f6dca38bcdd7b6b836d5c634226`. All matched. The plan matches the owner digest.

| File | SHA-256 |
|---|---|
| PLAN.md | `e3615845b304cd3a7d449eff89016527a700e7b24a3800c4e6b0f10dff024518` |
| PLAN-REVIEW.md | `55ec663ce93de115f49fa8f0b931c8798be9bc3cd9d6bd8b63eaacf35bd50996` |
| ADMISSION.md | `5af4dd48fded62ec0b941709c33e7eb50a83507235c58114ad07f9a898b098ab` |
| RESULT.md | `b3910177edc3eecafbd40b83ae717c71de3b2114c6bb482e8f296c419d755de8` |
| profile.py | `7f455c0f442e445bf8e7fced796ae2c92cdf5eff8c5b5ef34ac8411d707a094c` |
| [verify.py](verify.py) · reviewer | `f4500804003b9f6dd88e7f014300e6fdc39b82583972466af2b61ff80d7f72fd` |

## Independent checks

* **§1.** Modular subtraction recovers either outer slot. Both directions preserve finite cuts and commute with translation. Iterating gives $y_t(x,r)=y_{t-3x}(0,r)$. Each residue class of the plane-zero profile comes from a single finite slice, so a first index exists. Normalize it to zero. Conversely $x=(t-n)/3$ gives at most three axial positions per slice under the nine-tick bound, and $s+3-3x=s-3(x-1)$ shifts both $s=t-1,t$ correctly. The nonzero first slice prevents a blank orbit.
* **Rows.** The faces give offsets $\pm3$ and four transverse steps. Both outer slots have coefficient $-3$. The limits $24,8,12$ on absolute sum, drive and unreduced output preclude wrap. I checked the signed residual test in both directions for all $49\cdot9^2$ sum, memory and output triples. Every centre occurs at $x=0$. Outside the enlarged box no term can be occupied. The 540 rows include empty centres and phase boundaries. Since $t+x=n+4x$, both spacetime parities are retained.
* **§2.** Rows $-3,-2$ bound both early slices by one. For each first site and sign, row $-1$ requires $\sigma a_{2,q}\ge2$. An outside normal reads only one edge entry, excluding 24 roots including corners. In each of eight interior roots row 1 requires at least eight from at most eight, forcing $\sigma a_{2,q}=2$ and $\sigma a_{4,q}=4$. Row 3 then needs 17. Exactly two transverse neighbours are on edges, giving at most $1+4+2+8=15$.
* **§3.** The 324 retained rows read no later than index 8. Restriction preserves each term and first entry, without assuming a blank tail. I repeated all 32 checks on those rows. As an arithmetic cross-check, `verify.py` rebuilds each system from spacetime offsets. For edge roots it subtracts the exterior row from row $-1$. For interior roots it weights rows $-1,1,3$ by $12,3,1$, subtracts three times each transverse neighbour's row $-2$ and the two exterior rows at 3. After multiplying by the root sign, the upper bounds are $-3,-32$ against required minima $-2,-30$ respectively. This cancels the intermediate terms of the same proof. Zero search nodes, splits or class deletions. Witness removals do not apply.
* **§§4–6.** I checked the author source and the cited K2, gain and SIG1 passages. My separate full-cube controls use Manhattan distances and signed nearest division. Both spreads, central wrap, forward and reverse transient gains and omissions, K2 return at six and failed older-slot shift at three agree. SIG1's infinite wire reverses sign after the shift. Blank has no root. The toy control rejected deletion of feasible 4, accepted witness 2 and exhausted $[0,1]$.

## Replay and limits

Run once each in Bash on Linux with Python 3.12.14, in fresh directories containing the respective script.

```bash
ulimit -v 524288 -f 32768 -c 0
time taskset -c 0 timeout --kill-after=1s 5s python3 -IB profile.py
time taskset -c 0 timeout --kill-after=1s 5s python3 -IB verify.py
```

Both exited zero. Clean replay matched stdout byte for byte, SHA-256 `3a4bd0089867a6f44e821e0469b50f6a8ed2805c577c71d4e5d8c561fc17c12a`. The verifier imports no author code and reported controls OK, then 24 edge and eight interior exclusions in each system (540 and 324 rows). Wall times were 0.065 and 0.069 s, peaks 7,168 and 7,424 KiB. Initial timing probe lacked `/usr/bin/time`, so I used Bash `time`. No scientific failures or retries. Measured command groups through the checks totalled 0.603 s including setup. Charge 5 s conservatively for all review computation including the probe, diagnostics and recording, plus the author's 10 s per ledger. Both are within separate 30 s budgets. One serial core, under 32 KiB review scratch and ample headroom against 512 MiB RAM and 32 MiB disk.

Signed by Codex `flight_review` · independent non-author · window opened 2026-12-15 04:49:53 UTC · signed 2026-12-15 04:53:06 UTC
