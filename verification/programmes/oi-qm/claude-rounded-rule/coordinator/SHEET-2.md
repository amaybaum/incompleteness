# Repeat of SHEET-1 after a failed control
First run VOID: the control (linear rule plus independent noise) gave D = 0.0041 +- 0.0005 and 0.31 +- 0.04, which must be 0. The error formula treated cells as independent; the noise has a few strong modes (uniform and checkerboard) shared by all cells.
Change: D from pairs of different seeds only, (|sum d|^2 - sum |d|^2)/(n(n-1)), without the uniform and checkerboard modes; error by jackknife over 12 groups of seeds. More seeds (A=30: 96; A=3: 288). New seeds. Same prediction and reading. Control must be 0 within 2.5 errors, otherwise void again.
Second number: projection of the mean field on the linear one, prediction 1 within errors, warm and control; the cold value is given for comparison.
