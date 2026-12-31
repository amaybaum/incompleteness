"""Exact check of the port-5 marginal classification by small table counts."""

import json
from collections import Counter
from itertools import product


WORDS = tuple(product((0, 1), repeat=3))
COMMANDS = (0, 1)
ZERO = (0, 0, 0)
COMMAND_FORM = (1, 0, 0)
ACCEPTANCE = ((0,), (1,), (0, 1))


def require(condition, message):
    if not condition:
        raise ValueError(message)


def parity(coefficients, word):
    return sum(c * x for c, x in zip(coefficients, word)) % 2


def uniform_entropy(counts):
    positive = [count for count in counts if count]
    require(positive and len(set(positive)) == 1, "Expected a uniform positive support")
    exponent = len(positive).bit_length() - 1
    require(len(positive) == 2**exponent, "Expected a power-of-two support size")
    return exponent


def table_metrics(counts, row_keys):
    total = sum(counts.values())
    row_sums = {x: sum(counts[x, v] for v in WORDS) for x in row_keys}
    col_sums = {v: sum(counts[x, v] for x in row_keys) for v in WORDS}
    information = (
        uniform_entropy(row_sums.values())
        + uniform_entropy(col_sums.values())
        - uniform_entropy(counts.values())
    )
    independent = all(
        total * counts[x, v] == row_sums[x] * col_sums[v]
        for x, v in product(row_keys, WORDS)
    )
    require(independent == (information == 0), "Factorization and entropy disagree")
    return information, sum(mass > 0 for mass in row_sums.values())


def classify(a, b, accepted):
    if len(accepted) == 2:
        return "whole acceptance set"
    if b == ZERO:
        return "pure setting command" if a == COMMAND_FORM else "other pure setting"
    if a == ZERO:
        return "pure packet"
    return "mixed with setting command" if a == COMMAND_FORM else "other mixed"


def main():
    summary = Counter()
    for a, b in product(WORDS, repeat=2):
        if a == b == ZERO:
            continue
        for accepted in ACCEPTANCE:
            raw = Counter()
            command = Counter()
            for r, v in product(WORDS, repeat=2):
                if (parity(a, r) ^ parity(b, v)) in accepted:
                    raw[r, v] += 1
                    command[r[0], v] += 1
            n = raw.total()
            full_information, setting_support = table_metrics(raw, WORDS)
            command_information, command_support = table_metrics(command, COMMANDS)
            per_v = {
                sum(command[c, v] > 0 for c in COMMANDS)
                for v in WORDS
                if any(command[c, v] for c in COMMANDS)
            }
            require(len(per_v) == 1, "Expected equal command counts per compatible V")
            if a == b == COMMAND_FORM and accepted == (0,):
                require(all(c == v[0] for c, v in command), "V.A=C control failed")
            summary[
                classify(a, b, accepted), n, full_information, command_information,
                setting_support, command_support, next(iter(per_v))
            ] += 1

    expected = {
        ("whole acceptance set", 64, 0, 0, 8, 2, 2): 63,
        ("pure setting command", 32, 0, 0, 4, 1, 1): 2,
        ("other pure setting", 32, 0, 0, 4, 2, 2): 12,
        ("pure packet", 32, 0, 0, 8, 2, 2): 14,
        ("mixed with setting command", 32, 1, 1, 8, 2, 1): 14,
        ("other mixed", 32, 1, 0, 8, 2, 2): 84,
    }
    require(summary == expected, f"Classification mismatch: {summary}")
    columns = (
        "flag_class", "accepted_cells_of_64", "I_R_V_bits", "I_C_V_bits",
        "setting_support", "command_support", "commands_per_compatible_V",
    )
    rows = [
        dict(zip(columns, key, strict=True), tests=count)
        for key, count in sorted(summary.items())
    ]
    print(json.dumps({"status": "PASS", "nonzero_form_tests": summary.total(), "rows": rows},
                     indent=2))


if __name__ == "__main__":
    main()
