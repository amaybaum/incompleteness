"""Cross-check the adversarial diagnostic on the author's own sparse model."""
from contextlib import redirect_stdout
import io, sys
sys.path.insert(0,sys.argv[1])
with redirect_stdout(io.StringIO()):
    from hybrid import hybrid, idle, dev
nMirror=nSender=0
for T in range(4):
    for m in range(2):
        for n in range(2):
            R=hybrid(T,m,n)
            nMirror+=idle(R,2000,4,2)
            ok=True
            for t in (2000,2001):
                diff={w:R[t].get(w,0)-dev(t).get(w,0) for w in range(-12,41) if R[t].get(w,0)!=dev(t).get(w,0)}
                if diff:
                    ok=False
                    print(T,m,n,t,diff)
            nSender+=ok
print('mirror, sender',nMirror,nSender)
assert (nMirror,nSender)==(16,14)
