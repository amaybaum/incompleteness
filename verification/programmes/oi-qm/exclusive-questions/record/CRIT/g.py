# one known digit makes p a fact for odd q: P2 = half of two neighbours' "now", P1 = -(rest of the exact expression for -p), after 2 steps
import re
src=open("a.py").read().split("rng=")[0]; exec(src)
A2={}
for d in D:
    for f in D: k=add(d,f); A2[k]=A2.get(k,0)+1
w={(d,"u"):1 for d in D}
for k,n in A2.items(): w[k,"v"]=w.get((k,"v"),0)-n
w[O,"v"]+=1
val=lambda S:comb([(z,u(c,2) if s=="u" else u(c,1)) for (c,s),z in S.items()])
R2={k:z for k,z in w.items() if k[0] in D[:2]}; R1={k:-z for k,z in w.items() if k not in R2}
print("whole expression:",val(w)); a=val(R2); b=val(R1)
print("cells disjoint:",not {k[0] for k in R1}&{k[0] for k in R2},"; 2*P2 record",rec(a),"; P1 record",rec(b),"; outside parts equal (P1 = -p+2k, 2*P2 = -2p+2k):",out(a)==out(b))
