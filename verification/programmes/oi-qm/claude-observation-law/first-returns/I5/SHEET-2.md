# SHEET-2 (I5) - predictions before t2.py, t3.py
Remarks on t1: 'off' and 'relay' controls turned out to be the same law (static bit never changes); counted as ONE control.
t2 = P6..P9 of SHEET-1.
t3:
Q1 Second-order, centre-free, nearest-neighbour law x' = F(sum of nbrs as integer 0..2d) - before (mod 2), F(0)=0, d=2: 16 laws.
   Proved beforehand: F(1)=1 => every nonzero finite pattern expands at speed 1 in all 4 axis directions eventually (no durable compact object);
   F(1)=0 => nothing ever leaves the bounding box. Predict: 8 laws in each class, 0 exceptions over all 255 nonzero (before,now) pairs on a 2x2 box
   and 4095 on 2x3. Linear (parity) law is only one of the 8 radiating laws: linearity does NOT carry this no-go.
Q2 Smallest escape: alphabet 4, x' = sum g(nbrs) - before mod 4, g(0,1,2,3)=(0,1,0,3) [released: (0,1,2,3)]. Predict: isolated 2 is durable
   (period 2) in d=1,2,3; a 1 radiates; a d=1 pulse hitting a 2 changes something after it has left (response depends on record). Released q=4: 2 radiates.
   Unknown: whether the 2 survives the pulse (50/50). Report whatever is found.
Q3 q=3,d=1, all symmetric F(a,b), F(0,0)=0 (243 laws): is there a law with a radiating value and a pattern (width<=3 both slices) that stays within 8 cells for
   200 steps by exact recurrence? Guess: some.
Q4 Integer linear law lambda+1/lambda = S(z), S integer symmetric Laurent polynomial, d=2, exponents in {-1,0,1}^2: real stable (|S|<=2 on the torus) only for
   S in {0,+-1,+-2, +-(z^b+z^-b)}: 5 + 2*4 = 13 laws. Hence no isotropic wave cone. By Parseval sum of squares <=4. 
Control: d=1 released wave S=z+1/z must be found; released d=2 rule must be rejected.
