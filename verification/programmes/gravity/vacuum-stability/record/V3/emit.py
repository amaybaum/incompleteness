import sys
from dev import *
def emit(D,mots,H=34):
    N=2*H+1;s2=1 if (D//2)%2 else -1
    a,b=state(D,s2,mots,H,N); A,B=cells(a,H),cells(b,H)
    return '\n'.join('%d %d %d %d %d'%(*c,A.get(c,0),B.get(c,0)) for c in sorted(set(A)|set(B)))+'\n'
if __name__=='__main__':
    D=int(sys.argv[1]); print(emit(D,[(MOT,int(x)) for x in sys.argv[2:]]),end='')
