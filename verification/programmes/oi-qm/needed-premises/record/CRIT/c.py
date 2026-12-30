# explicit start that gives the four quantum fits although neither product is known better than quantum B finds it. Exact enumeration.
import itertools as I
r=8**-.5; types={'knows a1a3 only':.5,'knows a1a2a3 only':r,'knows nothing':.5-r}
f=[0]*4; MM=NN=mx=0; pm=(1,-1)
for T,w in types.items():
    M,N=(T=='knows a1a3 only'),(T=='knows a1a2a3 only'); MM+=w*M; NN+=w*N; mx+=w*max(M,N)
    for a in I.product(pm,repeat=3):
        for n1,n2,n3,n4,c in I.product(pm,repeat=5):
            q,s=a[0]*a[2],a[0]*a[1]*a[2]
            u,v=(n3*n4*q,n1*q) if M else (n2*s,-n1*n2*n3*n4*s) if N else (c,c)
            for i,z in enumerate((n3*n4*u*q,n2*u*s,n1*v*q,n1*n2*n3*n4*v*s)): f[i]+=w/8/32*z
print('fits',[round(x,6) for x in f],'| start on a1a3:',MM,'on a1a2a3:',round(NN,6),'| mean of the larger',round(mx,6))
