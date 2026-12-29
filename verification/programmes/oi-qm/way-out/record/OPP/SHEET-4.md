# card 4 sheet, before nis2.py: Nisan store, m=8 (GF(256)), k=3, b=1, sampled keys.
Q1 clock wraps after T=2^k m ticks: 1 held bit predicts tick T+1 in all keys. Q2 clock steps back by one at a known tick: 1 held bit predicts the repeated digit in all keys; control without fault: 1/2.
Q3 one key bit flips in a_1 in the middle: largest pair bias across the flip stays at noise level (GUESS, weak).
