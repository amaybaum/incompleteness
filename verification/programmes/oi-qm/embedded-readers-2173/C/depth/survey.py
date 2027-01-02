"""Run the exploratory checks separately from the decisive full replay."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
import cav
import model
import line
import later
import probe
import relay
import use
import testuse
import cadence
import supply


def survey():
    print('three coordinates')
    model.search()
    print('five coordinates, copy intersections')
    for t,n in [(6,16),(8,18),(10,20)]:
        model.intersections(t,n,-1)
    print('direct three-site chains through offset 10')
    line.triplets(line.front(10))
    print('short procedure checks')
    probe.test()
    testuse.try_actions()
    print('other short representatives')
    later.alternates()
    print('clear two right positions and reverse')
    assert cav.search()==(use.OPEN,use.CLOSE)
    relay.check()
    print('failure witnesses')
    cadence.gap_test()
    print('external surfaces')
    supply.first()


if __name__=='__main__':
    survey()
