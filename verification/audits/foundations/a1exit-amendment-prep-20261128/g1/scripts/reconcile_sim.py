import os
"""Simulate PREREG-P's --reconcile classes for a re-cut at H, and explain each 'span moved' splice from git's hunks."""
import json, subprocess, sys, re, hashlib
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'recut.py')).read().split('# who changed')[0])
L=json.loads(show(P,'verification/audits/foundations/a1exit-deletion-20261121/ledger.json'))
assert L['base'].startswith('53c6601a')
bb={}
def B(rev,f):
    if (rev,f) not in bb: bb[(rev,f)]=show(rev,f)
    return bb[(rev,f)]
def hunks(f):
    d=subprocess.run(['git','-C',REPO,'diff','-U0','--no-color',OLDH,H,'--',f],capture_output=True).stdout.decode()
    a=B(OLDH,f).decode(); c=B(H,f).decode()
    al=a.split('\n'); cl=c.split('\n')
    # byte offset of line starts
    def offs(lines):
        o=[0]
        for l in lines: o.append(o[-1]+len(l.encode())+1)
        return o
    ao=offs(al); co=offs(cl); hs=[]
    for m in re.finditer(r'^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@',d,re.M):
        s1=int(m.group(1)); n1=int(m.group(2) or 1); s2=int(m.group(3)); n2=int(m.group(4) or 1)
        a0=ao[s1-1] if n1 else ao[s1]; a1=a0+sum(len(x.encode())+1 for x in al[(s1-1 if n1 else s1):(s1-1 if n1 else s1)+n1])
        c0=co[s2-1] if n2 else co[s2]; c1=c0+sum(len(x.encode())+1 for x in cl[(s2-1 if n2 else s2):(s2-1 if n2 else s2)+n2])
        hs.append((a0,a1,c1-c0-(a1-a0)))
    return hs
H_=H
rows={'unchanged':[], 'shifted-one-region':[], 'moved-explained':[], 'same bytes, line changed outside the splice':[], 'moved-unexplained':[], 'absent (withdrawn)':[], 'bytes differ (re-cut)':[]}
HK={}
for x in L['splices']:
    i=x['id']; f=x['file']
    if i in WITHDRAW: rows['absent (withdrawn)'].append(i); continue
    if i in RECUT: rows['bytes differ (re-cut)'].append(i); continue
    old=rec[i]['old']; t=B(H,f).decode(); k=t.index(old); ys=len(t[:k].encode()); shift=ys-x['start']
    if B(OLDH,f)==B(H,f):
        rows['unchanged' if shift==0 else 'moved-unexplained'].append(i); continue
    if f not in HK: HK[f]=hunks(f)
    before=sum(dl for a0,a1,dl in HK[f] if a1<=x['start'])
    overl=[h for h in HK[f] if not (h[1]<=x['start'] or h[0]>=x['end'])]
    if overl:
        rows['same bytes, line changed outside the splice'].append((i,f,shift)); continue
    if shift==before:
        rows['unchanged' if shift==0 else 'moved-explained'].append((i,f,shift))
    else: rows['moved-unexplained'].append((i,f,shift,before))
for k,v in rows.items(): print(k,len(v))
print('unexplained:',rows['moved-unexplained'])
import collections
print(collections.Counter(f for i,f,s in rows['moved-explained']))
json.dump({k:v for k,v in rows.items()},open(sys.argv[1],'w'),indent=0,ensure_ascii=False)
