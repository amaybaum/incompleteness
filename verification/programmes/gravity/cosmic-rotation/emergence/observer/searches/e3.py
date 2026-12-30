import pickle,collections
res={}
for L in range(1,9):
    for (w,lag),d in pickle.load(open(f'vscan{L}.pkl','rb')).items():
        if d is None or d=='edge': continue
        ps,cl=d
        if len(ps)!=1 or not cl: 
            if len(ps)==1: print('vacuum out',w,lag,ps)
            continue
        lo,hi=min(cl),max(cl)
        s=tuple(cl.get(i,0) for i in range(lo,hi+1))
        res[(w,lag)]=(ps[0][0],ps[0][1]-lag,ps[0][2],s,lo)
pickle.dump(res,open('auto.pkl','wb'))
print(len(res))
# clusters transmitting both classes
two=[w for (w,l) in res if l==0 and res[(w,0)][0]=='R' and (w,2) in res and res[(w,2)][0]=='R']
print('transmit both',len(two))
for w in sorted(two,key=len)[:40]: print(w,res[(w,0)],res[(w,2)])
# shape-changing
print('reflect both with a change')
n=0
for (w,l),r in sorted(res.items(),key=lambda x:len(x[0][0])):
    if l==0 and (w,2) in res and (r[3]!=w or res[(w,2)][3]!=w) and r[0]=='L' and res[(w,2)][0]=='L':
        print(w,r,res[(w,2)]);n+=1
        if n>40:break
