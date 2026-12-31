# Independent exploration, unreviewed

Three separate Codex leads received only the common protocol, the earlier research sources and their own role. The coordinator verified their nine first-return file hashes by 17:12:51 UTC on 31 December 2026 before comparing the accounts. The writer separately recorded a conjecture and pretests before seeing those accounts. See SELECTION.md for the subsequent assignment. These are the initial claims, including failed proposals. Consult the later reviewed assessment for corrections. No new scientific status is assigned.

FIRST.sha256 covers the original files. In the tracked display copy only, one trailing ASCII space is removed on line 7 of first/A/FIRST.md. To reconstruct the exact return in a disposable copy of this directory, run the following commands there.

```sh
python3 -I -B -c 'from pathlib import Path; p=Path("first/A/FIRST.md"); a=p.read_bytes().splitlines(True); assert a[6].endswith(b"fail.\n"); a[6]=a[6][:-1]+b" \n"; p.write_bytes(b"".join(a))'
sha256sum -c FIRST.sha256
```

Each lead's exploratory check runs with Python 3 in its own directory using `python3 -I -B check.py`. Timing in C is incidental. Use `python3 -I -B explore.py` and `python3 -B planes.py` inside writer for the initial restricted search. The inputs and hypotheses are specified in the adjacent notes. The support size and word printed for an exploratory search can depend on where its stopping rule first fires. The proof in doubling.md is an initial proposal for criticism.

**Correction from opposition.** In doubling.md, apply H at the occupied pivot *before* clearing the remaining p bits with C. The historical hypothesis is left unchanged. See [decisions](../opposition/DECISIONS.md) and [working synthesis](../depth/writer/CONTACTS.md).
