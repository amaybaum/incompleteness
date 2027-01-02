# copies a file to LX/c/, adds '#print axioms' for every theorem, and greps for forbidden words
import re,sys,os,hashlib
src,out=sys.argv[1:3]
t=open(src).read()
bad=re.findall(r'\b(sorry|admit|native_decide|axiom|unsafe|implemented_by|extern|opaque|partial|debug\.\w+|skipKernelTC|ofReduceBool|trustCompiler|elab|macro|syntax|notation|local instance|run_cmd|#eval)\b',re.sub(r'#print axioms.*','',t))
ns=[];names=[]
for l in t.splitlines():
    m=re.match(r'namespace (\S+)',l)
    if m: ns.append(m[1]); continue
    m=re.match(r'section\s*(\S*)',l)
    if m: ns.append(None); continue
    m=re.match(r'end\b\s*(\S*)',l)
    if m and ns: ns.pop(); continue
    m=re.match(r'(?:@\[[^\]]*\]\s*)?(?:private |protected |noncomputable )*(?:theorem|lemma)\s+([^\s:({\[]+)',l)
    if m: names.append('.'.join([x for x in ns if x]+[m[1]]))
t2=re.sub(r'(?m)^#print axioms.*$','',t)+'\n'+'\n'.join('#print axioms _root_.'+n for n in names)+'\n'
open(out,'w').write(t2)
print(src,hashlib.sha256(t.encode()).hexdigest()[:16],'forbidden:',bad or 'none','theorems:',len(names))
