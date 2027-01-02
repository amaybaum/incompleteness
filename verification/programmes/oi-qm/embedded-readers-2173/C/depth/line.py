"""Early three-address route attempted before the second storage phase."""
from model import Z,X,Y,P,reach,advance
src=Z,X,Z,Y,Z
def front(t=10):
    return reach(1,t+1,1,src)

def triplets(fore):
    for goal in X,Y,P:
        paths=[]
        for r in fore[-1]:
            if r[1]!=goal or r[2]!=Z or r[3]!=Z:
                continue
            for p in advance(r,0):
                if p[2]!=goal or p[4]!=Z:
                    continue
                for q in advance(p,1):
                    if q[3]==goal:
                        paths.append((r,p,q))
        print(goal,len(paths),paths[:1])

if __name__=='__main__':
    triplets(front(10))
    triplets(front(12))
