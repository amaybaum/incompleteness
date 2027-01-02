from fit import *; import time
for L,m in(((64,)*3,(1,0,0)),((96,)*3,(1,1,0)),((112,)*3,(1,1,1))):
    lam=L[0]/np.sqrt(sum(m)); w0=np.arccos(sum(np.cos(2*np.pi*x/L[0]) for x in m)/3)
    for q in(16,24,32):
        t0=time.time();d=run(L,q,'file',0,1,m,120,1,'d',3,{64:40,96:12,112:8}[L[0]],'bg4_16m1.txt')
        b=fit(d,w0,{16:50,24:100,32:120}[q])
        print(m,'lambda %.1f q=%d'%(lam,q),'w/w0=%.3f damp=%.4f A=%.3f B=%.3f chi2=%.1f/%d'%(b[1:5]+(b[0],b[5])),'secs %.0f'%(time.time()-t0),flush=True)
        print('   ',' '.join('%d:%.2f(%.2f)'%(r[0],r[2],r[1]) for r in d[::5]))
