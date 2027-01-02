# SHEET 11: census without solver (the first exhaustive |u|<=2 run was cut by the time limit and gave nothing)
What: all 5^8 = 390625 one-colour starts of a 2x2x2 block (4 cells in each slice), |u|<=2; run in the empty lattice until more than 60 non-zero cells (class "hot") or 50 ticks (class "cold"). Cold ones: width <= 4 = standing; wider = something travelled; largest displacement.
Control: diag must come out as cold and travelling (it fits in the block); the |u|<=1 subset must give 951 standing (small.c).
Prediction: standing about 2-3 thousand, travelling a few hundred, all with the speed of diag (1/5 per axis).
