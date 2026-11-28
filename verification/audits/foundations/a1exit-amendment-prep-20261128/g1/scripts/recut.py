import json, subprocess, hashlib, sys
import os
REPO=os.environ.get('OI_REPO', '.')  # a clone of this repository
H='feca0cd4368d8845ea9570f77844df19098b81d8'; OLDH='53c6601a10419b6b333cc992474272501ab542af'
P='4c79be642ca631573f06b444903be75ec4f5e2b6'; R5='27370bb3a00754d44a9a6fd37515ee429a4d5f5a'
def show(rev,p):
    r=subprocess.run(['git','-C',REPO,'show','%s:%s'%(rev,p)],capture_output=True); return r.stdout if r.returncode==0 else None
E=json.loads(show(P,'verification/audits/foundations/a1exit-deletion-20261121/edits.json'))['edits']
O=json.loads(show(R5,'verification/audits/foundations/a1-retirement-records-20261124/copies/coord2-a1-amend/diffs-r5/new-edit-records-D402-D412.json'))
rec={r['id']:dict(r,src='P') for r in E}; rec.update({r['id']:dict(r,src='O13') for r in O})
sha=lambda s: hashlib.sha256(s.encode()).hexdigest()
WITHDRAW=['D184','D185','D255','D256','D404','D405','D406','D407','D408','D409']
D375NEW='uniform hidden-coordinate relabelling of a finite $\\mathcal{C}_H$ and independently prepared decoupled enlargement preserve the coherent family'
D385NEW='Uniform hidden relabelling of a finite $\\mathcal{C}_H$ and an independently prepared decoupled enlargement give exact examples [Substratum Theorem 24].'
RECUT={
 'D366':('decoupled deep-sector enlargement of arbitrary size',None),
 'D369':('uniform hidden-coordinate relabelling and independently prepared decoupled ancillary enlargement as exact invariances',None),
 'D375':('uniform hidden-coordinate relabelling and independently prepared decoupled enlargement preserve the coherent family',D375NEW),
 'D376':('uniform hidden-coordinate relabelling and independently prepared decoupled enlargement preserve the coherent family',D375NEW),
 'D385':('Uniform hidden relabelling and an independently prepared decoupled enlargement give exact examples [Substratum Theorem 24].',D385NEW),
 'D386':('Uniform hidden relabelling and an independently prepared decoupled enlargement give exact examples [Substratum Theorem 24].',D385NEW),
 'D402':('they hold for every bijection satisfying the assumptions of the local spatial and gauge construction (§2.3).',None),
}

AUTH = 'owner decision G1 item 4, #1477 comment 7243278198 (amaybaum, 2026-11-28T17:46:36Z)'
REASON = {
 'D184': 'met: #1591 rewrote ch19:212; the clause at H reads exactly as D184\'s new text ("classical probability \u2014 constrain the class."), so the A1 pointer the edit removes is gone.',
 'D255': 'obsolete: #1591 rewrote ch09:104; at H the sentence names no count and states finiteness as "a sufficient condition used only by the results that name it", which carries the edit\'s purpose (finiteness is not a sixth membership property, review F8). D172, on the next paragraph, still applies.',
 'D404': 'obsolete: #1591 rewrote ch09:137 (Tier 2); the count the edit removed is gone, replaced by #1591\'s own wording.',
 'D406': 'obsolete: #1591 replaced the parenthesis at ch19:198 with a different statement; the count is gone.',
 'D408': 'obsolete: #1591 rewrote the ch19:212 sentence with a different list; the count is gone.',
 'D366': 're-cut, new bytes unchanged: #1607 removed "finite" from the anchor; the edit\'s remaining content (a normalized factor of any cardinality with bijective dynamics) is not at H.',
 'D369': 're-cut, new bytes unchanged: #1607 removed "finite" from the anchor; the finite-C_H scope on relabelling (F4) is not at H.',
 'D375': 're-cut, "finite" before "decoupled enlargement" dropped from new to keep #1607\'s correction (Theorem 24(iii), any cardinality); the finite-C_H scope on relabelling (F4) is kept.',
 'D385': 're-cut, "finite" before "decoupled enlargement" dropped from new to keep #1607\'s correction (Theorem 24(iii), any cardinality); the finite-C_H scope on relabelling (F4) is kept.',
 'D402': 're-cut under option (a): only old changes, to #1589\'s sentence; new is byte-identical to the O-13-adopted D402, so SM:1394 states that it is not established whether the entries require finiteness of the substratum.',
}
MIRROR = {'D185': 'D184', 'D256': 'D255', 'D405': 'D404', 'D407': 'D406', 'D409': 'D408', 'D376': 'D375', 'D386': 'D385'}
# who changed the site: first first-parent commit on OLDH..H where old count != 1
chain=subprocess.run(['git','-C',REPO,'rev-list','--first-parent','--reverse','%s..%s'%(OLDH,H)],capture_output=True,text=True).stdout.split()
blobs={}
def b(rev,f):
    if (rev,f) not in blobs:
        x=show(rev,f); blobs[(rev,f)]=None if x is None else x.decode()
    return blobs[(rev,f)]
