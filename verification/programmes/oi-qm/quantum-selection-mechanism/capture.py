"""Small deterministic falsification checks. No dependency outside Python 3."""
from math import sin, cos, pi, sqrt, hypot
import json

if not __debug__:
    raise RuntimeError("Checks require assertions")


def grid(n):
    return [(i + 0.5) / n for i in range(n)]


def observation(angle, m, bins):
    # Direct trajectory bisection. No integration of (1).
    rate = 4.3
    launch = 0.625
    h = 0.5/m

    def offset(x, t):
        travel = (sin(angle + rate*t) - sin(angle))/rate
        return ((x + travel + h) % (2*h)) - h

    count = [0] * (2*bins)
    samples = 4096
    for z in grid(samples):
        lo, hi = 0.0, h
        for _ in range(43):
            mid = (lo+hi)/2
            if abs(offset(2*h*z, launch+mid)) > mid:
                lo = mid
            else:
                hi = mid
        assert abs(abs(offset(2*h*z, launch+hi))-hi) < 1.e-10
        side = int(offset(2*h*z, launch+hi) > 0)
        count[side*bins+min(bins-1, int(hi*bins/h))] += 1
    assert sum(count) == samples
    predicted = []
    for side in (-1, 1):
        for i in range(bins):
            a = angle + rate*(launch+h*i/bins)
            b = angle + rate*(launch+h*(i+1)/bins)
            predicted.append((h/bins - side*(sin(b)-sin(a))/rate)/(2*h))
    # Each side/time bin has a single interval preimage on the folded circle.
    # A midpoint count on an arc differs from arc length by ≤ 1/samples.
    error = max(abs(y/samples-p) for y, p in zip(count, predicted))
    assert error <= 1/samples + 1.e-10
    return [y/samples for y in count], error


def trajectories():
    worst = 0
    parity = 0
    for m in (1, 3, 10):
        data = []
        for j in range(4):
            v, e = observation((2*j+1)*pi/4, m, 8)
            data.append(v)
            worst = max(worst, e)
        tv = sum(abs(x-y+z-w) for x, y, z, w in zip(*data))/4
        assert tv <= 16/4096 + 1.e-10
        parity = max(tv, parity)
    return dict(paths=12*4096, max_bin_error=round(worst, 8),
                max_histogram_parity_tv=round(parity, 8))


def stations(m, n, rate=4.3):
    # Midpoint quadrature is illustrative. Only the inequality in the paper
    # supplies a rigorous lower bound for the continuous station experiment.
    h, b = 0.5/m, 0.5/n
    loss = m/(2*n)+0.5*rate**2*(h/2+b)**2

    def score(k):
        total = 0
        for i in grid(k):
            for j in grid(k):
                r = hypot(i*h, j*b)
                total += i*h/r*cos(rate*(r-h/2))
        return 0.5+sqrt(2)/4*total/(k*k)
    p1, p2 = score(128), score(256)
    assert abs(p2-p1) < 0.0002
    assert 0.5+sqrt(2)/4*(1-loss) <= p2 <= 0.5+sqrt(2)/4
    return dict(rows=n, lines=m, score_floor=round(0.5+sqrt(2)/4*(1-loss), 7),
                midpoint=[round(p1, 7), round(p2, 7)])


def change_rate():
    out = []
    for lam in [1, 0.8, 0.5, 0.2, 0.1]:
        # Horizontal-component queries on the four physical directions.
        def mean(t):
            return cos(t)/hypot(cos(t), lam*sin(t))
        total = 0
        for j in range(4):
            theta = (2*j+1)*pi/4
            sign1 = 1 if cos(theta) > 0 else -1
            sign2 = 1 if sin(theta) > 0 else -1
            total += (2+sign1*mean(theta)-sign2*mean(theta+pi/2))/16
        assert abs(total-0.5-0.5/hypot(1, lam)) < 1.e-12
        out.append((lam, round(total, 8)))
    return out


def near_right_angle():
    # A lower witness scaling quadratically and a control at a right angle.
    q = 0.5+sqrt(2)/4
    out = []
    for a in (1/64, 1/128, 1/256, 1/512, 1/1024):
        def h(s):
            return s+a*sin(4*s)

        def prob(b):
            d = h(b)-h(0)
            dp = h(pi/4+b)-h(pi/4)
            return 0.5+(cos(d/2)+sin(dp/2))/4
        assert abs(prob(pi/2)-q) < 1.e-13
        p = prob(pi/2-8*a)
        assert 2*a*a < p-q < 32*a*a
        out.append((a, round((p-q)/(a*a), 7)))
    return out


def main():
    report = dict(trajectories=trajectories(),
                  arrays=[stations(m, m*m) for m in (4, 16, 64)],
                  phase_warp=change_rate(), excess_per_square=near_right_angle())
    print(json.dumps(report, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
