# RANGE SHEET (I1) - directed work (ideas from the coordinator), hashed before any run
## A. Law X2 (pair exchange), any d
State: a cell holds a set of carriers, at most one per direction +-e_i, energy 1 each. A tick: (1) EXCHANGE: if two neighbouring cells are both occupied and neither has another
 occupied neighbour cell, they swap their whole contents; (1') wider version: every connected group of at most K occupied cells swaps contents by point reflection x -> 2c-x if its shape is
 symmetric under it; (2) all carriers move one cell. Who swaps with whom depends only on which cells are occupied; the swap does not change that. So (1) is its own inverse; energy, number
 and momentum are exact.
A1 search: line of width <=6 (d=1 inside d=2), then 3x3 with <=5 carriers; exact recurrence with a shift slower than 1, 60 ticks. PREDICTION: pair stands; a body with E=3, P=1, speed 1/3 exists in (1'), K=3.
 "Bound": removing any one carrier leaves no slow body of the same kind; each carrier alone runs away. Control: exchange off -> no slow body. Reverse run restores the start.
## B. Law DG (drop + gas), d=2
Matter bits n(x) with bond energy -2 per occupied neighbour pair; gas = node rule (four whole numbers per cell, energy sum a^2, mass S, momentum p). A gate swaps n between two neighbour cells; bond
 cost D is paid by the gas number q=(a1+a2)-(a3+a4) of the first cell at fixed S and p: q -> q' = q mod 4, (q'^2-q^2)/4 = -D, same sign if q even, q=0 pays nothing and takes nothing. If not possible: no swap.
 Gates run on 16 sub-lattices in a fixed order. Then node collision and motion. Total energy, matter number, S and p are exact; every gate is its own inverse. By hand: bonds, matter bits, order of gates.
 Matter carries no momentum itself. (This is a weakness, stated in advance.)
B1 drops of radius 5, 8, 12 in gas of temperature 0.8-0.9 (critical 1.135 from Onsager), (i) without vapour, (ii) with vapour of coexistence density. Life = ticks until the largest cluster is below half.
 Controls: bonds 0; exact E, N, S, p; reverse run. PREDICTION: bonds on: life grows at least like R^2 and is much longer than bonds 0; with vapour drops of R>=8 outlive the run.
B2 sound in the same state with drop: speed 0.707 within 5 % on axis and diagonal, damping*period <1.5.
B3 does the drop move? mean square displacement; PREDICTION: diffusion only, slower for larger drops; no push by sound.
FAILURE: any conserved sum off by one; B1 life not increasing with R; no sound in the drop state. If the drop cannot carry momentum, the question "slow INERTIAL body in a medium" stays open and I say so.
