"""Exact finite checks for the two frozen C4/F3 preparations and cuts."""

import json
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product


TRITS = range(3)
PERIOD = 12


def step(state):
    past, current = state[:4], state[4:]
    return current + tuple(
        (current[(site - 1) % 4] + current[(site + 1) % 4] - past[site]) % 3
        for site in range(4)
    )


def site_zero_rows(state):
    q, p1, b, p3, a, c1, d, c3 = state
    past_sum, current_sum = p1 + p3, c1 + c3
    rows = (
        a, current_sum - q, a + 2 * d - past_sum, 2 * q + b - current_sum,
        past_sum - d, b, d, current_sum - b, 2 * a + d - past_sum,
        q + 2 * b - current_sum, past_sum - a, q,
    )
    return tuple(value % 3 for value in rows)


def original_histories():
    histories = {}
    slice_orders = [0] * PERIOD
    for state in product(TRITS, repeat=8):
        advanced = state
        reads = []
        for tick in range(PERIOD):
            slice_orders[tick] += advanced == state
            reads.append(advanced[4])
            advanced = step(advanced)
        assert advanced == state
        assert tuple(reads) == site_zero_rows(state)
        histories[state] = tuple(reads)
    assert all(count < len(histories) for count in slice_orders[1:])
    return histories


def histogram(states, histories):
    time_bins = [Counter() for _ in range(PERIOD)]
    for state in states:
        for tick, read in enumerate(histories[state]):
            time_bins[tick][read] += 1
    return tuple(
        tuple(Fraction(bins[read], len(states)) for read in TRITS)
        for bins in time_bins
    )


def original_signatures(histories):
    past_slices = list(product(TRITS, repeat=4))
    signatures = set()
    for current in past_slices:
        unshifted = histogram([past + current for past in past_slices], histories)
        deterministic = {0: current[0], 6: current[2]}
        for tick, time_bins in enumerate(unshifted):
            if tick in deterministic:
                assert time_bins == tuple(Fraction(read == deterministic[tick])
                                          for read in TRITS)
            else:
                assert time_bins == (Fraction(1, 3),) * 3
        signatures.update(unshifted[tick:] + unshifted[:tick] for tick in range(PERIOD))
    assert len(signatures) == 54
    for signature in signatures:
        for first_tick, first_bins in enumerate(signature):
            for gap in range(1, PERIOD):
                if gap != 6:
                    assert max(first_bins) + max(signature[(first_tick+gap) % PERIOD]) <= Fraction(4, 3)
    return signatures


def basis_mod_3(rows):
    pivots = {}
    for row in rows:
        row = [entry % 3 for entry in row]
        for column, pivot in sorted(pivots.items()):
            if row[column]:
                row = [(left - row[column]*right) % 3 for left, right in zip(row, pivot)]
        if any(row):
            column = next(index for index, value in enumerate(row) if value)
            pivots[column] = [(entry*row[column]) % 3 for entry in row]
    return list(pivots.values())


def bracket(left, right):
    return sum(left[i]*right[i+4] - left[i+4]*right[i] for i in range(4)) % 3


def sharp_dimensions(states):
    base = states[0]
    direction = basis_mod_3([left - right for left, right in zip(state, base)]
                            for state in states)
    direction_rank = len(basis_mod_3([bracket(left, right) for right in direction]
                                    for left in direction))
    # The annihilator's radical has the same dimension as the direction's radical.
    return 8 - len(direction), 8 - 2*len(direction) + direction_rank


def stock_states(stock, alternative):
    for p1, p3, c1, c3 in product(TRITS, repeat=4):
        if stock == "control":
            ready = c1 == c3 == 0
        else:
            ready = (p1 + p3) % 3 == 0 and c1 == c3
        if ready:
            for q, b in product(TRITS, repeat=2):
                yield q, p1, b, p3, alternative, c1, 0, c3


def odd_read(state):
    return tuple(state[index] for index in (1, 3, 5, 7))


def probe_is_blank_and_stock_ready(state, stock):
    p1, p3, c1, c3 = odd_read(state)
    if stock == "control":
        return state[6] == c1 == c3 == 0
    return state[6] == (p1 + p3) % 3 == 0 and c1 == c3


