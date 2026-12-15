# Validation and trace convention

[Admission](ADMISSION.md) · [Registered scope](SCOPE.md) · Author checkpoint, pending independent replay

Run `python3 -B validate.py` with assertions enabled in a copy of this directory. The expected exit is zero and [controls.json](controls.json) gives the structured result. A failure stops interpretation. [domain.py](domain.py) contains the same update, local equations, scoring and complete-pair digest used for the comparison.

## Complete states

Each cut t stores two sparse maps in lag, current order. All omitted entries are zero in signed representatives. Lag subtraction with the drive rounded down after adding one and dividing by three gives the raw next current. Reduce it modulo 65536 into [−32768,32767]. An updated site outside the union of both maps and all face neighbours of the current map has blank lag and blank parents. Both of its new slots are therefore zero. This proves the step is exact on the infinite lattice by induction, including in reverse. The inverse subtracts the new current from the same drive. A diagnostic edit uses the changed cut, with its earlier prefix intact. Reverse to that changed cut, restore the two original pairs, then reverse the prefix. No discarded edge, periodic image or inferred boundary value is used.

For comparison hash the ASCII sequence below with SHA-256, using LF after each line and decimal integers without leading signs on nonnegative values. For **every** cut t from 0 to the horizon inclusive, emit `@t` with t replaced by its number. Then for each pair with either entry nonzero, in increasing numerical lexicographic order of the three coordinates, emit `i,j,k,lag,current` with all five fields replaced by their signed values and no spaces. This includes empty cuts. The starts, rule, edits and horizons regenerate every value. The digests compare all pairs including the implicit exterior and do not by themselves establish correctness.

## Calibration keys

[Q checks][gain] and [L4 law and controls][mix] are analytic references. Each Q control below checks complete inversion as well as forward values. O is the origin. X and Y are positive unit axes 1 and 2.

| Keys | Inputs and horizon | Discriminator |
|---|---|---|
| double1, double-1 | Current ±2 at O, through 1 | First current ±1 precisely at six faces |
| K2, opposite | Lag on O and X+Y, signs ++ or +−, through 6 or 4 | a,0,−a,−b,0,b,a,0 from −1 with a on O and X+Y and b on X,Y. Opposite signs cancel the shared drive and return after four. |
| lowSix, lowLag | −32768 on all six current faces or at the origin in lag, through 1 | At O the first drive −65536 reduces to zero. Lag negation at the lower representative returns the same value. |
| edge, sum, bypass, loss, each suffixed 0–3 | Use respectively (p,q,k) = (32767,0,6), (0,3,9), (0,−1,3), (0,1,3). The suffix selects (m,n) from (p,0),(q,0),(p,k),(q,k) in order. Lag −m at X, current n at 2X. Through 2 except loss through 4. | edge tests a negative representative crossing. sum is additive. bypass suppresses one contact while another changes. loss checks a relayed difference and later cancellation at O. |

For a local comparison a,b,c,d use the centered prediction P = ρ(b+c−a) on each lag and each parent before summing. If all incoming values in d agree with P, write s for each sum of the six currents, r(s) = s−3G(s), E = r(s_a)+r(s_P)−r(s_b)−r(s_c). The defect ρ(d′−P′) is ρ(21845 E), since 3 times 21845 is −1 modulo 65536. A crossing count is (s_b+s_c−s_a−s_P)/65536. In edge the currents at O at 2 must be 10922,0,−10922,1 and the defect 21845. Each of the other tests has zero net crossings.

## Event fixtures

The seven additional traces are **synthetic**. Only the event and window scorer is being tested. They are defined through 13, with proper slot overlap and blank unspecified currents. For clean1, clean-1 and clean0 use x = 1, −1, 0 respectively. In both channels set R at 9 and R+v at 10 to j. When x is present set O at 0 to x, H on that channel at 7 to −x, and its H at 9, B at 10 and A at 11 to x. blank0 is completely blank, providing the free field. The clean triplet must pass. Showing clean0 for every label must fail retention, use and commitment. residual1 instead of blank0 for the positive free field has a single 1 at the positive H at 6, forcing a blank current but failing lag at 7. early1 moves the positive act to 6. duplicate1 keeps both 6 and 11. Both must fail, with exact event lists. No calibration trace supplies a physical witness.

[gain]: https://github.com/amaybaum/incompleteness/blob/a568a11c6baf2297adc56b6e7ff1ed2aaedbee44/verification/programmes/oi-qm/reconstruction/propagation-gain-1913-20261213/RESULT.md#L125-L147
[mix]: https://github.com/amaybaum/incompleteness/blob/a568a11c6baf2297adc56b6e7ff1ed2aaedbee44/verification/programmes/oi-qm/reconstruction/cumulative-access-1723/L4.md#L9-L33

## Author run

All 22 Q cases and the seven scorer traces met these checks on 15 December 2026. The first and only run began 08:56:00.556865 UTC and ended 08:56:00.888925 UTC. Command in Bash, including startup, with assertions enabled and no installed dependencies

```sh
( ulimit -v 524288 && timeout -s KILL 5s taskset -c 2 python3 -B validate.py )
```

Shell elapsed 0.332060 s, user 0.267 s, system 0.062 s, exit 0. Python peak RSS 10,496 KiB. The author directory used under 64 KiB at this checkpoint. No physical trials are represented here.

| File | SHA-256 |
|---|---|
| domain.py | `fb8abb64776fb91baea4adb47b57e2dcbfa6ed67becbccbfd0ef3380e2e54402` |
| validate.py | `3ceaa23843331b23dc4ca46cff2b1bd9d32837814bad0ac3de80bb054c345f7d` |
| controls.json | `ab8d92af8083cd3281cfdc9837b0c872f11c0967eeb2cc92bb08d3d984ee5061` |
