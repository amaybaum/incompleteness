#!/usr/bin/env python3
"""Exact SM-KOIDE-E-INVARIANTS-NEXT controls. Only C5 uses floating point."""

from dataclasses import dataclass
from fractions import Fraction
from itertools import combinations, permutations
from math import acos, isqrt, prod, sqrt
import json
import random


Q = Fraction
PERMUTATIONS = tuple(permutations(range(3)))


@dataclass(frozen=True)
class Quadratic:
    """a + b sqrt(3), used to retain signed Vieta identities in C1."""

    a: Q = Q(0)
    b: Q = Q(0)

    def __add__(self, other):
        return Quadratic(self.a + other.a, self.b + other.b)

    def __sub__(self, other):
        return Quadratic(self.a - other.a, self.b - other.b)

    def __mul__(self, other):
        return Quadratic(self.a * other.a + 3 * self.b * other.b,
                         self.a * other.b + self.b * other.a)


ZERO = Quadratic()
ONE = Quadratic(Q(1))


@dataclass(frozen=True)
class Polynomial:
    """Small exact coefficient tuples, in ascending degree."""

    coefficients: tuple

    @classmethod
    def of(cls, *coefficients):
        terms = [Q(term) for term in coefficients]
        while len(terms) > 1 and terms[-1] == 0:
            terms.pop()
        return cls(tuple(terms))

    def __add__(self, other):
        if not isinstance(other, Polynomial):
            other = Polynomial.of(other)
        coefficients = list(self.coefficients)
        coefficients.extend([Q(0)] * max(0, len(other.coefficients) - len(coefficients)))
        for index, value in enumerate(other.coefficients):
            coefficients[index] += value
        return Polynomial.of(*coefficients)

    __radd__ = __add__

    def __sub__(self, other):
        return self + other * -1

    def __mul__(self, other):
        if not isinstance(other, Polynomial):
            other = Polynomial.of(other)
        product = [Q(0)] * (len(self.coefficients) + len(other.coefficients) - 1)
        for i, left in enumerate(self.coefficients):
            for j, right in enumerate(other.coefficients):
                product[i + j] += left * right
        return Polynomial.of(*product)

    __rmul__ = __mul__

    def __pow__(self, power):
        product = Polynomial.of(1)
        for _ in range(power):
            product *= self
        return product

    def evaluate(self, value):
        result = Q(0)
        for coefficient in reversed(self.coefficients):
            result = result * value + coefficient
        return result


def circle(t):
    return (1 - t * t) / (1 + t * t), 2 * t / (1 + t * t)


def orbit_squares(values):
    """Return orbit A squared and c3 squared without square roots."""
    mu = sum(values) / 3
    differences = tuple(x - mu for x in values)
    radius_squared = Q(2, 3) * sum(x * x for x in differences)
    assert mu > 0 and radius_squared > 0
    cosine_squared = (4 * prod(differences)) ** 2 / radius_squared ** 3
    return radius_squared / mu ** 2, cosine_squared


def c1_identities():
    # Rational circle points with both signs of the sine, no float comparison.
    points = [circle(Q(i, 11)) for i in range(-13, 14)]
    scale, amplitude = Q(7, 3), Q(5, 6)
    passes = []
    for cosine, sine in points:
        v0 = Quadratic(scale * (1 + amplitude * cosine))
        v1 = Quadratic(scale * (1 - amplitude * cosine / 2), -scale * amplitude * sine / 2)
        v2 = Quadratic(scale * (1 - amplitude * cosine / 2), scale * amplitude * sine / 2)
        values = (v0, v1, v2)
        c3 = 4 * cosine ** 3 - 3 * cosine
        s3 = 3 * sine - 4 * sine ** 3
        checks = (
            sum(values, ZERO) == Quadratic(3 * scale),
            sum((v * v for v in values), ZERO) == Quadratic(3 * scale ** 2 * (2 + amplitude ** 2) / 2),
            prod(values, start=ONE) == Quadratic(scale ** 3 * (4 - 3 * amplitude ** 2 + amplitude ** 3 * c3) / 4),
            prod((a - b for a, b in combinations(values, 2)), start=ONE)
            == Quadratic(Q(0), -3 * scale ** 3 * amplitude ** 3 * s3 / 4),
        )
        passes.append(all(checks))
    return {"pass": all(passes), "points": len(points), "identity_checks_per_point": 4}


