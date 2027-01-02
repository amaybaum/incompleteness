"""Fixed start-spacing witnesses for the exact action contract."""
from replay import ALL, stamp,run,score,defaultdict,product,sample


def gap_test():
    wc=[]
    for gap in range(2,90,2):
        found=False
        for i,j in product(range(24),repeat=2):
            e=defaultdict(list)
            for a,t in ((i,0),(j,gap)):
                stamp(e,ALL[a],t)
            for t in range(2*gap,gap+36,gap):
                stamp(e,ALL[0],t)
            h=run(e,gap+31)
            x=score(h,ALL[i])
            y=score(h,ALL[j],gap)
            if not (x[-1] and y[-1]):
                wc.append((gap,i,j,3+sample(h,31,3*ALL[i][3]),3+sample(h,gap+31,3*ALL[j][3])))
                found=True
                break
        if not found:
            print('all first two pass',gap)
    assert len(wc)==44
    print("gap,first word,second word,two action digits",wc)


if __name__=='__main__':
    gap_test()
