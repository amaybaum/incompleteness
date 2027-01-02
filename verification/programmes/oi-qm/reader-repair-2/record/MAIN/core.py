"""which conditions does an 'impossible' need? runs lazyn's question with one switch per condition and shrinks the set. args as lazyn"""
import sys,re
src=open('MAIN/lazyn.py').read()
i=src.index('allf=['); pre=src[:i]; post=src[i:src.index('it=0; tb=')]
pre=pre.replace("        if (t+1)%T==0:\n            for i in box: eq(st[i],w[i])","        if (t+1)%T==0:\n            SW('U%d end %d'%(len(HI),t+1))\n            for i in box: eq(st[i],w[i])\n            SW(None)").replace("            for i in range(nb,cnt[N-t-1]): eq(st[i],E[i])","            for r_ in range(1,N-t):\n                SW('P%d dist %d'%(len(HI),r_))\n                for i in range(cnt[r_-1],cnt[r_]): eq(st[i],E[i])\n            SW(None)")
pre=pre.replace("def add(c):\n    global ncl; ncl+=1; sol.add_clause(c)","CUR=None; sw={}\ndef SW(n):\n    global CUR\n    CUR=None if n is None else sw.setdefault(n,None) or n\ndef add(c):\n    global ncl; ncl+=1\n    if CUR:\n        if sw.get(CUR) is None: sw[CUR]=new()\n        c=c+[-sw[CUR]]\n    sol.add_clause(c)")
pre=pre.replace("add([ONE])","add([ONE])")
post=post.replace("            for j in box: eq(z[j],W[q][j])","            SW(k)\n            for j in box: eq(z[j],W[q][j])\n            SW(None)")
post=post[:post.index('for k in random.sample')]
exec(pre+post)
K=allf+['X %d %d'%(q,t) for q in((0,) if ONEV else (0,1)) for t in range(1,N-T+1)]
for k in K: case(k)
A=[v for v in sw.values() if v]; names={v:k for k,v in sw.items()}
r=sol.solve(assumptions=A); print('all conditions:',r,'%.1fs'%(time.time()-t00))
if not r:
    c=sol.get_core(); print('first core',len(c))
    order=sorted(c,key=lambda v:('FDX'.find(names[v][0])<0)); cur=list(c)
    for v in order:
        if time.time()-t00>float(os.environ.get('LIM','30')): break
        t=[x for x in cur if x!=v]
        if not sol.solve(assumptions=t): k=set(sol.get_core()); cur=[x for x in t if x in k]
    print('small core:',sorted(names[v] for v in cur),'%.1fs'%(time.time()-t00))
