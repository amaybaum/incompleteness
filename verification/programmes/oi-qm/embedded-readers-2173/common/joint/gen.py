"""Generate Lean additions only from the separately preserved JSON stripes."""
from pathlib import Path
import json,sys
base=Path(__file__).parent
table=json.loads((base/'additions.json').read_text())
def bytime(d):
    out={}
    for t,w,h in d:
        assert (w+128) in range(256) and 6<=t<=66 and h%8 and w not in out.get(t,{})
        out.setdefault(t,{})[w]=h%8
    return out
def script(d):
    return '['+',\n    '.join('(' + str(t+4)+', '+' + '.join(f'put {w+128} {r}' for w,r in ws.items())+')'
             for t,ws in sorted(bytime(d).items()))+']'
payload='\n  else '.join('if k.val = '+str(i)+' then\n    '+script(d) for i,d in enumerate(table))+'\n  else []'
if __name__=='__main__':
    t=(base/'Combined.lean').read_text()
    assert t.split('-- BEGIN TABLE\n')[1].split('\n-- END TABLE')[0]=='  '+payload
    print('Matched physical additions to formal table',list(map(len,table)))
