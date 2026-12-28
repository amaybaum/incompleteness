# SHEET-2 (S2)
2a. Question: is the last offset with dependent full records exactly 2W-2 (seen for W=2,3,4)? Prediction: yes for W=5 (8) and W=6 (10), q=2, d=2; far below the proved bound 6W. Method c1.py. Stop 30 s.
2b. Question: are there relations between THREE boxes (2x2 cells, both slices, d=2, q=2) with all three far from each other? Search box |t|,|n_i| <= X, X=4 and 6, every triple containing the box at the origin.
Prediction (conjecture, not proved): relations exist only if two of the boxes are close; largest minimal pair separation <= 3 (separation = max of |dt|,|dn|_inf), the same for X=4 and 6.
Method: every character of every box as a 64-bit random linear hash of its form in the initial data; look for a1+v2=v3. Control that must be found: relation of the rule itself, spread over boxes. Control that must fail: with the update replaced by independent random forms nothing may be found.
Failure: a triple with minimal separation growing with X. Stop: 45 s.
