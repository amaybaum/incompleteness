"""Transcribe the pinned archive inputs as transparent Lean data.

This script retains the original multiplicities and rational coordinates. It also
finds right-inverse witnesses for the first four singleton rows. Lean derives the
normalized matrices and checks both the factors and these witnesses.
"""

from fractions import Fraction
from hashlib import sha1
from itertools import combinations
import json
from pathlib import Path
import re
import sys


CERTIFICATE_BLOB = "4eb5adef8f4b5b6f5e57eddaf10d6ccc54f7fef3"
PATTERN_BLOB = "17e61a03ea87ebcbad334f09de2568419936f049"


def read_blob(path, expected):
    data = Path(path).read_bytes()
    object_bytes = f"blob {len(data)}\0".encode() + data
    if sha1(object_bytes).hexdigest() != expected:
        raise ValueError(f"Unexpected Git blob for {path}")
    return data.decode("utf-8")


def read_words(report):
    table = report.split("## 5. Per-key table\n", 1)[1].split("## 6.", 1)[0]
    pattern = r"^\| \((\d+), (\d+)\) \| ([01, ]+);[^|]+\| ([01, ]+);"
    data = {}
    for rule, preparation, first, second in re.findall(pattern, table, re.M):
        key = (int(rule), int(preparation))
        if key in data:
            raise ValueError(f"Duplicate pattern key {key}")
        words = [source.split(", ") for source in (first, second)]
        if any(len(word) != 4 for source in words for word in source):
            raise ValueError(f"Unexpected word length at {key}")
        data[key] = [[int(word, 2) for word in source] for source in words]
    return data


def vector(entries):
    return "![" + ", ".join(entries) + "]"


def rational(value):
    number = Fraction(value)
    if number.denominator == 1:
        return str(number.numerator)
    return f"({number.numerator} / {number.denominator})"


def declaration(name, signature, entries):
    separation = ",\n    ".join(entries)
    return f"def {name} : {signature} :=\n  ![{separation}]"


def inverse(matrix):
    size = len(matrix)
    rows = [row + [Fraction(i == j) for j in range(size)] for i, row in enumerate(matrix)]
    for col in range(size):
        pivot = next((j for j in range(col, size) if rows[j][col]), None)
        if pivot is None:
            return None
        rows[col], rows[pivot] = rows[pivot], rows[col]
        coefficient = rows[col][col]
        rows[col] = [value / coefficient for value in rows[col]]
        for j, row in enumerate(rows):
            if j != col and row[col]:
                rows[j] = [a - row[col] * b for a, b in zip(row, rows[col], strict=True)]
    return [row[size:] for row in rows]


def rank_witness(fragment):
    leading_rows = [
        [sum(Fraction(a) * Fraction(b) for a, b in zip(effect, ray, strict=True)) / Fraction(scale)
         for ray, scale in zip(fragment["R"], fragment["scales"], strict=True)]
        for effect in fragment["E"][:4]
    ]
    for selected in combinations(range(8), 4):
        square = [[row[i] for i in selected] for row in leading_rows]
        witness = inverse(square)
        if witness is not None:
            padded = [[Fraction(0)] * 4 for _ in range(8)]
            for i, row in zip(selected, witness, strict=True):
                padded[i] = row
            return padded
    raise ValueError("No right-inverse witness for the four leading rows")


def main(certificate_path, pattern_path):
    certificate = json.loads(read_blob(certificate_path, CERTIFICATE_BLOB), parse_float=Fraction)
    words = read_words(read_blob(pattern_path, PATTERN_BLOB))
    assert len(certificate) == 6
    keys = []
    groups = []
    for group, fragment in enumerate(certificate):
        assert fragment["permutation"] == [2, 3, 4, 1, 6, 7, 8, 5]
        assert len(fragment["R"]) == len(fragment["scales"]) == 8
        assert len(fragment["E"]) >= 5
        assert all(len(row) == 4 for row in fragment["R"] + fragment["E"][:5])
        for family, rule, graph, alphabet, carrier, preparation in fragment["keys"]:
            assert (family, graph, alphabet, carrier) == ("R4", "C4", 2, "E")
            keys.append((int(rule), preparation))
            groups.append(group)
    assert len(keys) == len(set(keys)) == 14 and set(keys) == set(words)

    print("import Mathlib.Data.Fin.VecNotation")
    print("import Mathlib.Data.Rat.Defs\n")
    print("/-! # Pinned raw BORN-GEOM archive inputs")
    print("Word numerals use the displayed four bits from left to right. Repeated words")
    print("are retained. Raw rays, their scales and the first five effect rows follow")
    print(f"the certificate blob `{CERTIFICATE_BLOB}`. Word multisets follow")
    print(f"the BORN-RESTRICT result blob `{PATTERN_BLOB}`. -/\n")
    print("namespace BORNFullHistory.Archive\n")
    print(declaration("keys", "Fin 14 → Nat × Nat", [f"({a}, {b})" for a, b in keys]))
    print(f"\ndef fragmentOf : Fin 14 → Fin 6 := {vector(map(str, groups))}\n")
    print(declaration("seedWords", "Fin 14 → Fin 2 → List (Fin 16)", [
        vector("[" + ", ".join(map(str, source)) + "]" for source in words[key]) for key in keys
    ]))
    print("\n" + declaration("rawScales", "Fin 6 → Fin 8 → ℚ", [
        vector(map(rational, fragment["scales"])) for fragment in certificate
    ]))
    for name, field, count in (("rawRays", "R", 8), ("rawEffects", "E", 5)):
        print("\n" + declaration(name, f"Fin 6 → Fin {count} → Fin 4 → ℚ", [
            vector(vector(map(rational, row)) for row in fragment[field][:count])
            for fragment in certificate
        ]))
    print("\n" + declaration("rawRankWitness", "Fin 6 → Fin 8 → Fin 4 → ℚ", [
        vector(vector(map(rational, row)) for row in rank_witness(fragment))
        for fragment in certificate
    ]))
    print("\nend BORNFullHistory.Archive")


if __name__ == "__main__":
    main(*sys.argv[1:])
