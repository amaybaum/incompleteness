# bound check: last tick with a one in |z|<=N, over all starts with half-width L
import itertools
for L in (1,2,3,4):
  for N in (0,L,2*L):
    best=-1;T=3*(L+N)+12;R=L+T+3;M=2*R+1;mask=(1<<M)-1
    win=sum(1<<(R+z) for z in range(-N,N+1))
    for b in range(1<<(4*L+2)):
        a=(b&((1<<(2*L+1))-1))<<(R-L); c=(b>>(2*L+1))<<(R-L)
        if a&win: best=max(best,0)
        for t in range(1,T+2):
            if c&win: best=max(best,t)
            a,c=c,a^((c<<1)|(c>>1))
    print(L,N,'last',best,'theorem: clear from',T)
