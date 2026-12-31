from long import fires
import itertools
n=0;bad=0
for w in itertools.product((0,1),repeat=10):
    r=fires(w,4);n+=1;bad+=not(r[0] and r[3]==sum(w) and r[4]==sum(w) and r[5]==0)
print('all words of 10 bits, spacing 4:',n,'failures',bad)
