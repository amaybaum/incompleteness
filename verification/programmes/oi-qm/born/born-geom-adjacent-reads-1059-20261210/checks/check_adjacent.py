"""Replay the frozen BORN-GEOM adjacent-read comparison on two pinned files."""

from collections import Counter
from fractions import Fraction as Q
from hashlib import sha1
import json
from pathlib import Path
import re
import sys
from time import process_time


ARCHIVE_BLOB = '4eb5adef8f4b5b6f5e57eddaf10d6ccc54f7fef3'
PATTERN_BLOB = '17e61a03ea87ebcbad334f09de2568419936f049'
GROUPS = (
    ((2, 3), (24, 5), (74, 3)),
    ((2, 5), (24, 3), (74, 5)),
    ((34, 3), (56, 5)),
    ((34, 5), (56, 3)),
    ((130, 3), (152, 5)),
    ((130, 5), (152, 3)),
)
OUTCOMES = ('00', '01', '10', '11')
ADVANCE = (1, 2, 3, 0, 5, 6, 7, 4)


def pinned_text(path, expected):
    raw = Path(path).read_bytes()
    git_blob = b'blob ' + str(len(raw)).encode() + b'\0' + raw
    assert sha1(git_blob).hexdigest() == expected, path
    return raw.decode('utf-8')


def pattern_table(result):
    section = result.split('## 5. Per-key table\n', 1)[1].split('## 6.', 1)[0]
    pattern_row = re.compile(r'^\| \((\d+), (\d+)\) \| ([01, ]+);[^|]+\| ([01, ]+);', re.M)
    table = {}
    for rule, prep, source_zero, source_one in pattern_row.findall(section):
        key = (int(rule), int(prep))
        assert key not in table
        sources = (source_zero.split(', '), source_one.split(', '))
        assert all(source and all(re.fullmatch('[01]{4}', p) for p in source) for source in sources)
        table[key] = sources
    assert set(table) == {key for group in GROUPS for key in group}
    return table


def dot(left, right):
    return sum(a * b for a, b in zip(left, right, strict=True))


def archived_columns(archive):
    rays = [tuple(map(Q, ray)) for ray in archive['R']]
    unit = tuple(map(Q, archive['u']))
    effects = [tuple(map(Q, effect)) for effect in archive['E']]
    action = [tuple(map(Q, row)) for row in archive['A']]
    assert len(rays) == 8 and len(effects) == 9 and effects[0] == unit
    assert tuple(index - 1 for index in archive['permutation']) == ADVANCE
    scales = [dot(unit, ray) for ray in rays]
    assert scales == list(map(Q, archive['scales'])) and all(scale > 0 for scale in scales)
    rays = [tuple(value / scale for value in ray) for ray, scale in zip(rays, scales, strict=True)]
    columns = []
    for index, ray in enumerate(rays):
        effect_values = tuple(dot(effect, ray) for effect in effects)
        assert effect_values[0] == 1
        assert effect_values[5:] == tuple(1 - p for p in effect_values[1:5])
        assert tuple(dot(row, ray) for row in action) == rays[ADVANCE[index]]
        columns.append(effect_values[:5])
    return columns


def signatures(columns):
    single, joint = [], []
    for patterns in columns:
        size = len(patterns)
        single.append((Q(1), *(Q(sum(bits[t] == '1' for bits in patterns), size) for t in range(4))))
        joint_column = []
        for t in range(4):
            counts = Counter(bits[t] + bits[(t + 1) % 4] for bits in patterns)
            joint_column.extend(Q(counts[pair], size) for pair in OUTCOMES)
        joint.append(tuple(joint_column))
    for old, pairs in zip(single, joint, strict=True):
        for t in range(4):
            p00, p01, p10, p11 = pairs[4 * t:4 * t + 4]
            assert sum((p00, p01, p10, p11)) == old[0]
            assert p10 + p11 == old[1 + t]
            assert p01 + p11 == old[1 + (t + 1) % 4]
    return single, joint


