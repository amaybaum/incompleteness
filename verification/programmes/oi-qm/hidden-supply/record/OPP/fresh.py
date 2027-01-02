import sys;sys.argv=["x","none","LIN"]
exec(open("small3.py").read())
for N in range(4,21,2):
    P=make("CA2",N);print("CA2 N",N,"first dependent output",first_dep(outputs(P,N,N+2),N,N+2),flush=True)
