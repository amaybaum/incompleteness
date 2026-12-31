"""Offline synthetic checks. No execution grants, real releases, scientific data or Lean."""
from pathlib import Path
import json
from account import advance, digest, check, total
from issue import subject, SCI, PREFIX


def run():
    blocked = {}
    def deny(label, why, f, *args):
        try:
            f(*args)
        except ValueError as e:
            check(str(e) == why, label+' wrong cause '+str(e))
            blocked[label] = why
        else:
            raise RuntimeError(label+' unexpectedly allowed')
    g = dict(mode='balanced', start=0, binding='a'*64, protocol='b'*64, owner='c'*64,
             session='QM-2061-FICTION-ONLY')
    most = dict(op='reserve',id='case',kind='host',ci=True,group='a'*64,head='1'*40,
                review='d'*64,phase='early',count=5,lean=37,other=19,diagnosis=None,until=5000)
    xs = []
    def add(r, when):
        result = advance(g,xs,r,when)
        xs.append(dict(r,total=result,utc=when))
    deny('prior to disclosure','blind',advance,g,xs,most,1)
    f = dict(op='disclose',receipts=[digest(i) for i in range(7)],audit='b'*64)
    deny('six only','six returns then steward',advance,g,xs,dict(f,receipts=f['receipts'][:6]),1)
    deny('duplicate receipt','six returns then steward',advance,g,xs,dict(f,receipts=['a'*64]*7),1)
    add(f,2)
    deny('too late for protected close','protect 55 minutes',advance,g,xs,dict(most,until=9901),3)
    deny('reserve invasion','early reserve',advance,g,xs,dict(most,other=175),4)
    deny('phase advance','phase order',advance,g,xs,dict(most,phase='clean'),5)
    deny('insufficient overhead','overhead',advance,g,xs,dict(most,other=18),6)
    deny('underfunded group','group budget',advance,g,xs,dict(most,lean=36),6)
    add(most,7)
    t = xs[-1]
    deny('repeat ticket','duplicate or unknown',advance,g,xs,most,8)
    deny('overlapping starts','overlap',advance,g,xs,dict(most,id='b',head='2'*40),9)
    live = dict(mode='balanced',pull=900,branch=SCI,runner='GitHub Actions 1',attempt=1,
                parent='0'*40,run=1,job=2,base='2'*40,merge='3'*40,head=t['head'],event_base='2'*40)
    proof = dict(jobs=[2],verified_run=1,parents=['2'*40,t['head']],fast_forward_from=live['parent'],
                 workflow=g['binding'],main_workflow=g['binding'],merge_workflow=g['binding'],
                 clear=True,owner_unchanged=True,owner=9999999999,group=t['group'],review=t['review'],
                 sealed=digest(xs[0]),disclosure=digest(xs[0]),
                 paths=['verification/programmes/oi-qm/reconstruction/integrated-2061/lean/QM2061/Group.json'])
    proof['body'] = PREFIX+'\n'.join([g['session'],g['protocol'],g['binding'],digest(g),proof['sealed']])
    subject(g,t,live,proof,10)
    for label,why,params in [('different group','identity',{'group':'1'*64}),
        ('caller drift','protected control',{'main_workflow':'3'*64}),
        ('control edit','protected control',{'paths':['.github/workflows/verify.yml']}),
        ('edited authority','prerequisites',{'owner_unchanged':False}),
        ('stale seal','disclosure',{'sealed':'0'*64})]:
        deny(label,why,subject,g,t,live,dict(proof,**params),11)
    deny('new attempt','live state',subject,g,t,dict(live,attempt=2),proof,12)
    act = dict(op='activate',id='case',job=2,run=1,head=t['head'],group=t['group'],key='5'*64,expires=1000)
    deny('absent activation','no activation',advance,g,xs,dict(op='close',id='case',receipt='9'*64,status='pass'),13)
    add(act,14)
    deny('repeat activation','repeat',advance,g,xs,act,15)
    add(dict(op='close',id='case',receipt='9'*64,status='pass'),16)
    add(dict(op='finish',receipt='8'*64),17)
    deny('early batch after finish','close window',advance,g,xs,
         dict(op='control',phase='early',id='unused',task='a'*64),18)
    clean = dict(t,head='4'*40,source='1'*40,prior='9'*64,phase='clean',id='last')
    deny('altered prior','unmatched primary',advance,g,xs,dict(clean,prior='f'*64),18)
    deny('stale target','unmatched primary',advance,g,xs,dict(clean,group='2'*64),19)
    add(clean,20)
    deny('reuse run','repeat',advance,g,xs,dict(act,id='last',head='4'*40,job=3,key='e'*64),21)
    add(dict(act,id='last',head='4'*40,job=3,run=2,key='e'*64),22)
    add(dict(op='close',id='last',receipt='8'*64,status='pass'),23)
    decline = dict(op='reserve',id='local',kind='local',phase='fix',other=35,task='b'*64,lean=0,
                   ci=False,diagnosis=None,until=4000)
    # 18 other seconds precharged to closing issuer, 19 to clean production.
    deny('late other CPU','close reserve',advance,g,xs,dict(decline,other=54),24)
    deny('late next hour','deadline',advance,g,xs,decline,13201)
    deny('contingency once','contingency used',total,[dict(most,diagnosis='a'*64)]*2,True)
    deny('eight ordinary','ordinary starts',total,[dict(most,lean=0,other=0)]*8,True)
    deny('late control','issuer exhausted',advance,g,
         [dict(op='control',phase='early',id=str(k),utc=1) for k in range(18)],
         dict(op='control',id='xx',task='d'*64,phase='early'),3)
    deny('insufficient Lean','clean reserve',total,[dict(most,ci=False,phase='clean',lean=251)],True)
    return dict(denied=blocked,simulated_balance=xs[-1]['total'],scope='offline code paths only')


if __name__ == '__main__':
    print(json.dumps(run(),sort_keys=True))
