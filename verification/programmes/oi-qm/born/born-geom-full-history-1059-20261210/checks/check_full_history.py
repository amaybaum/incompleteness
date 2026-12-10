"""Replay the full-period certificate on the pinned BORN-GEOM inputs."""

from collections import Counter
from fractions import Fraction as Q
from hashlib import sha1
from itertools import product
import json
from pathlib import Path
import re
import sys
from time import process_time


ARCHIVE_BLOB = "4eb5adef8f4b5b6f5e57eddaf10d6ccc54f7fef3"
PATTERN_BLOB = "17e61a03ea87ebcbad334f09de2568419936f049"
GROUPS = (
    ((2, 3), (24, 5), (74, 3)),
    ((2, 5), (24, 3), (74, 5)),
    ((34, 3), (56, 5)),
    ((34, 5), (56, 3)),
    ((130, 3), (152, 5)),
    ((130, 5), (152, 3)),
)
ADVANCE = (1, 2, 3, 0, 5, 6, 7, 4)
WORDS = tuple("".join(bits) for bits in product("01", repeat=4))
ALTERNATING = ("0101", "1010")
SINGLE_ZERO = ("0111", "1011", "1101", "1110")
SUPPORT = {"0000", "1111", *ALTERNATING, *SINGLE_ZERO}


def pinned_text(path, expected):
    raw = sys.stdin.buffer.read() if path == "-" else Path(path).read_bytes()
    blob = b"blob " + str(len(raw)).encode() + b"\0" + raw
    assert sha1(blob).hexdigest() == expected, path
    return raw.decode("utf-8")


def patterns_from_table(result):
    section = result.split("## 5. Per-key table\n", 1)[1].split("## 6.", 1)[0]
    pattern_row = re.compile(r"^\| \((\d+), (\d+)\) \| ([01, ]+);[^|]+\| ([01, ]+);", re.M)
    table = {}
    for rule, prep, source_zero, source_one in pattern_row.findall(section):
        key = (int(rule), int(prep))
        assert key not in table
        sources = tuple(source.split(", ") for source in (source_zero, source_one))
        assert all(source and all(word in SUPPORT for word in source) for source in sources), key
        table[key] = sources
    assert set(table) == {key for group in GROUPS for key in group}
    return table


def archived_columns(fragment):
    assert tuple(index - 1 for index in fragment["permutation"]) == ADVANCE
    scales = tuple(map(Q, fragment["scales"]))
    effects = [tuple(map(Q, effect)) for effect in fragment["E"][:5]]
    assert len(fragment["R"]) == len(scales) == len(ADVANCE) and len(effects) == 5
    columns = []
    for ray, scale in zip(fragment["R"], scales, strict=True):
        assert scale > 0
        normalized = tuple(Q(entry) / scale for entry in ray)
        columns.append(tuple(sum(a * b for a, b in zip(effect, normalized, strict=True))
                             for effect in effects))
    assert all(column[0] == 1 for column in columns)
    return tuple(columns)


def word_law(patterns):
    counts = Counter(patterns)
    assert set(counts) <= SUPPORT
    return tuple(Q(counts[word], len(patterns)) for word in WORDS)


def marginals(law):
    return (sum(law), *(sum(mass for word, mass in zip(WORDS, law, strict=True) if word[site] == "1")
                        for site in range(4)))


def opposite_masses(law):
    return tuple(sum(mass for word, mass in zip(WORDS, law, strict=True) if word[site] == word[site+2] == "0")
                 for site in range(2))


def reconstruct(old, all_zero, opposite):
    unit, *p = old
    masses = {"0000": all_zero}
    masses.update((word, mass - all_zero) for word, mass in zip(ALTERNATING, opposite, strict=True))
    masses.update((word, unit - p[site] - opposite[site % 2]) for site, word in enumerate(SINGLE_ZERO))
    masses["1111"] = unit - sum(masses.values())
    return tuple(masses.get(word, Q(0)) for word in WORDS)


def shift(law):
    by_word = dict(zip(WORDS, law, strict=True))
    return tuple(by_word[word[-1:] + word[:-1]] for word in WORDS)


def mean_pair(first, second):
    return tuple((a + b) / 2 for a, b in zip(first, second, strict=True))


def adjacent_signature(law):
    return tuple(sum(mass for word, mass in zip(WORDS, law, strict=True)
                     if word[site] + word[(site+1) % 4] == pair)
                 for site in range(4) for pair in ("00", "01", "10", "11"))


