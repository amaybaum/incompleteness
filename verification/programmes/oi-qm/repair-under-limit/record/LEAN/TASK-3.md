# Card LEAN 3 (until 15:27 UTC; limit raised to 260 s in all, about 130 left)
The other half: the cycle repairs and the late answer is exact. ../BUILD/REPORT.md (code) and ../BUILD/REPORT-2.md (rules 2, 6, 7), q = 3, digits in ZMod 3.
1. The code: the four combined digits S_1..S_4 pair to zero with each other and with X = sum x_j, P = sum p_j; X and P don't pair to zero; the 40 single shifts give 40 different non-zero syndromes (finite, `decide` on small pieces).
2. One undisturbed cycle, ALL contents with S = 0, ALL single shifts, ALL probe partners p and token digits: after four probe passes (B1 gates with kick), show, look-up and take-out, S = 0 again and X, P are what they were before the shift; the sum of the five late answers is X, P or X+P. Any number of cycles by induction, with arbitrary shifts, one per cycle.
3. Joined with Kick.lean if cheap: the same gates; so one theorem "repairs for ever AND keeps the limit" for the same list of contacts, with the start conditions written out. Say plainly what isn't joined.
File Cycle.lean. REPORT-3.md, at most 25 lines.
