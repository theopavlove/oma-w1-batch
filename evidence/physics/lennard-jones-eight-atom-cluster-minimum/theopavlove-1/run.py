"""Certified enclosure of the eight-atom Lennard-Jones minimum E_8^*.

Exact rational arithmetic only: no floating point enters either endpoint.

Upper end: an explicit configuration x* with rational coordinates (literal, 12
decimal places) whose energy V(x*) is computed exactly with fractions.Fraction
and then rounded outward to 13 decimal places by exact integer arithmetic.

Lower end: the elementary pairwise bound.  With t = r^-6 > 0 every pair obeys
    4 (t^2 - t) = 4 (t - 1/2)^2 - 1 >= -1,
and there are C(8,2) = 28 pairs, so V >= -28 for every configuration, distinct
or not.  Hence E_8^* >= -28.

No search runs here: the configuration is a literal.  Runtime about one second,
standard library only.
"""
import itertools
import json
from fractions import Fraction

# The known C_s minimiser, relaxed to a local minimum to ~1e-13 and rounded to
# 12 decimal places.  Rationals, so the energy below is exact.
COORDS = [
    ("-0.607932141263", "-0.356582838986", "0.965737237381"),
    ("-0.783246975688", "0.516791212143", "0.246559023030"),
    ("-1.056101015414", "0.096979619213", "-0.747324551073"),
    ("-0.497175613021", "0.698257390316", "1.306823527029"),
    ("-1.399290239968", "-0.415201959966", "0.185699434034"),
    ("0.243164954969", "0.255360669728", "0.583762421858"),
    ("-1.514172826447", "0.288388194367", "1.052259323526"),
    ("-0.312322942259", "-0.435630496556", "-0.104080263739"),
]
DP = 13          # decimal places of the outward-rounded upper end
LO = -28         # 4 (t^2 - t) >= -1 for every t > 0, times C(8, 2) pairs


def energy(x):
    """V(x) = 4 * sum_{i<j} (r_ij^-12 - r_ij^-6), exactly, for rational x."""
    total = Fraction(0)
    for i, j in itertools.combinations(range(len(x)), 2):
        r2 = sum((x[i][k] - x[j][k]) ** 2 for k in range(3))
        if r2 == 0:
            raise SystemExit("coincident points: the pair energy is infinite")
        total += r2 ** -6 - r2 ** -3
    return 4 * total


def ceil_scaled(q, dp):
    """Smallest integer c with c / 10^dp >= q, for an exact Fraction q."""
    return -((-q.numerator * 10 ** dp) // q.denominator)


def dec_str(c, dp):
    """Exact decimal string of the rational c / 10^dp."""
    sign = "-" if c < 0 else ""
    whole, frac = divmod(abs(c), 10 ** dp)
    return "%s%d.%0*d" % (sign, whole, dp, frac)


def main():
    x = [[Fraction(c) for c in row] for row in COORDS]
    v = energy(x)
    hi_scaled = ceil_scaled(v, DP)
    hi = Fraction(hi_scaled, 10 ** DP)

    # the enclosure really does enclose, and the configuration is admissible
    assert len({tuple(p) for p in x}) == 8, "the eight points must be distinct"
    assert Fraction(LO) <= v <= hi, "enclosure failed"

    dists = []
    for i, j in itertools.combinations(range(len(x)), 2):
        r2 = sum((x[i][k] - x[j][k]) ** 2 for k in range(3))
        dists.append(float(r2) ** 0.5)

    print("configuration: 8 rational points, 12 decimal places (distinct: yes)")
    print("pair distances: min %.9f  max %.9f" % (min(dists), max(dists)))
    print("exact energy V(x*) = %.17f   (as a fraction: %s...)" % (float(v), str(v.numerator)[:6]))
    print("upper end  %s  = V(x*) rounded outward to %d dp" % (dec_str(hi_scaled, DP), DP))
    print("lower end  %d  (elementary pairwise bound: 4(t^2 - t) >= -1, 28 pairs)" % LO)
    print("so  %d <= E_8^* <= %s" % (LO, dec_str(hi_scaled, DP)))
    print("the lower end is the elementary bound only: this is NOT a proof of")
    print("global optimality, and it does not reach the contract's progress bar")
    print("(a lower end above -19.8215).  See README.md.")
    print(json.dumps({"interval": [str(LO), dec_str(hi_scaled, DP)]}))


main()
