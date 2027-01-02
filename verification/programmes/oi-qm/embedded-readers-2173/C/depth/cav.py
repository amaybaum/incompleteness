from itertools import product

def next_digit(left,right,prev):
    on={0}
    if not left or not right or left==right:
        on.add(left or right)
    out=set()
    for g in on:
        if not prev:
            out.add(g)
        elif not g:
            out.add(-prev)
        elif prev==g:
            out.add(0)
    return sorted(out)

def extend(r,i):
    c=0,*r,0
    idx=range(i%2,len(r),2)
    for vals in product(*(next_digit(c[j],c[j+2],r[j]) for j in idx)):
        u=list(r)
        u[i%2::2]=vals
        yield tuple(u)

def search():
    start=(1,0,2,0,0)
    fore={start:[start]}
    back={start:[start]}
    for n in range(1,12):
        for _ in range(2):
            fore={u:p+[u] for v,p in fore.items() for u in extend(v,_+1)}
            back={u:p+[u] for v,p in back.items() for u in extend(v,_)}
        clear={v for v in fore if v[0]==v[1]==v[3]==0}
        print(n,len(fore),len(back),len(clear))
        if clear.intersection(back):
            v=min(clear.intersection(back))
            return fore[v],back[v][::-1]

if __name__=='__main__':
    print(search())
