from h4 import *
t0=time.time();rho=int(sys.argv[1]);TL=int(sys.argv[2]);seed=int(sys.argv[3]);random.seed(seed);fo=open('cand%d.txt'%rho,'a');st={}
def short(lat):
    a,b,c,d,e,f=lat;m=99
    for i in range(-3,4):
        for j in range(-3,4):
            for k in range(-3,4):
                p=(i*a+j*b+k*d,j*c+k*e,k*f)
                if p[:2]!=(0,0): m=min(m,abs(p[0])+abs(p[1]))   # distance of parallel lines
    return m
if __name__=="__main__":
  while time.time()-t0<TL:
      a=random.choice([8,10,12,14,16,20,24]);c=random.choice([4,6,8,10,12,3,5]);f=random.choice([2,4,4,6,8]);b=random.randrange(a);d,e=random.choice([(0,0),(random.randrange(a),random.randrange(c))])
      lat=(a,b,c,d,e,f)
      if (b+c)%2 or (d+e+f)%2 or a*c*f>800 or short(lat)<4: continue
      r=solve(lat,rule(rho,0),12,seed);k=r if isinstance(r,str) else 'SAT';st[k]=st.get(k,0)+1
      if k!='UNSAT': print(lat,a*c*f,k,flush=True)
      if k=='SAT': fo.write(' '.join(map(str,lat))+' '+''.join(str(r[k]) for k in r if k[0]=='s')+'\n');fo.flush()
  print(st)
  