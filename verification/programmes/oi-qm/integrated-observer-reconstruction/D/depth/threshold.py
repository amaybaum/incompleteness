"""Exact upper tails, no observed data. Integer arithmetic throughout."""
assert __debug__

def reverse_terms(n,p,q):
    term=p**n
    for k in range(n,-1,-1):
        yield k,term
        term,r=divmod(term*k*(q-p),p*(n-k+1))
        assert r==0

def critical(n,p,q,alpha_den):
    running=0
    den=q**n
    for k,t in reverse_terms(n,p,q):
        if (running+t)*alpha_den > den:
            assert running*alpha_den<=den
            return k+1,running,den
        running+=t
    raise AssertionError('threshold not attained')

def tail(n,p,q,k):
    num=0
    for j,t in reverse_terms(n,p,q):
        if j<k:
            break
        num+=t
    return num,q**n

def main():
    print('N p0_percent k alpha_ceiling_ppm power_79_floor_ppm power_78_floor_ppm')
    for n in (4096,8192,16384):
        for p,q in ((3,4),(19,25)):
            k,t,d=critical(n,p,q,1000)
            power=[]
            for h in (79,78):
                num,den=tail(n,h,100,k)
                power.append(num*1000000//den)
            print(n,100*p//q,k,(t*1000000+d-1)//d,*power)
            if (n,p)==(8192,19):
                assert power[0]>950000

if __name__=='__main__':
    main()
