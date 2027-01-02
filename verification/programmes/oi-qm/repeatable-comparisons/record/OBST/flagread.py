"""Flag world at S = 2 sqrt 2: what B learns of A's question; both orders of kinds; repeated rounds. Chances as numbers, all starts."""
import itertools
r=1-.5**.5
def half(s):
    for a in(0,1):
        yield (1-r)/2,(a,a,a^s,0); yield r/4,(a,a^1,a^s,1); yield r/4,(a,a,a^s^1,1)
def best(see,prior):   # chance of naming the hidden value from what is seen
    T={}
    for q,hid,o in see: T.setdefault(o,{}).setdefault(hid,0); T[o][hid]+=q*prior
    return sum(max(v.values()) for v in T.values())
W=[(c*k,s,t,u,v) for s,t in itertools.product((0,1),repeat=2) for c,u in half(s) for k,v in half(t)]
n=lambda u,v:(u[1]^v[1],u[2]^v[2]^(u[3]&v[3]))
print("name s+t from: notes",round(best([(q,s^t,n(u,v)) for q,s,t,u,v in W],1/4),4),'| notes and one flag',round(best([(q,s^t,n(u,v)+(u[3],)) for q,s,t,u,v in W],1/4),4),
 '| notes and both flags',round(best([(q,s^t,n(u,v)+(u[3],v[3])) for q,s,t,u,v in W],1/4),4),'| one flag alone, s:',round(best([(c,s,u[3]) for s in(0,1) for c,u in half(s)],1/2),4))
for d in(0,1):
    print('one far half against a prepared half x=p=0 with flag',d,': name s',round(best([(c,s,n(u,(0,0,0,d))) for s in(0,1) for c,u in half(s)],1/2),4))
print('same sum of notes for XX,PP and XP,PX in every start:',all(((u[1]^v[1])^(u[2]^v[2]))==((u[1]^v[2])^(u[2]^v[1])) for *_,u,v in W),'(the kick dd\' is the same in both)')
bad=sum(q/4 for q,s,t,u,v in W if u[3]&v[3]); print('chance of a kicked start',round(bad,4),'; rounds n+1 <= M *',round(1/bad,2))
