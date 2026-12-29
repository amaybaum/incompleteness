# SHEET-3 (I2)  Generic clouds in blank surroundings, for the OBS laws nearest to the released table
All six OBS laws at distance 3 are taken: 355, 362, 366 and 978, 998, 1002 (expected mirror images under x -> -x; checked, not assumed). Controls: REL (released table), L4.
SWAP body, fixed now: a rest body b such that each of the inputs R1,R3 gives again a SWAP body, and the value of the carrier leaving to the right on the NEXT input equals (injectively) the last input value.
 Computed as the largest closed set in the one-carrier automaton BEFORE clouds are run.
Start: all 4^n clouds on n neighbouring sites of one class, n=6 and n=8, vacuum elsewhere. No selection.
FORMED, decided at T_f=72 before any event reaches the body: the window |site|<=24 around the cloud holds exactly one SWAP body and nothing else, unchanged after 12 more steps.
EVENT: one carrier from the left with value 1 or 3. CUE: one carrier (value 1) 60 sites behind. Read-out: value of the last right-moving carrier at site D=+40 in the fixed 60-step window after the cue is due. No cue -> must read "none".
WORKING: read-out differs between event values; reads none without cue.
Report: P(formed), P(working|formed), P(working) unconditional over all clouds. Event and cue have to cross the debris of the cloud: that is part of the test.
Predictions: R1 formed share 1-6 % at n=6, larger at n=8. R2 of the formed ones less than half work (debris carriers reflect values). R3 REL and L4: 0 formed. R4 the vacuum (inactive control) reads the same for both events. R5 a prebuilt SWAP body works with certainty.
Damage test (prebuilt body): every single-cell change of one slice within the body span +-4 sites; then 6 carriers R1; classes: "still SWAP" / "other rest body" / "lost".
 Prediction R6: at least half of the changes destroy it; no true repair (a defect cannot vanish without leaving debris).
Noise test (prebuilt): a one-sided stream from the left, each slot filled independently with density rho, random value 1/3; survival to 40 slots. Prediction R7: death by neighbouring carriers, rate about c*rho^2 per slot.