def verify_affine_trace(start, first, second):
    q, p1, b, p3, a, c1, _, c3 = start
    previous_sum, current_sum = (p1 + p3) % 3, (c1 + c3) % 3
    report = (2*a - previous_sum) % 3
    assert first == (a, c1, 0, c3, (current_sum-q) % 3, (a-p1) % 3,
                     (current_sum-b) % 3, (a-p3) % 3)
    assert second[:4] == first[4:]
    assert second[4:] == ((a-previous_sum) % 3, (2*current_sum-c1-q-b) % 3,
                          report, (2*current_sum-c3-q-b) % 3)
    assert (current_sum-second[2]) % 3 == b
    assert (second[5]+second[7]-b) % 3 == q


def verify_candidates(stock, histories, originals):
    first_branches = defaultdict(lambda: defaultdict(list))
    final_branches = defaultdict(lambda: defaultdict(list))
    unfiltered = Counter()
    first_ready_counts, second_ready_counts = [], []

    for alternative in TRITS:
        start = list(stock_states(stock, alternative))
        first = [step(state) for state in start]
        second = [step(state) for state in first]
        assert len(start) == len(set(start)) == 81
        if stock == "comparison" and alternative == 0:
            assert set(second) == set(start)
        first_ready_counts.append(sum(probe_is_blank_and_stock_ready(state, stock) for state in first))
        second_ready_counts.append(sum(probe_is_blank_and_stock_ready(state, stock) for state in second))

        for tick, states in enumerate((start, first, second)):
            signature = histogram(states, histories)
            assert signature[-tick % PERIOD][alternative] == 1
            assert sharp_dimensions(states) == (4, 0)
            assert (signature in originals) == (stock == "control")
            if stock == "comparison":
                assert signature[4-tick][0] + signature[6-tick][0] == 2
            unfiltered[tick] += 1

        for initial, cut_1, cut_2 in zip(start, first, second):
            verify_affine_trace(initial, cut_1, cut_2)
            history = odd_read(cut_1)
            final_read = odd_read(cut_2) + (cut_2[2], cut_2[6])
            first_branches[history][alternative].append(cut_1)
            final_branches[(history, final_read)][alternative].append(cut_2)

    expected_alternatives = 3 if stock == "control" else 1
    assert len(first_branches) == 27 // expected_alternatives
    for history, by_alternative in first_branches.items():
        report = (history[2] + history[3]) % 3
        assert len(by_alternative) == expected_alternatives
        for alternative, states in by_alternative.items():
            assert len(states) == 9
            if stock == "comparison":
                assert report == 2*alternative % 3
            for tick, cut_states in ((1, states), (2, [step(state) for state in states])):
                signature = histogram(cut_states, histories)
                assert signature[-tick % PERIOD][alternative] == 1
                assert signature[6-tick][0] + signature[8-tick][report] == 2
                assert sharp_dimensions(cut_states) == (6, 4)
        states = [state for batch in by_alternative.values() for state in batch]
        assert sharp_dimensions(states) == ((5, 4) if stock == "control" else (6, 4))

    assert len(final_branches) == 243 // expected_alternatives
    for (history, final_read), by_alternative in final_branches.items():
        report = (history[2] + history[3]) % 3
        assert (final_read[0] + final_read[1]) % 3 == final_read[-1] == report
        assert by_alternative.keys() == first_branches[history].keys()
        for alternative, states in by_alternative.items():
            assert len(states) == 1
            signature = histogram(states, histories)
            assert signature[10][alternative] == 1
            assert signature[4][0] + signature[6][report] == 2
            assert sharp_dimensions(states) == (8, 8)
        states = [state for batch in by_alternative.values() for state in batch]
        assert sharp_dimensions(states) == ((7, 6) if stock == "control" else (8, 8))

    assert first_ready_counts == [3, 3, 3]
    assert second_ready_counts == ([9, 9, 9] if stock == "control" else [81, 0, 0])
    return {
        "unfiltered_laws_by_cut": [unfiltered[tick] for tick in range(3)],
        "positive_first_histories": len(first_branches),
        "positive_complete_histories": len(final_branches),
        "surviving_alternatives_per_history": expected_alternatives,
        "first_cut_ready_stock_and_blank_probe_counts_by_input": first_ready_counts,
        "second_cut_ready_stock_and_blank_probe_counts_by_input": second_ready_counts,
    }


def main():
    histories = original_histories()
    originals = original_signatures(histories)
    print(json.dumps({
        "phase_points": len(histories),
        "original_prepared_transports": 81*PERIOD,
        "distinct_original_signatures": len(originals),
        "stocks": {stock: verify_candidates(stock, histories, originals)
                   for stock in ("control", "comparison")},
    }, indent=2))


if __name__ == "__main__":
    main()
