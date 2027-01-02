from sim import *
def late(off,T=130):
    """unknown cell (4,4,0): lanes = contents (4) x fault time slice t0 in 2..9 ; fault: cell off+(h) flipped once at slice t0. returns {h: stuck lanes of 32}, and total wrong cells at two times for stuck ones"""
    res={};sh=(10,10,2*T+40);Z0=sh[2]//2;B=[bg(sh,t) for t in range(4)]
    for h in range(0,9):
        S=[np.zeros(sh,U),np.zeros(sh,U)]
        for s in(0,1): S[s][4,4,Z0]=U(sum(((j>>s)&1)<<j for j in range(32)))
        P,C=S[0]^B[0],S[1]^B[1]; near=np.zeros(64,bool); n=[]
        for t in range(2,T+2):
            P,C=step(P,C)
            f=sum(1<<j for j in range(32) if 2+(j>>2)==t)
            if f: C=C.copy(); C[4+off[0],4+off[1],Z0+h]^=U(f)
            e=C^B[t%4]
            if t>T-10: near|=pop(e[:,:,Z0-14:Z0+15]).any((0,1,2))
            if t in(70,130): n.append(pop(e).sum((0,1,2)))
        res[h]=(int(near.sum()),[int(v[near].max()) if near.any() else 0 for v in n])
    return res
if __name__=='__main__':
  print('T5 one unknown cell in a quarter column + ONE later fault beside it: height h: (cases of 32 with something wrong near for good, most wrong cells at slices 70, 130)')
  for off in((1,0),(1,1),(2,0)): print('  fault column',off,late(off),flush=True)
  print('T6 adjacent columns, 2 cells each, wholly unknown: stuck contents of 256:',stuck([(0,0,0),(0,0,1),(1,0,0),(1,0,1)]),' heights 0,2:',stuck([(0,0,0),(0,0,2),(1,0,0),(1,0,2)]))
