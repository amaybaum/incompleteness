# SHEET-1 (S2)
Question: at which offsets m can the records of two boxes B and B+m (width W, all ticks 0..t) be dependent? Basic rule, d=2, q=2 and 3, even count.
Prediction (from the paper proof, Theorem A): no dependence for |m|_inf >= 6W, for every t. Expectation, not proved: last dependence near |m|_inf ~ W.
Method: exact linear algebra mod q. Dependent iff rank(B u D) < rank B + rank D. Offsets 0<=m2<=m1 (symmetry), m1 up to 2W+1 plus m1=6W for the smallest W. Two window lengths t per W.
Controls that must show dependence: (a) d=1 at every distance tested; (b) the five single cells 0, +-P e1, +-P e2 with P=2,4, q=2 (Frobenius). (c) The same five with P=3 must be independent for q=2, dependent for q=3.
Success: controls behave as stated, no dependence at m1>=6W. Failure: any dependence at m1>=6W refutes Theorem A.
Stop: 60 s total.
