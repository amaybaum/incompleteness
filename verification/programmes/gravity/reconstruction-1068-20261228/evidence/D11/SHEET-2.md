# Sheet 2: residue carried along
- Cell: whole numbers x (now), y (before), residue r in {0,1,2}. x' = floor((S+r)/3) - y, r' = (S+r) mod 3, y' = x; S = 6 neighbours. d=3, 48^3, wrap of the net only. One-to-one.
- Energy tested: E = sum x^2+y^2 - x S(y)/3 of the rounded rule. Start: wave A = 60, wavelength 48, axis, r random.
- Prediction (independent residues): total heating 2*(2/27) = 0.148 per cell and tick (twice OI's rule 0.0741); but heat put into a wave of angle w per tick smaller by 2-2cos w. So energy is NOT kept. Control: rule without carry, 0.0741; long waves (|m|<=2, start wave excluded) gain much less with carry.
- Fails if total rate is outside 10%, or long waves don't gain less.