def permute(values, permutation):
    return tuple(values[i] for i in permutation)


def reynolds(mapper, *operands):
    total = [Q(0)] * 3
    for permutation in PERMUTATIONS:
        transformed = mapper(*(permute(v, permutation) for v in operands))
        for output_index, input_index in enumerate(permutation):
            total[input_index] += transformed[output_index]
    return tuple(x / len(PERMUTATIONS) for x in total)


def stabilizer(*values):
    return {permutation for permutation in PERMUTATIONS
            if all(permute(v, permutation) == v for v in values)}


def c2_stabilizer():
    generator = random.Random(1293)
    coefficients = [[generator.randint(-2, 2) for _ in range(10)] for _ in range(3)]

    def base(values):
        x, y, z = values
        terms = (1, x, y, z, x * x, y * y, z * z, x * y, x * z, y * z)
        return tuple(64 + sum(c * t for c, t in zip(row, terms)) for row in coefficients)

    axis = (Q(2), Q(-1), Q(-1))
    generic = (Q(1, 97), Q(2, 97), Q(-3, 97))
    symmetric_axis = reynolds(base, axis)
    symmetric_generic = reynolds(base, generic)
    breaking = (axis[0] + 8, axis[1] + 8, axis[2] + 9)
    axis_result = orbit_squares(symmetric_axis)[1]
    generic_result = orbit_squares(symmetric_generic)[1]
    breaking_result = orbit_squares(breaking)[1]
    inclusion = stabilizer(axis) <= stabilizer(symmetric_axis)
    covariance = all(reynolds(base, permute(generic, p)) == permute(symmetric_generic, p)
                     for p in PERMUTATIONS)
    return {"pass": inclusion and covariance and axis_result == 1 and generic_result != 1
            and breaking_result != 1,
            "seed": 1293, "covariance": covariance,
            "cos_squared_axis": str(axis_result), "cos_squared_generic": str(generic_result),
            "cos_squared_symmetry_breaking": str(breaking_result)}


def c3_selection():
    # At fixed radius r=1 use f(c)=third*c+sixth*c^2.
    quartic_coefficients = Polynomial.of(0, 2, 0)
    flat_coefficients = Polynomial.of(0, 0, 0)
    quartic_slope = quartic_coefficients.coefficients[1]
    sextic_candidates = []
    for third in (Q(1), Q(-1)):
        sixth = Q(1)
        candidate = -third / (2 * sixth)
        derivative = third + 2 * sixth * candidate
        sextic_candidates.append((candidate, derivative, 2 * sixth))
    passed = (quartic_slope != 0 and flat_coefficients == Polynomial.of(0)
              and len({row[0] for row in sextic_candidates}) == 2
              and all(-1 < c < 1 and slope == 0 and curvature > 0
                      for c, slope, curvature in sextic_candidates))
    return {"pass": passed, "quartic_angular_slope": str(quartic_slope),
            "flat_quartic": "no isolated direction at fixed radius",
            "sextic_stationary_cosines": [str(row[0]) for row in sextic_candidates]}


def leading_sine_squared(numerator, radius_squared):
    # The denominator has a positive constant at the Z2 reference point.
    denominator = radius_squared.evaluate(Q(0)) ** 3
    assert denominator > 0
    for degree, coefficient in enumerate(numerator.coefficients):
        if coefficient != 0:
            assert coefficient > 0 and degree % 2 == 0
            return {"sine_order": degree // 2,
                    "squared_leading_coefficient": str(coefficient / denominator)}
    return {"sine_order": None, "squared_leading_coefficient": "0"}


def real_response(x, y):
    sine_numerator = 3 * x ** 2 * y - y ** 3
    radius_squared = x ** 2 + y ** 2
    return leading_sine_squared(sine_numerator ** 2, radius_squared)


def evaluated_response(numerator, radius_squared):
    response = leading_sine_squared(numerator, radius_squared)
    probes = {}
    for amplitude in (Q(1, 8), Q(1, 16)):
        value = numerator.evaluate(amplitude) / radius_squared.evaluate(amplitude) ** 3
        assert 0 <= value <= 1
        probes[str(amplitude)] = str(value)
    return dict(response, sine_squared_at_rational_amplitudes=probes)


