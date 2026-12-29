# Fourth part: statements to attack before opening returns4/
Two-dimensional square lattice, whole numbers, everything reversible.
**Law M'(r,K).** 4 bits per cell, one carrier per direction, energy 1 each, momentum = direction. Occupied cells joined by axis steps of length <= r form a group. A group of 2..K cells whose carrier NUMBERS are symmetric under point reflection of the group swaps the contents of mirror cells (directions stay). Other groups of 2..K cells: nothing. Lone cells and larger groups: a head-on pair alone in a cell turns by 90 degrees (HPP). Then every carrier moves one cell.
- P1. Reversible; energy and momentum exact in every group; hence every body of bounded size moves at speed P/E.
- P2. r=1, K=4: the row {+ | +- | +} (three cells) moves one cell every 2 ticks for ever. r=2, K=3: {+ . +-} moves one cell every 3 ticks for ever.
- P3. In its own warm gas (filling 0.1) long waves run (wavelength 64 and 256) but the bodies die within a few ticks.
**Law DG.** Per cell four whole numbers (node rule: if 2 | S then a_c -> S/2 - a_{-c}, else nothing; then shift) and one matter bit. Total energy = sum a^2 - 2 * (number of occupied neighbour pairs). A gate swaps the matter of two neighbour cells; the change D of bond energy is paid by q=(a1+a2)-(a3+a4) in one cell: q'^2 = q^2 - 4 D with q' = q mod 4, keeping S and the two differences a1-a2, a3-a4; if impossible, no swap. 16 sub-lattices in turn, then node rule, then shift.
- P4. Exact: every gate is its own inverse; energy, matter number, S and J = (a1-a2, a3-a4 sums) are kept.
- P5. In ONE state (temperature .9 against Onsager's 1.135, own vapour) a drop of radius 24 survives 20000 ticks and more while sound runs at .708 at wavelengths 64 and 256.
- P6. The life of a drop in its own vapour grows with its size.
- P7. The drop carries no momentum and is not pushed by a flow of the gas.
- P8. So a slow body that both carries momentum and survives in a warm medium is still missing.
