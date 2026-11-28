import json, subprocess, hashlib, sys
import os
REPO=os.environ.get('OI_REPO', '.')  # a clone of this repository
H='feca0cd4368d8845ea9570f77844df19098b81d8'
OLDH='53c6601a10419b6b333cc992474272501ab542af'
P='4c79be642ca631573f06b444903be75ec4f5e2b6'
R5='27370bb3a00754d44a9a6fd37515ee429a4d5f5a'
def show(rev,p):
    r=subprocess.run(['git','-C',REPO,'show','%s:%s'%(rev,p)],capture_output=True)
    return r.stdout.decode('utf-8') if r.returncode==0 else None
E=json.loads(show(P,'verification/audits/foundations/a1exit-deletion-20261121/edits.json'))['edits']
O=json.loads(show(R5,'verification/audits/foundations/a1-retirement-records-20261124/copies/coord2-a1-amend/diffs-r5/new-edit-records-D402-D412.json'))
if isinstance(O,dict): O=O.get('edits',O.get('records',O))
sha=lambda s: hashlib.sha256(s.encode()).hexdigest()
out=[]
cache={}
def blob(rev,f):
    if (rev,f) not in cache: cache[(rev,f)]=show(rev,f)
    return cache[(rev,f)]
for src,L in (('P',E),('O13',O)):
    for r in L:
        files=[r['file']]
        for f in files:
            th=blob(H,f); t0=blob(OLDH,f)
            out.append(dict(src=src,id=r['id'],file=f,retained=r.get('retained'),n_H=None if th is None else th.count(r['old']),
                n_oldH=None if t0 is None else t0.count(r['old']), new_at_H=None if th is None else (th.count(r['new']) if r['new'] else None),
                old_sha=sha(r['old']),new_sha=sha(r['new'])))
json.dump([{k:o[k] for k in ('src','id','file','n_H','old_sha','new_sha')} for o in out],open(sys.argv[1],'w'),indent=0)
bad=[o for o in out if o['n_H']!=1]
print('records',len(out),'P',sum(o['src']=='P' for o in out),'O13',sum(o['src']=='O13' for o in out))
for o in bad: print('NOT-ONCE',o['src'],o['id'],o['file'],'n_H',o['n_H'],'n_oldH',o['n_oldH'],'new@H',o['new_at_H'])
