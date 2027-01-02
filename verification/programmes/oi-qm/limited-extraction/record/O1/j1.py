import numpy as np
def site(s):   # s: dict of 0/1 arrays. ONE rule, same at every place and step
    e=s['G']&s['T']; m=e&s['M']
    def turn(): s['x'],s['p']=np.where(m,s['p'],s['x']),np.where(m,s['x'],s['p'])
    turn(); s['B1']=s['B1']^(e&s['x']); s['p'],s['h']=np.where(e,s['h'],s['p']),np.where(e,s['p'],s['h']); turn()
    s['B2']=s['B2']^(e&s['B1']); s['A']=s['A']^(e&s['M']&s['B1']); s['M'],s['B1']=np.where(e,s['B1'],s['M']),np.where(e,s['M'],s['B1'])
N=['G','M','T','x','p','B1','B2','A','h']; i=np.arange(512); S={k:(i>>j)&1 for j,k in enumerate(N)}; O={k:v.copy() for k,v in S.items()}
site(S); c=sum(S[k]<<j for j,k in enumerate(N)); print('site rule one-to-one on 512 states:',len(set(c))==512)
ok=(O['B1']==0)&(O['B2']==0)&(O['G']==1)&(O['T']==1); y=np.where(O['M'],O['p'],O['x']); z=np.where(O['M'],O['x'],O['p'])
print('active cases',ok.sum(),'errors: new question=answer',(S['M']!=y)[ok].sum(),'second copy',(S['B2']!=y)[ok].sum(),'door',(S['A']!=(O['A']^(O['M']&y)))[ok].sum(),
 'other digit left with the wind',(S['h']!=z)[ok].sum(),'read digit still on carrier',(np.where(O['M'],S['p'],S['x'])!=y)[ok].sum(),'its partner now = wind',(np.where(O['M'],S['x'],S['p'])!=O['h'])[ok].sum())
idle=(O['G']&O['T'])==0; print('idle cases unchanged:',all((S[k]==O[k])[idle].all() for k in N))
# lattice row 0, line longer than the run; wind column of every place is a fresh array each step, what leaves is never used again
def run(L,steps,seed,tie=False):
    r=np.random.default_rng(seed); z=lambda:np.zeros(L,int); s={k:z() for k in N}; s['G'][0]=1
    for k in('x','p'): s[k]=r.integers(0,2,L)
    s['T']=(r.random(L)<.3).astype(int); s['A']=z(); q=0; err=0; runs=0; both=[0,0]; hold=0; mh=0
    for t in range(steps):
        s['h']=r.integers(0,2,L); act=s['T'][0]; tr=(int(s['x'][0]),int(s['p'][0])); mb=int(s['M'][0]); err+=mb!=q
        site(s)
        if act: runs+=1; q=tr[q]; both[mb]+=1; err+=int(s['B2'][0])!=q; mh=max(mh,hold); hold=0
        else: hold+=1
        for k,d in(('T',1),('x',1),('p',1),('B2',1),('A',1),('B1',-1)): s[k]=np.roll(s[k],d)
    return dict(steps=steps,runs=runs,errors=err,asked_x=both[0],asked_p=both[1],longest_hold=mh)
print('fresh supply:',run(6001,6000,1)); print('CONTROL short ring, used facts come back as supply:',run(60,6000,1))
bad=0
for x in(0,1):
  for p in(0,1):
    for h in(0,1):
      X,P=x,p; f1=X; P,w=h,P; g=X; P,w=w,P          # contact, the same token comes back at the next contact
      f2=P                                              # turn and read
      bad+=(f1,f2)!=(x,p)
print('CONTROL returned token: both digits read in all 8 cases:',bad==0)
