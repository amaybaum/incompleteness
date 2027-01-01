"""Reproduce #2166 locally. Run python3 -IB replay.py, Lean 4.33.0 on PATH."""
from pathlib import Path
from tempfile import TemporaryDirectory
import json
import os
import subprocess as sp
import sys

root=Path(__file__).resolve().parent
if not __debug__ or os.environ.get('PYTHONOPTIMIZE'):
    raise RuntimeError("Assertions must be active")

modules=['independent/A/Family','independent/A/Local','independent/B/Control',
         'independent/C/Closure','independent/C/Spectrum','control/Front',
         'control/Port','control/Restart','control/Access','depth/A/Bridge','depth/B/Batch','depth/C/Alphabet']
groups={'independent/A':'trials feedback renew',
        'independent/B':'design check extended_check repeat reuse_search reuse action hybrid probe_search selector mediate retained certificate controls',
        'independent/C':'Controls Recovery',
        'control':'selector chain pipeline',
        'depth/B':'pair detail strong independence mixed',
        'depth/C':'bracket calibration marginals profiles',
        'checks':'arm long paths profile'}
cpp='replay pilot marker collide program continuation'.split()

def checked(cmd,cwd,**kwargs):
    return sp.run(cmd,cwd=cwd,check=True,**kwargs)

def main():
    mode=sys.argv[1] if len(sys.argv)>1 else 'all'
    assert mode in ('lean','finite','all')
    answer={}
    with TemporaryDirectory() as dest:
        if mode!='finite':
            env=dict(os.environ,LEAN_PATH=dest)
            checked(['lean','--version'],root,env=env)
            assert set(root.rglob('*.lean'))=={root/(m+'.lean') for m in modules}
            for m in modules:
                p=root/(m+'.lean')
                cmd=['lean','-j','2','-o',str(Path(dest)/(p.stem+'.olean')),p.name]
                checked(cmd,p.parent,env=env)
                answer[m]=0
        if mode!='lean':
            for folder,programs in groups.items():
                for stem in programs.split():
                    path=root/folder
                    cmd=[sys.executable,'-B',stem+'.py']
                    if folder=='checks':
                        data=json.loads(checked(cmd,path,stdout=sp.PIPE).stdout)
                        expected=json.loads((path/(stem+'.json')).read_text())
                        assert data==expected,(stem,data)
                    else:
                        checked(cmd,path)
                    answer[folder+'/'+stem+'.py']=0
            for name in cpp:
                path=root/'depth/B'
                binfile=str(Path(dest)/name)
                checked(['g++','-std=c++20','-O2','-Wall','-Wextra',name+'.cpp','-o',binfile],path)
                checked([binfile],path)
                answer['depth/B/'+name+'.cpp']=0
    print(json.dumps({'completed':len(answer),'exit_status':answer},sort_keys=True),flush=True)
if __name__=='__main__':
    main()
