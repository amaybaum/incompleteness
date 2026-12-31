"""Agreement of three frozen dependency lists after matching names (NAMES.csv: reader|name|common name).
V is the blind reader; P and Q had seen the owner's letter. Prints shared/all items per conclusion and pair."""
import csv,collections,sys
D=sys.argv[1]; m={}
for r in csv.reader(open(D+'/NAMES.csv'),delimiter='|'):
    if len(r)>=3: m[(r[0],r[1].strip())]=[x.strip() for x in r[2].split('+')]
def load(k,kinds):
    s=collections.defaultdict(set)
    for r in csv.DictReader(open(f'{D}/{k}/deps.csv'),delimiter='|'):
        if r['kind'].strip() in kinds:
            for c in m.get((k,r['from'].strip()),[r['from'].strip()]):
                if c!='-': s[r['to'].strip()].add(c)
    return s
C=['C%d'%i for i in range(1,9)]
for kinds in (('reason','import','definition'),('condition',),('reason','import','definition','condition')):
    s={k:load(k,kinds) for k in 'PQV'}; print('=='+'+'.join(kinds))
    for a,b in ('VP','VQ','PQ'):
        t=[(len(s[a][c]&s[b][c]),len(s[a][c]|s[b][c])) for c in C]; x,y=map(sum,zip(*t))
        print(f'{a}-{b}: {x}/{y} = {x/y:.0%} |',' '.join(f'{c}:{i}/{u}' for c,(i,u) in zip(C,t)))
    if len(kinds)==4:
        for c in C:
            al=set.intersection(*(s[k][c] for k in 'PQV')); u=set.union(*(s[k][c] for k in 'PQV'))
            print(c,'all three:',', '.join(sorted(al)),'| not all:',', '.join(f'{x}({"".join(k for k in "PQV" if x in s[k][c])})' for x in sorted(u-al)))
