# SHEET-5 (I2)
Results SHEET-4: S3 S5 right. S4 WRONG: only 94 of 4096 clouds pass the strict 6-carrier test (delay exactly one), against 487 in the single test. S6: 224/6000=3.7 % passes, but the test has a chance floor, so void as evidence.
S1 right (at rho .01: 80/1500 formed, 11/1500 working; 0 at .1 and .75). S2 right.
Suspected cause: arriving carriers cross debris carriers; equal-speed crossings exchange values, so each debris carrier adds one more delay, or (law 366) crossing of 1 and 3 is unclean.
New test, fixed now: 20 carriers of random values, spacing 24, from the left, after formation is decided at T=72. LONG SERVICE: there are d (0..8) and a sign c (0 = same, 1 = 1<->3 exchanged) with
 output(i) = c(input(i-d)) for all of the last 12 outputs, the same (d,c) for two independent random strings (chance < 18*2^-24 per cloud).
 Laws 362, 366, 355, all 4096 clouds n=6. Report split by d and by formed / not formed. L4 and REL as controls.
Predictions: T1 formed and long service: law 362 more than law 366 (its single crossings are clean); 362 at least 5 %. T2 formed ones have d>=1; without body, d>=1 also occurs (debris carriers hold the value). T3 vacuum d=0.
Chain (repair of S6): both clouds random, same long test, 3000 pairs with law 362 and 366; formed at both places decided first. T4: at least 0.2 %.
