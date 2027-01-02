from fit import *
print('# dilute response against wavelength: renormalised kick B grows with 1/w0 (code vacuum, integers, eps=.1)')
for lam,ns in((24,900),(36,400),(60,80)):
    w0=np.arccos((np.cos(2*np.pi/lam)+2)/3);d=run((lam,)*3,0,'code',0,.1,(1,0,0),int(1.8*np.pi/w0),1,'d',2,ns);b=fit(d,w0)
    print(lam,'w/w0=%.3f damp=%.4f A=%.2f B=%.2f B*w0=%.3f'%(b[1:5]+(b[4]*w0,)),flush=True)
print('# kick launch (+-1 on newer slice only), code vacuum eps=1 and .1')
for eps,ns in((1,60),(.1,400)):
    lam=36;w0=np.arccos((np.cos(2*np.pi/lam)+2)/3);d=run((lam,)*3,32,'code',0,eps,(1,0,0),100,1,'k',2,ns)
    b=fit(d,w0);print(eps,'w/w0=%.3f damp=%.4f A=%.2f B=%.2f (ideal B=%.2f)'%(b[1:5]+(1/np.tan(w0)+0*w0,)),flush=True)
print('# melting of the flat background, q=32, lambda=48 along x, box 48^3: rms displacement of the run itself, response late')
for eps in(1,.3,.1,.03,.01):
    lam=48;w0=np.arccos((np.cos(2*np.pi/lam)+2)/3);d=run((lam,)*3,32,'flat',0,eps,(1,0,0),200,1,'d',4,12)
    b=fit(d[d[:,0]>=60],w0);print(eps,'sites changed at t=20,40,60,100:',d[[5,10,15,25],5].round(2),'fit t>=60 w/w0=%.3f damp=%.4f A=%.2f B=%.2f chi2=%.0f/%d'%(b[1:5]+(b[0],b[5])),flush=True)
