"""Regenerate only the delivered additions used in the signed-row certificate."""
from relay import combine


def commands():
    yield '-- Generated commands start here.'
    for k in range(3):
        rows=combine(k)
        yield f'def pulses{k} : List Nat := ['
        for t in range(6,63):
            items=[f'emit {16+z} {d%8}' for z,d in sorted(rows.get(t,{}).items())]
            value=' + '.join(items) or '0'
            end=',' if t<62 else ']'
            yield f'  {value}{end} -- {t}'
        yield ''
    yield '-- Generated commands end here.'


if __name__=='__main__':
    for line in commands():
        print(line)
