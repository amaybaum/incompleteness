"""Offline evidence check only. Never contact a service or start a grant."""
from pathlib import Path
import sys
import json
import hashlib
if sys.flags.optimize:
    raise SystemExit('Assertions required')
record=Path(__file__).resolve().parent
infra=record.parent.parent
root=infra.parents[1]
live=record.parent
sys.path.insert(0,str(live))
import account,controls,receipt,issue
def get(k):
    return json.loads((record/k).read_bytes())
def sha(b):
    return hashlib.sha256(b).hexdigest()
g=get('journal.json')
grant=g[0]
tip=account.digest(grant)
keys=g[1:]
history=[]
for row in keys:
    assert row['prev']==tip and row['total']==account.advance(grant,history,row,row['utc'])
    tip=account.digest(row)
    history.append(row)
assert tip=='6db7b9194ab4e4d74607c5e276aa8363e102667799fb7076045878017e1856f4'
assert keys[-1]['total']=={'lean':19,'other':28,'starts':3}
x=get('facts.json')
k=issue.subject(grant,g[11],x['live'],x['proof'],x['utc'])
assert k==get('spent.json') and k['workflow']==sha((root/'.github/workflows/verify.yml').read_bytes())
assert k['review']==sha((record/'review.sha256').read_bytes())
m=get('binding.json')
pins={k:item[2] for k,item in m['PINS'].items()}
for _,path,h in m['PINS'].values():
    assert sha((root/path).read_bytes())==h
pins['engine.py']=m['ENGINE']
assert sha((live/'engine.py').read_bytes())==pins['engine.py']
files={p.name:p.read_bytes() for p in (live/'fixture').iterdir()}
raw=(record/'neutral.json').read_bytes()
assert sha(raw)==g[13]['receipt']=='3ea3aa3696d954acc368cd4e7d44737eb33647af677bca309b6fd2431e3c90a9'
id,content=get('comment.json')
assert sha(content.encode())==g[12]['key'] and g[12]['run']==k['run'] and g[12]['job']==k['job']
result=receipt.audit(raw,k,id,content,files,pins)
assert controls.run()==get('controls.json') and len(controls.run()['denied'])==28
assert result['theorems']==2 and result['replay']==['QmQuota','QmClose']
local=get('local.json')
assert local['pass'] and local['result']==dict(affinity_count=1,cap=[2,2],denied=['fork','socket'])
assert sha((record/'local.json').read_bytes())==g[2]['receipt']
print('PASS receipt and local chain, two modules, two theorem types, empty axioms, 28 offline denials')
