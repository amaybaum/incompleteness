# What the kernel checks

**Goal link (§A.47).** For #914, verify the key inequalities that separate an achievable score from an upper bound and an operational equivalence from a one-read coincidence. Read [RESULT](RESULT.md) and [BENCHMARK](BENCHMARK.md) with [LAW](LAW.md).

Use the pinned Linux Lean 4.33.0 distribution (archive SHA-256 `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`). In a clean directory containing the two sources and no previously generated objects, with the pinned binary on the path, run in order

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Response.olean Response.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Support.olean Support.lean
```

The sources import Std then Response. The two final author invocations exited successfully with warnings treated as errors. The declarations use commutative rings with the order hypotheses printed in the files where needed. No experimental data, decision oracle or scientific axioms enter the proofs.

| Source | SHA-256 of source | SHA-256 of successful console output |
|---|---|---|
| [Response.lean](Response.lean) | `0e872cabe69f71809ea5947ba32e106ea8763b8b7109f2ae304891c484aae8ab` | `886c597c876a5f4ceca87b9e38a136c520d4b3cd81887cc774ae1f4c1115813f` |
| [Support.lean](Support.lean) | `3a91d58e6875d38d94de72d8e8da5d82cfda52df63115159a1456d264eb8ae2f` | `3fd8989159970cc63f9fced69e18f90770919f1ef963d724559dcf66374ce45d` |

## Principal declarations in TwoReads

* **branches**. Given nonnegative radii summing to two and two points with the same horizontal coordinate inside the respective disks, their mean lies in the unit disk. Application to operator norms needs the effect decomposition and trace-norm argument of BENCHMARK.
* **support**. If the two scaled contrasts obey the first and second inequalities for orthogonal contrasts of lengths r,s with squared lengths summing to one, and two unit-disk constraints hold, then the weighted score is at most the nonnegative square root of twice the sum of squared weights plus the second weight times the square root of two. The weights here multiply the first and **twice** the second contrast, with at least one positive. The proof takes the square-root equations as hypotheses. This is used for both the quantum benchmark and the endpoint stock comparison.
* **maximizeAxial**. The positive length ratio at a maximum and a one-sided stationary inequality at fixed signal are inconsistent given the displayed size and sign assumptions. See RESULT §2 for the reduction including the angular derivative, the domain of strengths and the two trigonometric bounds. The ring variables u,v in this statement are effective signals. D,L are derivative factors.
* **repeatEvent** and **parityBound**. Normalized equal-sign event mass is recovered from the correlation. Given the projection bounds, orthogonal second-moment constraint and a comparison of that event, the nonnegative scaled score excess squared is bounded by one plus twice the distinguishing gap. Constructing the physical test and proving the projection bounds require RESULT §5.

Each of these and every printed helper (sqMono, sqReflect, square, diskDot, nm, slope, constantTerm and noTilt) reported exactly `propext`, `Classical.choice` and `Quot.sound`. Replay requires the same inventory and explicit examination of the hypotheses. No proof in these files depends on the numerical success of a prior investigation.

## Outside the kernel

The physical flow, probability integration, conditioning, coverage of controls and input laws, all moment and geometric identifications, differentiability and endpoint tests, optimization of the remaining scalar functions, convexification, sharpness constructions and interference interpretation are analytical. In particular no formalized matrix theorem about all quantum instruments, continuous apparatus theorem, or physical preparation and isolation theorem is claimed. The scalar proofs address those arguments only through the stated interfaces. The repeated-read menu and the physical comparison paths require independent assessment even when the inequalities replay.
