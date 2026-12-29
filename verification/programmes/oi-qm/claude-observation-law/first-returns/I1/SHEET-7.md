# SHEET 7 (I1) - law W: d=3 gliders; collisions in d=2
## 7a: d=3, 2x2x2 one class A=3 exhaustive (7^8). PREDICTION: none.
## 7b: d=2 collisions of the smallest glider (E=8, period 8 / 4 with sign flip, shift (1,1) per 4 ticks) with standing targets, all in vacuum 0:
 T1 single +1 (E=2); T2 "bar" +1,+1 on neighbours in the two time layers (E=3); T3 filled 2x2 of +1 (class droplet, E=4);
 T4 filled 3x3 of +1 (E=6), T5 filled 4x4 (E=8). All glider signs (+,-), all relative placements: glider start cell (-8-j, -8-k)... exactly:
 start (sx,sy) with sx+sy = -14 or -15, sx-sy from -9..9 matching parity class, 8 phases covered by time shift = start offset (both parities).
 160+ ticks, then decomposition in components (cells closer than 3 in max-norm belong together).
 Record: number of gliders leaving (component in the exact glider orbit), is the target identical (up to own cycle) at same place / shifted / changed;
 energy per component adds to total (control); untouched cases (passed without contact) are separated from contacts: contact = final differs from
 the superposition of free evolutions.
 PREDICTIONS: glider survives contact in 20-60%; target restored exactly in 10-40% of contacts, moved in some.
 DECISION: "carrier + collision + recovery on one background" is claimed iff at least one contact ends with a glider leaving AND the target in its
 original cycle (same shape, possibly shifted), verified by the independent dictionary program with exact integers and by time reversal.