def controls():
    positive = word_law(("1111", "1111", *SINGLE_ZERO))
    assert opposite_masses(positive) == (0, 0)
    assert reconstruct(marginals(positive), Q(0), (Q(0), Q(0))) == positive
    left = word_law(("0111", "1101"))
    right = word_law(("1111", "0101"))
    assert marginals(left) == marginals(right)
    assert adjacent_signature(left) == adjacent_signature(right)
    assert opposite_masses(left)[0] == 0 and opposite_masses(right)[0] == Q(1, 2)
    for law in (left, right):
        assert reconstruct(marginals(law), Q(0), opposite_masses(law)) == law
    print("Controls PASS: singleton recovery and opposite-zero event gap 1/2 with equal adjacent laws.")


def check_key(key, sources, old_columns, all_zero_factor):
    laws = tuple(word_law(tuple(word[delay:] + word[:delay] for word in source))
                 for source in sources for delay in range(4))
    assert all(sum(law) == 1 for law in laws), key
    assert tuple(map(marginals, laws)) == old_columns, key
    assert all(laws[successor] == shift(laws[index]) for index, successor in enumerate(ADVANCE)), key

    opposite = tuple(map(opposite_masses, laws))
    m0, m1 = (sum(old_columns[start][1:]) / 4 for start in (0, 4))
    s0, s1 = (sum(opposite[start]) for start in (0, 4))
    d0, d1 = (opposite[start][0] - opposite[start][1] for start in (0, 4))
    assert m0 != m1, key
    beta = (s0 - s1) / (m0 - m1)
    alpha = s1 - beta * m1

    for index, (old, law) in enumerate(zip(old_columns, laws, strict=True)):
        unit, p0, p1, p2, p3 = old
        assert p0 - p1 + p2 - p3 == 0, key
        total_ones = p0 + p1 + p2 + p3
        all_zero = (3 * unit - total_ones) / 2 if all_zero_factor else Q(0)
        assert all_zero == law[0], key
        source, delay = divmod(index, 4)
        mass_sum = alpha * unit + beta * total_ones / 4
        contrast = (-1)**delay * (d0, d1)[source]
        recovered_opposite = ((mass_sum + contrast) / 2, (mass_sum - contrast) / 2)
        assert recovered_opposite == opposite[index], key
        assert reconstruct(old, all_zero, recovered_opposite) == law, key

    disposition = "split" if d0 or d1 else "preserve"
    print(f"{key} N=({len(sources[0])},{len(sources[1])}) m=({m0},{m1}) S=({s0},{s1}) "
          f"D=({d0},{d1}) S_row=({alpha},{beta}) {disposition}")
    for source, seed in enumerate((d0, d1)):
        if seed == 0:
            continue
        first = 4 * source
        even = mean_pair(laws[first], laws[first+2])
        odd = mean_pair(laws[first+1], laws[first+3])
        assert marginals(even) == marginals(odd), key
        witness_row = WORDS.index("0101")
        assert even[witness_row] - odd[witness_row] == seed, key
        print("  " + json.dumps({"source": source, "common_M": marginals(even),
                                   "H_even": even, "H_odd": odd, "gap_0101": seed}, default=str))
    return disposition


def main(archive_path, pattern_path):
    start = process_time()
    archive = json.loads(pinned_text(archive_path, ARCHIVE_BLOB))
    table = patterns_from_table(pinned_text(pattern_path, PATTERN_BLOB))
    print(f"Input blobs PASS: {ARCHIVE_BLOB} {PATTERN_BLOB}")
    print("Complete-word row order:", " ".join(WORDS))
    print("S_row coefficients are alpha,beta in S=alpha*u+beta*mean(p).")
    controls()
    dispositions = Counter()
    for group_index, (group, fragment) in enumerate(zip(GROUPS, archive, strict=True)):
        assert fragment["keys"] == [["R4", str(rule), "C4", 2, "E", prep] for rule, prep in group]
        old_columns = archived_columns(fragment)
        for key in group:
            verdict = check_key(key, table[key], old_columns, all_zero_factor=group_index >= 4)
            dispositions[verdict] += 1
    print("All 14 keys PASS input support, alignment, shifts, factor rows, reconstruction and witness checks.")
    print(f"Preserve: {dispositions['preserve']}. Split: {dispositions['split']}.")
    print(f"Process CPU seconds: {process_time() - start:.6f}")


if __name__ == "__main__":
    main(*sys.argv[1:])
