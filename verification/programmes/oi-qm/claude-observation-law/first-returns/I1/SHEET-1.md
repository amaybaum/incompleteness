# SHEET 1 (I1) - families, chosen by physical criteria before testing
Criteria: what stops constituents separating? (0) nothing, superposition only; (1) threshold/dead band;
(2) exactly conserved interface energy; (3) pair force with inertia; (4) conserved number + bond energy + quanta.
(a) released rule mod q; (b1) rounded rule floor((S+1)/3)-before on constant vacuum c in the middle of the alphabet
(exact shift: u=x-c obeys the same rule on integers); (b2) binary balance rule x' = [S=d] - before mod 2;
(c1) kick-drift particle law; (c2) number + bond + quanta law.

## Run 1: rounded rule, d=3, integers u around the mid-alphabet vacuum
Seeds: both time layers random in a 2x2x2 block, values -A..A, A=1,2,3,6; 40 seeds each (fixed generator), box 80^3, 36 steps
(no boundary contact possible: 1 site/step from the centre).
Record per seed: box width at t=18 and t=36, whether the last 8 steps obey u(t+4)=u(t) (frozen), sum of |u|, farthest site.
Also: single +1 breather hit by a packet (single site value 20 at distance 8, and at distance 5): is the breather site in the same period-4
cycle in the same phase after the packet passed (t=36)?
PREDICTIONS: A=1: mostly frozen in or near the block. A=2,3: short spreading, then frozen litter in most cases.
A=6: still spreading at t=36 or bigger litter. No mobile compact object found. Breather: destroyed or changed by the packet in most cases.
Mobile candidate rule: width at t=36 <= width at t=18, not frozen, and centre displaced by >=2.
CONTROLS: reversing time from (t=35,36) returns the seed exactly; single +1 has period 4; same code with linear rule (S-before)
mod 3 obeys x(t+9)+x(t-9)=sum of six translates by 9 (exact).
