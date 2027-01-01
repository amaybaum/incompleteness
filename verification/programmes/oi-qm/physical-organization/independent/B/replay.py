"""Run unchanged experiments from this directory and compare original logs."""
from pathlib import Path
import subprocess
import sys

programs = ('design check extended_check repeat_fail repeat reuse_search reuse action '
            'hybrid probe_search selector mediate retained certificate_fail certificate controls')
for stem in [*programs.split(),'lean']:
    expected_failure={'repeat_fail':b'IndexError','certificate_fail':b'AssertionError'}.get(stem)
    cmd=[sys.executable,'-B',stem+'.py'] if stem!='lean' else ['lean','Control.lean']
    r=subprocess.run(cmd,capture_output=True,check=False)
    if expected_failure:
        assert r.returncode and expected_failure in r.stderr, (stem,r.stderr)
    elif r.returncode:
        raise ValueError((cmd,r.stderr,r.stdout))
    assert r.stdout==Path(stem+'.log').read_bytes(), stem
    print(stem,'matched')
