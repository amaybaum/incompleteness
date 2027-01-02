# K3 sheet 1: finite gas, d=2 (own program kg.c), written before running
Question: is E4 one-to-one, axis-symmetric, which linear quantities are conserved, how fast do waves fade by direction, wavelength, capacity?
Method: own code. (a) exhaustive on a 10-state channel alphabet (s=1, K=4): distinct outputs, conservation, commutation with the 8 symmetries with and without a frozen register; rank of all one-channel collision invariants (labels included). (b) box rank of n(t+L)-n(t) over random states. (c) decay of standing waves.
Paper predictions:
 P1 without register the law does NOT commute with axis exchange (labels combined in a fixed order); with register it does.
 P2 one-channel collision invariants: 7 trivial + 3 (E,Px,Py)=10.
 P3 conserved linear quantities over L ticks in an LxL box (L even): 8L-6 (L=4: 26, L=6: 42), not 3: row momenta and sliding diagonal sums.
 P4 loss strength nu(theta)=nu_axis*cos^2(2 theta): direction (2,1) 0.36 of the axis value; exactly 0 on the diagonal (omega = kx exactly).
 P5 nu_axis = eta/(4(2-eta)), eta=1/(4s^2): 0.0357, 0.0079, 0.00196, 0.00049 for s=1,2,4,8; expect 0 to 50 % above it (S3).
 P6 exponent 2 in wavelength at two box sizes; speed within 0.5 % of cos w=(cos kx+cos ky)/2.
Controls that must fail: random re-draw of Q (mode 1) must fade >= 5 times faster at s=2; no collision (mode 2) must not follow the frequency.
Success: P1-P4, P6 within 25 %. Stop: 60 s total.
