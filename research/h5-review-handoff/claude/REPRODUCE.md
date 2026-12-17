# Reproduction instructions

Environment used: Python 3.13.18 / numpy 2.5.3, Linux x86-64. No other dependency. No network access is needed.

From the `checks` directory:

```sh
python3 -I checks.py            > out/checks.out   # seeded Monte Carlo and exact small checks (report F3, F4, F6)
python3 -I excl.py              > out/excl.out     # exclusion test, q = 3 and 5 (report F5)
python3 -I excl2.py "$PWD"      > out/excl2.out    # q = 7, 11, 17, 31
python3 -I excl3.py "$PWD"      > out/excl3.out    # larger rings, q = 11, 13, 23
```

`excl2.py` and `excl3.py` import `excl.py` from the directory given as their argument.
Total run time is a few minutes on one core; `excl3.py` is the longest. Memory use was not measured.

Expected results:

- `checks.py` uses seed 20261216 and 4,000,000 samples. Its Monte Carlo figures are statistical
  and should agree with the stored output to about three decimal places. The generator is seeded,
  and the stored figures match those printed by the first run in the same environment.
- The `excl*.py` scripts enumerate exactly. Entropies are computed in floating point from exact
  counts, so the stored outputs should be reproduced to the printed precision.
- Every stored output ends with `exit 0`. That line was appended by the shell, not by the script.

Decision rule of the exclusion test, fixed before it was run: the additive rule from a half-known
start must not exceed 1 (in units of log q), and the additive rule from a pair-known start must
exceed 1. A verdict for a rounded rule is printed only when both hold.

Corpus sources were read from the repository's `main` at commit
`b56d24bc8297bca63890fc96e0e479a7d1b08310`. They are not copied into this archive. The paths used:

- `verification/programmes/oi-qm/phenomena/copy1-1210-20261206/` (RESULT, PLAN, PRIOR-ART)
- `verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/` (STATEMENTS, lean/TheoremGBridge.lean)
- `verification/programmes/substratum/nl-energy-1049-20261201/` (NE-AUDIT, NE-PAPER-RESULT)
- `papers/Main.md`, `papers/SM.md`, `papers/Computation.md`
- Issues 914, 1958, 1973, 1974, 1602 as they stood on 2026-12-16