def hermitian_response(a, b, g):
    """Spectrum of the fixed P23-even Hermitian perturbation, via Vieta.

    H0=diag(6,3,3). W01=W02=a+i*b, W12=-2*a and Wjj=0.
    In the symmetric/antisymmetric doublet basis the coupling magnitude
    squared is 2*(a*a+b*b)*g*g and the odd eigenvalue is 3+2*a*g.
    No floating-point eigenvalue ordering or diagonalization is used.
    """
    first = Polynomial.of(6)
    even = Polynomial.of(3) - 2 * a * g
    odd = 3 + 2 * a * g
    coupling_square = 2 * (a * a + b * b) * g ** 2
    even_determinant = first * even - coupling_square
    e1 = first + even + odd
    e2 = even_determinant + odd * (first + even)
    e3 = even_determinant * odd
    mu = Q(1, 3) * e1
    radius_squared = Q(2, 3) * (e1 ** 2 - 2 * e2 - 3 * mu ** 2)
    cosine_numerator = 4 * (e3 - mu * e2 + mu ** 2 * e1 - mu ** 3)
    sine_square_numerator = radius_squared ** 3 - cosine_numerator ** 2
    return sine_square_numerator, radius_squared


def node3_and_c4():
    g = Polynomial.of(0, 1)
    origin_x, zero = Polynomial.of(2), Polynomial.of(0)
    cosine, sine = circle(Q(1, 2))  # (3/5, 4/5), fixed orientation off the x0 axis.
    axis = real_response(origin_x + g, zero)
    deliberately_breaking = real_response(origin_x, g)
    passed = (axis["sine_order"] is None and deliberately_breaking["sine_order"] == 1
              and deliberately_breaking["squared_leading_coefficient"] == "9/4")

    real_cases = {
        "i_collinear_real_E": (origin_x + g, zero),
        "i_prime_off_axis_real_E": (origin_x + cosine * g, sine * g),
        "ii_two_E_linear": (origin_x + (1 + cosine) * g, sine * g),
        "ii_two_E_wedge": (origin_x, 2 * sine * g ** 2),
        "iv_A2_with_Z2_background": (origin_x, 2 * g),
    }
    cases = {}
    for label, (x, y) in real_cases.items():
        cases[label] = evaluated_response((3 * x ** 2 * y - y ** 3) ** 2, x ** 2 + y ** 2)
    for label, a, b in (("iii_pure_odd_mixing", Q(0), Q(1)), ("iii_real_and_odd", cosine, sine)):
        numerator, radius_squared = hermitian_response(a, b, g)
        cases[label] = evaluated_response(numerator, radius_squared)
    return {"pass": passed, "symmetric_known_answer": axis,
            "breaking_known_answer": deliberately_breaking}, cases


def c5_retrodiction():
    # Empirical input confined to C5. Order tau, e, mu selects the frozen branch.
    def reduce(tau_mass):
        values = tuple(sqrt(m) for m in (tau_mass, 0.51099895, 105.6583755))
        mu = sum(values) / 3
        centered = tuple(v - mu for v in values)
        radius_squared = 2 * sum(x * x for x in centered) / 3
        cosine = 4 * prod(centered) / radius_squared ** 1.5
        return {"mu_sqrt_MeV": mu, "A2": radius_squared / mu ** 2, "c3": cosine,
                "theta_radians": acos(cosine) / 3}

    center = reduce(1776.93)
    low_tau, high_tau = reduce(1776.93 - 0.09), reduce(1776.93 + 0.09)
    angle_lo = high_tau["theta_radians"]
    angle_hi = low_tau["theta_radians"]
    return {"pass": angle_lo <= 0.222225 <= angle_hi, "center": center,
            "tau_uncertainty_endpoints": {key: sorted((low_tau[key], high_tau[key])) for key in center},
            "reference_observed_angle": 0.222225}


