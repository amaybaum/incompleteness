import json
d=json.load(open('cert.json'))
b=', '.join(f'({p},{q},{r})' for p,q,r in d['base']); l=', '.join(f'({p},{q},{c})' for (p,q),c in zip(d['lines'],d['cert']))
def wrap(s): 
    out='';line=''
    for t in s.split(', '):
        if len(line)+len(t)>150: out+=line+'\n  '; line=''
        line+=t+', '
    return out+line.rstrip(', ')
T=open('Selection.tmpl').read().replace('@BASE@',wrap(b)).replace('@CERT@',wrap(l))
open('Selection.lean','w').write(T)
