# SHEET 5: two independent halves; other speeds and directions
Found while reading the M2 numbers: the rule splits space-time into two halves, x+y+z+t even and odd, that never act on each other (S uses the other colour one tick earlier, x(t-1) the same colour two ticks earlier). So SHEET 4's passes inside the box (exactly 54 of 108) are changes in the other half: they are no test. The E0~42-48 movers are two movers on top of each other.
Changes: (1) SAT search on one half only (complete: every mover is a sum of one-half movers with (T,d) or (2T,2d)); needs T+dx+dy+dz even. (2) M2 test counted again for changes in the mover's own half only (hit2: n = 250 per mover).
Range: T=3..11, d axis, (1,1,0), (1,1,1), (2,0,0), (3,0,0); boxes 3^3 to 6^3; M 2 to 4; q=5 with c=0 and c=1. Then M2 for every new mover.
Control: 3x3x3 T=5 one-half enumeration must give exactly the four single movers of SHEET 4 (E0 about 20-26) up to the number of halves: nothing else.
Prediction: own-half M2 pass rate about 20 %, none >= 90 %. Speeds other than 1/5 exist (1/7?), none faster than 1/3.
Note: first b6 run void: control (3x3x3 must contain the single movers) failed; demand clause looked at the dead half. Fixed (demand read at t+1), rerun.
Note: sym 3 (fourfold) excludes the known movers: they are only mirror symmetric (y and z), not under swap y<->z. Search with sym 2 now (b8).
