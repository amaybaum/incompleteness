"""Check stored copies and reconstruct the exact pre-normalization inputs in memory."""
from pathlib import Path
import json, hashlib
root = Path(__file__).resolve().parent
for key, row, spaces in [('A', 12, 5), ('B', 18, 1), ('C', 0, 0)]:
    parts = (root/(key+'.md')).read_bytes().splitlines(keepends=True)
    if spaces:
        if parts[row-1] != b'\n':
            raise ValueError(key)
        parts[row-1] = b' '*spaces + b'\n'
    exact = b''.join(parts)
    receipt = json.loads((root/(key+'.json')).read_text())
    if len(exact) != receipt['bytes'] or hashlib.sha256(exact).hexdigest() != receipt['sha256']:
        raise ValueError(key)
    print(key, receipt['sha256'])
