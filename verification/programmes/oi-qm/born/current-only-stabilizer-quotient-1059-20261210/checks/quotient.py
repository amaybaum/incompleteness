#!/usr/bin/env python3
"""Exact one-time marginal certificate for the frozen C4/F3 fixture."""

import json
from collections import Counter
from fractions import Fraction
from itertools import product


PERIOD = 12
ALPHABET = 3
SITES = 4
WIDTH = PERIOD * ALPHABET


def advance(state):
    previous, current = state[:SITES], state[SITES:]
    next_slice = tuple(
        (current[(j - 1) % SITES] + current[(j + 1) % SITES] - previous[j]) % ALPHABET
        for j in range(SITES)
    )
    return current + next_slice


def history(state):
    label = []
    evolved = state
    for _ in range(PERIOD):
        label.append(evolved[SITES])
        evolved = advance(evolved)
    assert evolved == state
    return tuple(label)


def shift(label, steps=1):
    return label[steps:] + label[:steps]


def signature(label):
    return tuple(int(value == outcome) for value in label for outcome in range(ALPHABET))


class ExactSpan:
    def __init__(self):
        self.rows = {}

    def remainder(self, vector):
        row = [Fraction(value) for value in vector]
        assert len(row) == WIDTH
        for pivot in sorted(self.rows):
            coefficient = row[pivot]
            if coefficient:
                for column in range(pivot, WIDTH):
                    row[column] -= coefficient * self.rows[pivot][column]
        return row

    def contains(self, vector):
        return not any(self.remainder(vector))

    def add(self, vector):
        row = self.remainder(vector)
        for pivot, value in enumerate(row):
            if value:
                self.rows[pivot] = [entry / value for entry in row]
                return True
        return False

    @property
    def rank(self):
        return len(self.rows)


def certificate():
    slices = list(product(range(ALPHABET), repeat=SITES))
    states = (previous + current for previous in slices for current in slices)
    labels = {state: history(state) for state in states}
    realized = sorted(set(labels.values()))
    signatures = {label: signature(label) for label in realized}

    quotient = ExactSpan()
    basis_laws = []
    occurrence = {}
    positive_incidence_count = 0
    for step in range(PERIOD):
        for current in slices:
            counts = [0] * WIDTH
            atoms = Counter(shift(labels[previous + current], step) for previous in slices)
            assert sum(atoms.values()) == len(slices)
            for label, multiplicity in atoms.items():
                for time, value in enumerate(label):
                    counts[ALPHABET * time + value] += multiplicity
                occurrence.setdefault(label, (step, current, multiplicity))
            assert all(sum(counts[i:i + ALPHABET]) == len(slices) for i in range(0, WIDTH, ALPHABET))
            if quotient.add(counts):
                basis_laws.append({"step": step, "current": current})
            positive_incidence_count += len(atoms)

    in_quotient = {label: quotient.contains(vector) for label, vector in signatures.items()}
    bad_atoms = sorted(label for label in occurrence if not in_quotient[label])
    failure_witness = None
    if bad_atoms:
        label = bad_atoms[0]
        step, current, multiplicity = occurrence[label]
        failure_witness = {
            "step": step, "current": current, "label": label, "atom_count": multiplicity,
            "nonzero_signature_remainder": [str(value) for value in quotient.remainder(signatures[label])],
        }

    line_span = ExactSpan()
    basis_labels = []
    selected = {label for label in realized if in_quotient[label]}
    for label in sorted(selected):
        if line_span.add(signatures[label]):
            basis_labels.append(label)
    for label in realized:
        shifted = shift(label)
        assert shifted in signatures
        assert in_quotient[label] == in_quotient[shifted]
    assert all(labels[advance(state)] == shift(label) for state, label in labels.items())

    point_law_span = ExactSpan()
    if selected == set(realized):
        point_law_rank = line_span.rank
    else:
        for vector in signatures.values():
            point_law_span.add(vector)
        point_law_rank = point_law_span.rank

    fixed_rest = [label for state, label in labels.items()
                  if all(state[j] == 0 for j in range(2 * SITES) if j not in (1, 5))]
    assert len(fixed_rest) == ALPHABET**2
    assert {(label[0], label[-1]) for label in fixed_rest} == {(0, 0)}
    assert {(label[0], label[-1]) for state, label in labels.items()
            if state[SITES:] == (0, 0, 0, 0)} == {(0, p0) for p0 in range(ALPHABET)}

    read_rows = [tuple(labels[tuple(int(i == j) for i in range(2 * SITES))][time]
                       for j in range(2 * SITES)) for time in range(PERIOD)]
    return {
        "schema": "current-only-stabilizer-quotient-v1",
        "fixture": {
            "cycle_sites": SITES, "field_order": ALPHABET, "read_site": 0,
            "period": PERIOD, "state_count": len(labels), "law_points": len(slices),
            "transported_law_count": PERIOD * len(slices), "histogram_width": WIDTH,
        },
        "site0_read_rows_in_previous_current_order": read_rows,
        "realized_labels": len(realized),
        "realized_label_fibre_sizes": sorted(set(Counter(labels.values()).values())),
        "marginal_quotient": {"rank": quotient.rank, "basis_laws": basis_laws},
        "conditioning": {
            "positive_law_atom_incidences": positive_incidence_count,
            "tested_distinct_positive_atoms": len(occurrence),
            "closure_modulo_unreadables": not bad_atoms, "failure_witness": failure_witness,
        },
        "record_lines": {
            "nonzero_count": len(selected), "span_rank": line_span.rank,
            "spans_quotient": line_span.rank == quotient.rank,
            "direct_sum": line_span.rank == len(selected),
            "shift_permutes_nonzero_lines": True, "basis_labels": basis_labels,
        },
        "controls": {
            "point_law_conditioning_closed": True,
            "point_law_marginal_rank": point_law_rank,
            "fixed_rest_free_site": 1,
            "fixed_rest_site0_read_pair_at_0_11": [0, 0],
            "fixed_current_site0_time11_outcomes_when_current_zero": list(range(ALPHABET)),
        },
    }


if __name__ == "__main__":
    print(json.dumps(certificate(), indent=2))