def remover(f,old):
    prev=OLDH
    for c in chain:
        # cheap: only when the file blob changes
        if subprocess.run(['git','-C',REPO,'diff','--quiet',prev,c,'--',f]).returncode!=0:
            t=b(c,f)
            if t is None or t.count(old)!=1:
                return c, subprocess.run(['git','-C',REPO,'log','-1','--format=%s',c],capture_output=True,text=True).stdout.strip()
        prev=c
    return None,None
out=[]
for i in WITHDRAW+list(RECUT):
    r=rec[i]; f=r['file']; th=b(H,f); oh=b(OLDH,f)
    c,s=remover(f,r['old'])
    d=dict(id=i,src=r['src'],file=f,mirror_of=r.get('mirror_of'),row=r.get('row'),site_P=r.get('site'),
           old_P=r['old'],old_P_sha256=sha(r['old']),old_P_count_oldH=oh.count(r['old']),old_P_count_H=th.count(r['old']),
           new_P=r['new'],new_P_sha256=sha(r['new']),removed_at=c,removed_by=s)
    if i in WITHDRAW:
        d['action']='withdraw'; d['new_P_count_H']=th.count(r['new'])
    else:
        old2,new2=RECUT[i]; new2=r['new'] if new2 is None else new2
        pos=th.index(old2)
        d.update(action='re-cut',old_H=old2,old_H_sha256=sha(old2),old_H_count_H=th.count(old2),
                 old_H_line=th.count('\n',0,pos)+1,old_H_byte_start=len(th[:pos].encode()),old_H_byte_end=len(th[:pos].encode())+len(old2.encode()),
                 new_H=new2,new_H_sha256=sha(new2),new_unchanged=(new2==r['new']),new_H_count_H=th.count(new2))
    d['authority']=AUTH; d['reason']=REASON[MIRROR.get(i,i)]+(' FULL mirror of %s.' % MIRROR[i] if i in MIRROR else '')
    out.append(d)
json.dump(out,open(sys.argv[1],'w'),indent=1,ensure_ascii=False); open(sys.argv[1],'a').write('\n')
for d in out:
    print(d['id'],d['action'],d['file'],'oldP@H',d['old_P_count_H'],'removed_by',(d['removed_at'] or '')[:8],d['removed_by'][:60] if d['removed_by'] else None,
          ('old_H@H %d new_same %s newsha %s'%(d['old_H_count_H'],d['new_unchanged'],d['new_H_sha256'][:8])) if d['action']=='re-cut' else ('new_P@H %d'%d['new_P_count_H']))
# overlaps at H among all applying splices
spans={}
for i,r in rec.items():
    if i in WITHDRAW: continue
    old=RECUT[i][0] if i in RECUT else r['old']
    t=b(H,r['file']); 
    if t.count(old)!=1: print('FAIL once',i); continue
    p=len(t[:t.index(old)].encode()); spans.setdefault(r['file'],[]).append((p,p+len(old.encode()),i))
ov=0
for f,L in spans.items():
    L.sort()
    for a,c in zip(L,L[1:]):
        if c[0]<a[1]: ov+=1; print('OVERLAP',f,a,c)
print('splice records at H',sum(len(v) for v in spans.values()),'files',len(spans),'overlaps',ov)
