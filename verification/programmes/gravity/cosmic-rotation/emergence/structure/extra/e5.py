from fit import *
w0=np.arccos((np.cos(2*np.pi/32)+2)/3)
def show(tag,d):
    print(tag,' '.join('%d:%.2f+-%.2f(%.2f)'%(r[0],r[2],r[3],r[1]) for r in d[[0,2,4,6,8,10,12,14]]),'bg rms %.2f->%.2f changed %.2f d2 %.2f'%(d[0,7],d[-1,7],d[-1,5],d[-1,6]),flush=True)
for eps in(1,.3,.1,.03): show('flat eps=%g'%eps,run((32,)*3,0,'flat',0,eps,(1,0,0),56,1,'d',4,60))
for p in(.01,.03,.05,.07,.1,.2,.4): show('bern p=%g eps=.1'%p,run((32,)*3,0,'bern',p,.1,(1,0,0),56,1,'d',4,200))
show('uniform law q=8',run((32,)*3,8,'uni',0,1,(1,0,0),56,1,'d',4,100))
d=run((32,)*3,8,'uni',0,1,(1,0,0),10,1,'d',1,100);print('uniform q=8 by tick',d[:,2].round(3))
d=run((32,)*3,16,'uni',0,1,(1,0,0),10,1,'d',1,100);print('uniform q=16 by tick',d[:,2].round(3), 'raw',d[:,4].round(3))
