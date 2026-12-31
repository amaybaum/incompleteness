# z-uniform backgrounds: checkerboard with straight walls every w columns in x and every h rows in y (0 = no wall)
import sys
def sig(w,h):
    return lambda x,y:(x+y+(x//w if w else 0)+(y//h if h else 0))%2
def line(w,h,mult=1):
    f=sig(w,h)
    per=lambda w: 2 if w==0 else (w if (w+1)%2==0 else 2*w)
    a,c=per(w),per(h); a=a if a%2==0 else 2*a; c=c if c%2==0 else 2*c
    return '%d 0 %d 0 0 2 '%(a,c)+''.join(str(f(x,y)) for z in range(2) for y in range(c) for x in range(a))
if __name__=='__main__':
    for w,h in [(0,0),(3,0),(4,0),(5,0),(3,3),(3,4),(4,4),(3,5),(5,5),(2,2),(2,3),(2,0)]:
        print(line(w,h))
