"""Check retained bytes and expand historical import layouts outside this tree.
No research program, shell, Lean tool or network access is invoked.
"""
import argparse
import csv
import hashlib
from pathlib import Path, PurePosixPath

BASE = Path(__file__).resolve().parent
KEYS = ('review', 'composition', 'apparatus', 'structure', 'cross', 'qm', 'balanced')


def checked_name(raw):
    name = PurePosixPath(raw)
    if (name.is_absolute() or '..' in name.parts or not name.parts
            or name.as_posix() != raw or '\\' in raw):
        raise ValueError(raw)
    return name


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('directory', nargs='?', type=Path, help='new directory outside this tree')
    output = cli.parse_args().directory
    if output is not None:
        output = output.resolve()
        if output == BASE or BASE in output.parents or output.exists():
            cli.error('choose a new directory outside the evidence tree')
    entries, sources = {}, set()
    with (BASE / 'SOURCES.tsv').open(encoding='utf-8', newline='') as f:
        for row in csv.DictReader(f, delimiter='\t'):
            key = row['series']
            if key not in KEYS:
                raise ValueError(key)
            name = checked_name(row['archive_member'])
            if len(name.parts) < 2:
                raise ValueError(name)
            target = Path(key, *name.parts[1:])
            path = BASE / checked_name(row['retained_path'])
            if (path.resolve() != path or not path.is_file() or target in entries
                    or path.relative_to(BASE).parts[0] not in KEYS):
                raise ValueError(target)
            data = path.read_bytes()
            if hashlib.sha256(data).hexdigest() != row['sha256']:
                raise ValueError(path)
            if target.as_posix() == 'balanced/INVENTORY.tsv':
                data = data.replace(b'\t-\n', b'\t\n')
            entries[target] = data
            sources.add(path)
    if not entries or {p.parts[0] for p in entries} != set(KEYS):
        raise ValueError('empty or missing series')
    if output is not None:
        output.mkdir(parents=True, exist_ok=False)
        for target, data in entries.items():
            dest = output / target
            dest.parent.mkdir(parents=True, exist_ok=True)
            with dest.open('xb') as f:
                f.write(data)
    print(len(entries), 'members from', len(sources), 'retained sources')


if __name__ == '__main__':
    main()
