# BFS (A) - candidate / cheapest test / verdict
1. "One step unlocks at most log(size)": double counting of local descents. -> true only if a descent by a bounded number of cells exists for most states.
2. Independent cells, levels 0..m: descent = lower one cell. -> log near the ground, constant at positive density.
3. Chains A/B (A one state, B g states, energy only at A|B walls): two walls unlock a whole line. -> slope = L ln g / 2J. REFUTES the claim, all states allowed.
4. Droplet of B in A, plane: energy = rim, entropy = area. -> s = E^2 ln g/16, slope grows, convex. REFUTES.
5. Hard rule A/B not adjacent, one marked cell pays 1 for B: one step unlocks V ln g. REFUTES (volume).
6. Group-valued flux with loops (volume of zero-energy states): cosets of equal size -> slope of contents only: log. Loops are harmless.
7. Directed flux lines (no loops possible): line per unit -> slope L ln 2.
8. Entropy AND energy on the same surface, fixed cost per cell -> constant slope.
9. Fixed step dropped: unit eps0/R per boundary cell (red shift) -> slope ~ R, concave; energy unit put in by hand.
10. Shape: cut and paste of two states -> convex stretch at most const*L^(d-1) wide in energy.
11. One system vs family: concave => shell slope <= half of family slope.
