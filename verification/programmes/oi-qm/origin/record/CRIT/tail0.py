src=open('small0.py').read();exec(src[:src.index("cn=[0]*16")])
random.seed(5)
exec(src[src.index("def samp(k)"):src.index("for k in range(int")])
und=[[1,3,13,4,7,5,6,12,10,11,8,2,15,14,0,9],[0,1,2,3,4,5,6,7,14,9,10,12,11,13,8,15],[4,5,14,11,12,13,10,15,0,1,6,3,8,9,2,7],[13,1,8,3,7,14,10,4,2,9,6,11,15,0,5,12]]
T=[onb(p,c) for p in([2,3,0,1],[1,0,3,2],[0,2,1,3]) for c in(0,1)]
print('undecided (turn) again:',[(limit(T+[g],0,6000),limit(T+[g],1,6000)) for g in und])
C=collections.Counter();ex=[]
for k in range(700):
    g=samp(k)
    if mono(g): continue
    r=[limit(L+[g],c,500)[0] for c in(0,1)]
    if True in r: continue
    xs=lambda z:(z>>3&1,z>>1&1)
    idle=all(xs(g[z])==xs(g[w]) for z in range(16) for w in range(16) if xs(z)==xs(w))
    C[(kind(g),'x of both cells moves without p' if idle else 'x depends on p')]+=1
    if not idle: ex.append(g)
print('shifts only, limit kept or undecided:',dict(C));print(ex[:6])
