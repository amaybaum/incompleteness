import csv,sys,itertools,random,math
D=sys.argv[1]
R=[r for r in csv.DictReader(open(D+"/graph.csv"))]
def core(E):
    adj={}
    for a,b in E: adj.setdefault(a,set()).add(b)
    n=set(x for e in E for x in e); 
    def reach(s):
        seen=set();st=[s]
        while st:
            for y in adj.get(st.pop(),()):
                if y not in seen: seen.add(y);st.append(y)
        return seen
    r={x:reach(x) for x in n}
    return sorted(x for x in n if x in r[x])
P={(r['from'],r['to']) for r in R if r['layer']=='papers'}
S={(r['from'],r['to']) for r in R if r['layer']=='one reading of a paper'}
print("papers",len(P),core(P))
print("papers + Substratum 26/365/369",core(P|S))
print("papers + SM.md:188 read literally (EFE needs PROPG)",core(P|{('PROPG','EFE')}))
print("papers + SM.md:188 literally, A3's reverse edge dropped",core((P-{('EFE','PROPG')})|{('PROPG','EFE')}))
# T6: three species, unequal speeds, one three-body collision keeping E, P and sum c^2 P
c=[1.,.9,.7]; m=[1.,1.,1.]; p=[[.5,.1,0],[-.3,.4,.2],[.1,-.6,.3]]
E=lambda q:sum(math.sqrt(c[i]**2*sum(x*x for x in q[i])+m[i]**2) for i in range(3))
co=[c[1]**2-c[2]**2,c[2]**2-c[0]**2,c[0]**2-c[1]**2]
def new(t,d): return [[p[i][j]+co[i]*t*d[j] for j in range(3)] for i in range(3)]
for d in ([1,0,0],[0,1,0],[1,1,0],[0,0,1]):
    f=lambda t:E(new(t,d))-E(p); s=1 if f(1e-4)<0 else -1; lo,hi=1e-4*s,50*s
    if f(lo)*f(hi)<0:
        for _ in range(200):
            x=(lo+hi)/2
            if f(x)*f(lo)>0: lo=x
            else: hi=x
        q=new(lo,d); print("dir",d,"t=%.4f dE=%.1e dP=%.1e d(c2P)=%.1e change of P1=%.3f"%(lo,f(lo),max(abs(sum(q[i][j]-p[i][j] for i in range(3))) for j in range(3)),max(abs(sum(c[i]**2*(q[i][j]-p[i][j]) for i in range(3))) for j in range(3)),math.dist(q[0],p[0])))
M={('CONE','METRIC'),('D3','METRIC'),('CURV','METRIC')}
print("F1's extra loop, A3 edge:",core(P|M)," with SM.md:188/E5 direction:",core((P-{('EFE','PROPG')})|{('PROPG','EFE')}|M))
print("papers + Substratum.md:26 'metric is produced' (EFE->METRIC):",core(P|{('EFE','METRIC')}))
