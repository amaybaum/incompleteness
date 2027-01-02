import sys; sys.argv=['x','none']
src=open('t34.py').read().split("which=sys.argv")[0]; exec(src)
G=np.array([0,1])
c1=[(0,0),(1,0),(0,1),(2,0),(1,1)]; c2=[(0,0),(1,0),(2,0),(3,0),(0,1)]; c3=[(0,1),(1,0),(1,1),(1,2),(2,1)]
for a,b in((c1,c1),(c2,c2),(c3,c3),(c1,c3)):
    t=time.process_time(); print("mod 2, d=2, extra",test(G,[('p',s) for s in a]+[('y',s) for s in b],2,(6,6),True),"%.1fs"%(time.process_time()-t),flush=True)
w=[(i,) for i in range(5)]; print("mod 2, d=1 control, extra",test(G,[('p',s) for s in w]+[('y',s) for s in w],2,(14,),True))
