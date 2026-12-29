import io,contextlib,itertools
src=open('t1.py').read().split('bad=0;n=0')[0]
with contextlib.redirect_stdout(io.StringIO()): exec(src)
# diagnosis of the failed prediction R2 (marker, K=5): group by number of movers; also spacing 400
for sp in(130,400):
    K=5; D={}
    for cmd in itertools.product((0,1),repeat=K):
        s,_=run(1,{(20,):1},25,sp*K+sp,tuple(sp*i for i in range(K) if cmd[i]))
        D.setdefault(sum(cmd),{}).setdefault(''.join(str(s.get((x,),0)) for x in range(1,31)),[]).append(''.join(map(str,cmd)))
    print('spacing',sp); [print('  movers',k,v) for k,v in sorted(D.items())]
