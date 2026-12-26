# Option B • Binary channel used as a prior result

Excerpt from the accepted physical report, section 3. Here f is the rounded N1 neighbour function and the timing is relative to the source, with independent uniform inputs. The present report uses the same statement after shifting the time origin. This inherited count was not rerun.

Put O=(0,0,0), I=(1,0,0), J=(0,1,0), R=I+J. Seek the joint law of A=x_O(0) and B=x_R(4) with independent uniform starts. At the intermediate pair X=x(1), Y=x(2) all entries are independent uniform, **before** conditioning on A. The common neighbours of O,R are exactly I,J. The common neighbours of I,J are exactly O,R.

Let S_O be the sum of the four private X neighbours of O. Let S_I,S_J be the sums of the four private Y neighbours of I and J respectively. Let S_R be the sum of the four private neighbours of R on slice 3. Then, with each derived symbol reduced modulo q,

    A   = f(S_O + X_I + X_J) − Y_O
    Z_I = f(S_I + Y_O + Y_R) − X_I
    Z_J = f(S_J + Y_O + Y_R) − X_J
    B   = f(S_R + Z_I + Z_J) − Y_R.

These formulae give an exact count with only 20 independent symbols. The four named X,Y entries and the three first groups of four private values are disjoint. For each of the remaining four sites v at R, x_v(3) is a shift of −X_v conditional on all Y. Those X_v are independent of everything already used. The four shifted symbols are therefore jointly uniform and independent of the first 16, although the shifts themselves may overlap. This is why one may sum over four private groups. Enclosing the local region or keeping a one-sided observation point leaves this calculation unchanged when there are no additional actions or conditions.

### Binary proof

Write h(b)=(−1)^b and g(w)=h(f(sum w)) on six independent bits. Write c0 for its mean and c2 for the average of g(w)h(w_1)h(w_2). Complement symmetry g(1−w)=g(w) kills the single-bit terms. The conditional mean of g with two bits b,d fixed is therefore c0+c2 h(b)h(d). In N1, 14 of 64 words have g=+1, those of weights 0,1,5,6. Their pair signs sum to 2(1+4−2)=6. Hence c0=−9/16 and c2=3/16. For L both are zero.

Let P=h(X_I)h(X_J), Q=h(Y_O)h(Y_R). Let G_I and G_J denote the signs of the neighbour functions on Y at I,J. After averaging the O,R private groups the desired expectation is

    E[ Q (c0+c2 P) (c0+c2 P G_I G_J) ].

P is independent and fair on ±1. Q is fair too. This leaves c2² E[Q G_I G_J]. Conditional on Y_O,Y_R the two remaining private groups are independent, each giving mean c0+c2 Q. The result is

    d = E[h(A)h(B)] = 2 c0 c2³ = −243/32768 in N1, zero in L.

Both A and B are fair. Consequently B agrees with A with probability (1+d)/2 given either A. A single external bit inversion predicts A with probability 33011/65536 in N1. Neither the prediction nor its evaluation is presumed available to a cell. There must be some fixed surroundings in which varying just the initial A changes B. Otherwise this product source would give zero correlation. It is not evidence for an ability to impose the variation.
