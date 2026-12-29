# SHEET 3 (I1) - corrections and additions to sheet 2, before runs 2c,2d,2e,3a,3b
Correction: the pair state (r,w)=(0,0) is two identical bits in one place, which the cell law excludes. It is removed as a target (3a).
## 3a: survival of a pair versus range R=2..8, all states, u=1..8, P=0,1. PREDICTION: per-impact survival grows with R only slowly (70-95%),
 never reaches 100% for all u. So lifetime under repeated impacts is a finite number of impacts, not exponential in R.
## 3b: object as recorder. Fixed resting pair (R=3, orbit r=1,w=0). Command: projectile 1 with u in {3,4,5,6} (4 values), offset 0..23 (uniform).
 It leaves. At a later fixed tick (wait 200) a probe u=5 arrives, launched relative to the pair's ORIGINAL position from distance 600.
 Measure: is the pair still bound; mutual information (exact count) command -> probe exit velocity, given survival; controls: no pair (0 bits);
 no first projectile (0 bits); pair force off after command = ordinary relay. PREDICTION: >0.3 bit given survival; 0 for controls.