def elimination(single, joint):
    """Reduce [M transpose | J transpose] and track its row operations."""
    n = len(single)
    width = 5 + 16
    rows = [list(old + new) + [Q(i == j) for j in range(n)]
            for i, (old, new) in enumerate(zip(single, joint, strict=True))]
    pivots = []
    for column in range(width):
        top = len(pivots)
        pivot = next((i for i in range(top, n) if rows[i][column]), None)
        if pivot is None:
            continue
        rows[top], rows[pivot] = rows[pivot], rows[top]
        rows[top] = [v / rows[top][column] for v in rows[top]]
        for i in range(n):
            if i != top and rows[i][column]:
                coefficient = rows[i][column]
                rows[i] = [a - coefficient * b for a, b in zip(rows[i], rows[top], strict=True)]
        pivots.append(column)
    rank_old = sum(pivot < 5 for pivot in pivots)
    m = list(zip(*single, strict=True))
    j = list(zip(*joint, strict=True))
    if rank_old == len(pivots):
        factor = [[Q(0)] * 5 for _ in j]
        for row, pivot in enumerate(pivots):
            for index, coefficients in enumerate(factor):
                coefficients[pivot] = rows[row][5 + index]
        assert all(tuple(dot(weights, old) for weights in factor) == new
                   for old, new in zip(single, joint, strict=True))
        return rank_old, len(pivots), factor

    witness = rows[rank_old][width:]
    chosen = pivots[rank_old] - 5
    assert all(dot(row, witness) == 0 for row in m)
    assert dot(j[chosen], witness) == 1
    weight = sum(max(Q(0), entry) for entry in witness)
    positive = [max(Q(0), entry) / weight for entry in witness]
    negative = [max(Q(0), -entry) / weight for entry in witness]
    assert sum(positive) == sum(negative) == 1
    common = tuple(dot(row, positive) for row in m)
    assert common == tuple(dot(row, negative) for row in m)
    positive_joint = tuple(dot(row, positive) for row in j)
    negative_joint = tuple(dot(row, negative) for row in j)
    gap = positive_joint[chosen] - negative_joint[chosen]
    assert gap == 1 / weight > 0
    return rank_old, len(pivots), {
        'v': witness, 'positive': positive, 'negative': negative, 'common_M': common,
        'positive_J': positive_joint, 'negative_J': negative_joint, 'J_row_zero_based': chosen, 'gap': gap,
    }


def controls():
    old, joint = signatures((('0100',), ('1000',)))
    for marginals, pairs in zip(old, joint, strict=True):
        p = marginals[1]
        assert pairs[:4] == (0, 1 - p, p, 0)
    positive = elimination(old, joint)
    assert positive[:2] == (2, 2)

    old, joint = signatures((('0000', '1100'), ('0100', '1000')))
    assert old[0] == old[1] == (1, Q(1, 2), Q(1, 2), 0, 0)
    assert joint[0][:4] == (Q(1, 2), 0, 0, Q(1, 2))
    assert joint[1][:4] == (0, Q(1, 2), Q(1, 2), 0)
    negative = elimination(old, joint)
    assert negative[:2] == (1, 2) and negative[2]['gap'] == Q(1, 2)
    print('Controls PASS: complementary second bit factors, equal singleton mixtures split by 1/2 at pair 00.')


def decision_rows(archive, table):
    assert len(archive) == len(GROUPS)
    for group, block in zip(GROUPS, archive, strict=True):
        assert block['keys'] == [['R4', str(rule), 'C4', 2, 'E', prep] for rule, prep in group]
        expected_m = archived_columns(block)
        for key in group:
            source_zero, source_one = table[key]
            timed = [tuple(bits[t:] + bits[:t] for bits in source)
                     for source in (source_zero, source_one) for t in range(4)]
            m, j = signatures(timed)
            assert m == expected_m, (key, 'archived singleton alignment')
            for index, successor in enumerate(ADVANCE):
                assert m[successor] == (m[index][0], *m[index][2:], m[index][1])
                assert j[successor] == j[index][4:] + j[index][:4]
            old_rank, new_rank, certificate = elimination(m, j)
            assert old_rank == 4
            if old_rank == new_rank:
                # The three other rows of each block are reconstructed by its marginals.
                compact = certificate[::4]
                detail = 'pair-00 factor rows = ' + json.dumps(compact, default=str)
            else:
                detail = 'split certificate = ' + json.dumps(certificate, default=str)
            print(f'{key} | N0={len(source_zero)} N1={len(source_one)} | {old_rank} -> {new_rank} | {detail}')


def main(archive_path, pattern_path):
    start = process_time()
    archive = json.loads(pinned_text(archive_path, ARCHIVE_BLOB))
    table = pattern_table(pinned_text(pattern_path, PATTERN_BLOB))
    print(f'Input blobs PASS: {ARCHIVE_BLOB} {PATTERN_BLOB}')
    controls()
    decision_rows(archive, table)
    print('All 14 singleton alignments, complements, joint marginals, normalizations, shifts and certificates PASS.')
    print(f'Process CPU seconds: {process_time() - start:.6f}')


if __name__ == '__main__':
    main(*sys.argv[1:])
