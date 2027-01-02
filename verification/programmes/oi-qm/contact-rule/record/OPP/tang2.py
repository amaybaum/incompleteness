from tang import *
import time
f=[(v[0],v[2:]) for v in load("found3.txt")]
want={"quantum Z1":lambda o,v:o and v[0] and v[4],"quantum other":lambda o,v:o and v[0] and not v[4],"ordinary Z1":lambda o,v:o and not v[0] and v[4],"third turn- Z1":lambda o,v:not o and v[0] and v[4],"third turn+ Z1":lambda o,v:not o and not v[0] and v[4]}
for n in sys.argv[2:]:
    v=[v for o,v in f if want[n](o,v)][0]; t=time.process_time()
    A=cons(mat(v),-1 if v[0] else 1,int(sys.argv[1]),30); t1=time.process_time(); r=dim(A,5,250)
    N=r[3]; print(n,"ineqs",r[0],"after equalities",r[1],"cone span",r[2],"cpu",round(t1-t,1),round(time.process_time()-t1,1),flush=True)
    # unknowns of Z1: rows 2(1p),8(p1),10(pp) unchanged as well
    if N.shape[1]:
        idx=[rows.index(q)*16+c for q in(2,8,10) for c in range(16)]
        w=np.linalg.svd(N[idx],compute_uv=False); print("   left when Z1 is kept:",N.shape[1]-int((w>1e-7).sum()),"(before inequalities)")
