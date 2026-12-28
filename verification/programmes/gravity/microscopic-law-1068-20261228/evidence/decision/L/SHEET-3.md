Question: does Lean accept Theorem A of S2 (two extended detectors) with constant 7 instead of 6, in TwoObservers.lean?
Method: lean compile, at most 40 s each. New proof of S2's steps 3 and 4 (replaces them, so K2's repair of step 4 isn't needed here):
with one axis of the plane as time, take the slab of source-free layers between the two squares. Newton strip: the solution G lies in a
strip of slope s = m2/m1 (step 2 of S2). Take a non-zero place x0 of G in the two middle layers with the largest value of a coordinate D.
Then G is non-zero at x0 + k(±u + e_D) for k up to 3W. For s >= 1/2 take D = a THIRD axis: the path keeps its place on the second axis
and leaves the strip. For s < 1/2 take D = the second axis: the path has slope ±1 and leaves the strip. So G vanishes on the two middle
layers and splits. Any abelian group as coefficients.
Prediction: accepted after repair of details. Success: no error, no sorry, axioms only propext, Classical.choice, Quot.sound.
Stop: a statement turns out false, or 110 further seconds used.
