import sys;sys.argv=["x","none","LIN"]
exec(open("small3.py").read())
for N in (6,8,10,12,14,16):
    cap={16:3000}.get(N,6000)
    for k in ("CA2","RAND","RAND"):
        P=make(k,N);x=np.arange(2**N);w0=x&1;first={};b=(0,0)
        for t in range(1,cap+1):
            x=P[x];c=abs(1-2*float(((x&1)!=w0).mean()))
            if t>1:
                for th in (.25,.5,.9):
                    if c>=th and th not in first: first[th]=t
                if c>b[0]: b=(round(c,3),t)
        print("wait N",N,k,"first tick with advantage >=",first,"best up to",cap,b,flush=True)
