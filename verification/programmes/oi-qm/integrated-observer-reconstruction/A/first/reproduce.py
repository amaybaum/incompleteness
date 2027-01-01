"""Standard library. From the packet directory run python3 -B reproduce.py."""
from pathlib import Path
from subprocess import check_output
from sys import argv,executable
from resource import getrusage,RUSAGE_CHILDREN

PROGRAMS=('scatter','cross','phase','fixed','trailing','wider','encounter','optional','optionalx',
          'shape','drain','controls','leaner','audit','archive')
if __name__=='__main__':
    blob=b''
    for name in PROGRAMS:
        data=check_output([executable,'-B',name+'.py'])
        blob+=('## '+name+'.py\n').encode('ascii')+data
    if argv[1:]==['--show']:
        import sys
        sys.stdout.buffer.write(blob)
    else:
        assert blob==Path('RESULTS.txt').read_bytes(),'result mismatch'
        used=getrusage(RUSAGE_CHILDREN)
        print('All outputs agree, child CPU seconds %.3f'%(used.ru_utime+used.ru_stime))