def c6_arithmetic():
    # Rational diagonal symmetric matrix with eigenvalues 4, 1, 2.
    cosine_squared = orbit_squares((Q(4), Q(1), Q(2)))[1]
    num, den = cosine_squared.numerator, cosine_squared.denominator
    nonsquare = isqrt(num) ** 2 != num or isqrt(den) ** 2 != den
    # Symbolic rational-circle rotation. The denominator is 1+t^2,
    # t=tan(1/9), and the normalized angle is 2/9. No t is fitted or sampled.
    t = Polynomial.of(0, 1)
    c, s = Polynomial.of(1) - t ** 2, 2 * t
    divisor = Polynomial.of(1) + t ** 2
    unit = c ** 2 + s ** 2 == divisor ** 2
    triple = c ** 3 - 3 * c * s ** 2
    # The real part is also 4 cos^3(theta)-3 cos(theta), on the unit circle.
    triple_angle = triple == 4 * c ** 3 - 3 * c * divisor ** 2
    new_angle = 3 * Q(2, 9)
    return {"pass": nonsquare and den == 343 and num == 100 and unit and triple_angle
            and new_angle == Q(2, 3),
            "rational_example_primitive_minimal_polynomial_ascending": [-num, 0, den],
            "countercontrol_angle": str(new_angle), "countercontrol_value": "cos(2/3)"}


def c7_joint():
    def base(left, right):
        return (30 + 3 * left[0] + 6 * right[0], Q(30), Q(30))

    first = (Q(2), Q(-1), Q(-1))
    other_axis = (Q(-1), Q(2), Q(-1))
    same_axis = tuple(2 * value for value in first)
    other_joint = stabilizer(first, other_axis)
    same_joint = stabilizer(first, same_axis)
    other_invariant = orbit_squares(reynolds(base, first, other_axis))[1]
    same_invariant = orbit_squares(reynolds(base, first, same_axis))[1]
    return {"pass": len(other_joint) == 1 and len(same_joint) == 2 and other_invariant != 1
            and same_invariant == 1,
            "distinct_axes_joint_order": len(other_joint), "same_axis_joint_order": len(same_joint),
            "distinct_axes_cos_squared": str(other_invariant), "same_axis_cos_squared": str(same_invariant)}


def main():
    c4, cases = node3_and_c4()
    controls = {"C1": c1_identities(), "C2": c2_stabilizer(), "C3": c3_selection(), "C4": c4,
                "C5": c5_retrodiction(), "C6": c6_arithmetic(), "C7": c7_joint()}
    # Paper findings recorded in the companion result. Never inferred from P5.
    paper = {"node2_stabilizer": "closed", "node3": "closed in the stated comparisons",
             "node4": "closed conditional on P6"}
    inventory = {
        "I1": "covariant scalar",
        "I2_covariant": "covariant scalar on the triplet or at the symmetric point",
        "I2_general_M": "free input in the stated diagonalizable branch",
        "I3_compensated": "covariant convention and degenerate spectrum",
        "I4": "covariant projection",
        "I5_covariant": "covariant scalar on E",
        "I6": "unspecified in source",
        "I7": "free input at the level of the structural premises",
    }
    if not all(controls[key]["pass"] for key in ("C1", "C2", "C4")):
        requirements = "VOID"
    elif all(case["sine_order"] is not None for name, case in cases.items()
             if name != "i_collinear_real_E") and all(controls[key]["pass"] for key in ("C3", "C6")):
        requirements = "SHARP"
    else:
        requirements = "PARTIAL"

    open_items = [name for name, status in inventory.items() if status == "unspecified in source"]
    if not all(controls[key]["pass"] for key in ("C2", "C3", "C7")):
        source = "VOID"
    elif open_items:
        source = f"UNDECIDED ({', '.join(open_items)})"
    else:
        source = "FREE-INPUT"

    # Fixed covariant projections/templates. The paper audits coexistence and scope.
    fixed_set = ("I1", "I2_covariant", "I3_compensated", "I4", "I5_covariant")
    combination_screen = [list(group) for n in range(1, len(fixed_set) + 1)
                          for group in combinations(fixed_set, n)]
    if not controls["C5"]["pass"]:
        controls["C5"]["interpretation"] = "P5 retrodictions void"

    report = {"controls": controls, "node3b": cases, "paper": paper, "inventory": inventory,
              "fixed_covariant_combinations": combination_screen,
              "verdict": {"R": requirements, "S": source}}
    print(json.dumps(report, indent=2, sort_keys=True))
    all_green = all(control["pass"] for control in controls.values())
    print(f"SM-KOIDE-E-INVARIANTS R={requirements} S={source} controls={'PASS' if all_green else 'FAIL'}")
    return 0 if all_green else 1


if __name__ == "__main__":
    raise SystemExit(main())
