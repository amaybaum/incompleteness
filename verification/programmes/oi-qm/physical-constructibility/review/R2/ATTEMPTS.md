# R2 verification history

One command per check, in this directory. Timings are shell user plus system CPU in seconds on 1 January 2027. The statuses below record process exits. No positive verdict uses a failed run.

| Check | CPU | Exit | What changed |
|---|---:|---:|---|
| return_check.py initial | .174 | 0 | Strengthened the final pulse test to check both adjacent phases. |
| routing.py first | .046 | 1 | KeyError 7. I expanded an unreduced pair of formal taps as though the graph had a physical path at 7. |
| routing.py second | .064 | 1 | Assertion on the synthetic window. My reference retained 13 ticks to compare with 12. |
| routing.py third | 2.267 | 1 | ValueError on removal of a missing edge in my fault injection. I reversed the storage order of an undirected edge. |
| routing.py corrected | 2.285 | 0 | Repaired the edge tuple and its adjacency sets. |
| adjacent.py initial | .178 | 0 | Made the names of the two numeric fields for the calibrated graph explicit. |

Each executable was run as in REPORT.md. The following reproduces the three failed source digests from the corrected routing.py, in reverse order. The placeholder negative tap numbers are formal identifiers only. The corrected check requires their cancellation before installation. No failed checker reports an author counterexample.

~~~sh
python3 -IB - <<'PY'
from hashlib import sha256
from pathlib import Path
s = Path('routing.py').read_text()
s = s.replace('g.edges.remove((second[0],a[11]))','g.edges.remove((a[11],second[0]))')
s = ''.join(x for x in s.splitlines(True) if 'g.vertices[' not in x)
assert sha256(s.encode()).hexdigest() == '4b36bc497a8998bfc0f2f7504dc796508f4ea23ea9708ebc428cdc33461c5c94'
s = s.replace('ring.step(ideal[3]),7','ring.step(ideal[3]),8')
s = s.replace('        assert min(taps)>=0\n','')
s = s.replace('Formal taps at missing root 7 must cancel before any edge is installed.',
              'The two otherwise absent roots occur only twice at the same lag.')
s = s.replace('wires[7] = list(range(-31,0))','wires.update({7:list(range(-31,0)),9:wires[9]})')
assert sha256(s.encode()).hexdigest() == 'c84bda4d97b0e024c5f7f5a6b0a31cfdffe307fbd769c8daa91ef54066f6dc10'
s = ''.join(x for x in s.splitlines(True) if 'wires.update' not in x and 'otherwise absent roots' not in x)
assert sha256(s.encode()).hexdigest() == 'dbf104db0deeca846b3198c9def7cc1a1c63b7081250d46fd98d3fbaa11cebc0'
PY
~~~
