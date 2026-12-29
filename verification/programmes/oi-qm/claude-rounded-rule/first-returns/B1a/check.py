import numpy as np,subprocess,os
def st(a,o,q,rule):
    n=[np.roll(a,s,ax) for ax in range(3) for s in (1,-1)]
    if rule==0: return ((sum(n)+1)//3-o)%q
    return 2*a-o+sum((x-a+1)//3 for x in n)
for q,rule,L in ((32,0,8),(10000,0,8),(4096,1,8),(64,0,20)):
    e=dict(os.environ,DUMP0='d0',DUMP='d1');r=subprocess.run(['./b1v',str(rule),str(q)]+[str(L)]*3+['2','1','3','5','1'],env=e,capture_output=True,text=True).stdout
    T=int(r.split('T=')[-1]);d=np.fromfile('d0',np.uint16).astype(int).reshape(2,L,L,L);a,o=d[0],d[1]
    for _ in range(T): a,o=st(a,o,q,rule),a
    f=np.fromfile('d1',np.uint16).astype(int).reshape(2,L,L,L)
    print(q,rule,L,T,'same as numpy:',(f[0]==a).all() and (f[1]==o).all(),'exact' in r)
for B,L in ((4,16),(16,16),(16,32),(64,32)):
    ph=(0.6180339887498949)%1
    r=subprocess.run(['./b1v','0','10000']+[str(L)]*3+[str(B),'0','1','200','0'],env=dict(os.environ,PH=str(ph)),capture_output=True,text=True).stdout
    c=subprocess.run(['./cold',str(L),str(B),'200','1'],capture_output=True,text=True).stdout
    print(B,L,'3D',r.split('N= ')[1].split()[0],'planar',c.split('geo=')[1].split()[0])
