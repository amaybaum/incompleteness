# SHEET 2 (S1), written before the run
A. Sliding start plus rare independent noise. d=2, q=3, start h(n1-t)c(n2), c=(1,0,-1,0) repeated, h random in Z/3 per n1. Noise: each of the two values of each cell is, with probability rho=0.003, replaced by value + uniform on Z/3 (so |mean of a non-trivial character| = 1-rho per value).
 Prediction (theorem A, corollary on noise): mean over cells of omega^(x_T - pattern_T) = (1-rho)^M(T), M(T) = number of non-zero coefficients of x_T(0) in terms of the two starting slices. Deviation <= 5 standard errors (5/L) at T=5,10,20,27,40,60.
 Boxes L=128 and 256 (T<L/2 so no wrap for the front). Control 1: rho=0 must stay exactly 1. Control 2 (must fail): prediction with M(T) replaced by 1.
B. Exact families of bounded whole-number solutions of x'=Sx-x_before over Z: (1) h(n1-t)c(n2), c(n+1)=-c(n-1); (2) h(n1+n2-t)a(n1-n2), a(m+1)+a(m-1)=a(m); (3) d=3, (-1)^n3 g(n1-t,n2+n3). Prediction: zero defect. Control: h(n1-t) alone must have a defect. Also dilation relation for (2) at r=5,7: zero defect; at r=2 a defect is allowed.
C. Repeatability of the exceptional times: start with x_(-1)=0 (q=3,d=2), number of cells in tau^T+tau^-T for T<=242; prediction: <=4*? only at T=3^m*t with t small; list all T with at most 12 cells. Prediction: T = 3^m and 2*3^m-type times only (T=3^m t, t<=2).
Success: all three. Stop 30 s.
