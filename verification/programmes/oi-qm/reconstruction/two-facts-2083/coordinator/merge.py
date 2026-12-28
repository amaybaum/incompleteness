# joins the working modules into six files in Q5/six/OIBridge
import re,os,sys
S='lib/OIBridge/'; O='six/OIBridge/'; os.makedirs(O,exist_ok=True)
P={'CellsLinks':['CellsLinks','CellsRegroup'],'CellsDim':['CellsDim','CellsStrong'],
 'CellsWords':['CellsLimits','CellsWords','CellsHelper']+(['CellsRest'] if os.path.exists(S+'CellsRest.lean') else [])+['CellsTransfer'],
 'CellsCounting':['CellsHiddenPair','CellsCounting'],'CellsTwo':['CellsTwo','CellsMain'],'CellsLinksModel':['CellsLinksModel']}
own={m:k for k,v in P.items() for m in v}
order=list(P); n=0
for k,v in P.items():
    imps=[];body=''
    for m in v:
        s=open(S+m+'.lean').read()
        for i in re.findall(r'^import (\S+)\n',s,flags=re.M):
            b=i.split('.')[-1]; b='OIBridge.'+own[b] if b in own else i
            if 'Stub' in b: b='OIBridge.CellsWords'
            if b!='OIBridge.'+k and b not in imps: imps.append(b)
        s=re.sub(r'^import \S+\n','',s,flags=re.M)
        s=re.sub(r'^#print axioms.*\n?','',s,flags=re.M).strip('\n')
        body+=('\n\n' if body else '')+s
    t=''.join(f'import {i}\n' for i in imps)+'\n'+body+'\n'
    open(O+k+'.lean','w').write(t); c=t.count('\n'); n+=c; print(k,c,imps)
print(n)
