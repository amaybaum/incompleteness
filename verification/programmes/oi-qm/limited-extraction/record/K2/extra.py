# (1) what outside holds alone vs together with the inside: x fact inside, p+k outside, k inside. (2) does the built O1 law need unknown fine p in memory/tokens?
import itertools,collections,math
b=(0,1)
def H(l):
    c=collections.Counter(l);t=len(l);return -sum(v/t*math.log2(v/t) for v in c.values())
W=list(itertools.product(b,repeat=3)) # x,p,k
E=[(p+k)%2 for x,p,k in W];I=[(x,k) for x,p,k in W];U=[(x,p) for x,p,k in W]
print('I(U;E)=',H(U)+H(E)-H(list(zip(U,E))),' H(U|I)=',H(list(zip(U,I)))-H(I),' H(U|I,E)=',H(list(zip(U,I,E)))-H(list(zip(I,E))))
# O1 class: supply p_f unknown, but ONE token/memory/program cell with known fine p (x known): one region holds x and p, other holds x and p
# cells: 0 carrier, 1 fully known cell T. fine linear contacts mod 2: x_T+=x_0 (p_0-=p_T); turn both; x_... enumerate all words length 4, count values of U left on each side
def go(knownp,L):
    best=9
    for w in itertools.product(range(4),repeat=L):
        ca=[collections.defaultdict(set),collections.defaultdict(set)]
        for x,p,r in itertools.product(b,b,(0,) if knownp else b):
            s=[[x,p],[0,r]]
            for g in w:
                if g<2: y,a=g,1-g; s[y][0]^=s[a][0]; s[a][1]^=s[y][1]
                else: s[g-2].reverse()
            for j in(0,1): ca[j][tuple(s[j])].add((x,p))
        best=min(best,sum(math.log2(max(len(v) for v in c.values())) for c in ca))
    return 4-best
print('sum I_A+I_B, all words of length 4: other cell p unknown',go(False,4),' CONTROL/known (e.g. a token with known p)',go(True,4))
