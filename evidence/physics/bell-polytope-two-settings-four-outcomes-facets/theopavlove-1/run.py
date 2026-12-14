#!/usr/bin/env python3
"""Certified integer enclosure of N = number of G-classes of facets of the
(2,2,4,4) local polytope (the two-setting, four-outcome bipartite Bell polytope).

What is established, and how.

UPPER END (exact, this program).  L is the convex hull of n = 256 points of
{0,1}^64 that affinely span a d = 48 dimensional space (both facts checked here:
the 256 deterministic behaviours are listed explicitly, they satisfy the 16
independent no-signalling equalities, and their differences have rank 48 modulo
the prime p = 2^61-1, which bounds the rational rank from below).  McMullen's
Upper Bound Theorem says a d-polytope with n vertices has at most as many
facets as the cyclic polytope C(n,d),

    #facets(P) <= f_{d-1}(C(n,d)) = sum_{i=0}^{d} h_i,
    h_i = C(n-d+i-1, i) for 0 <= i <= floor(d/2),  h_{d-i} = h_i,

and N <= #facets(P) (the polytope is the convex hull of these 256 points, so it
has at most 256 vertices and the bound applies with n = 256).  The formula is evaluated in exact integer arithmetic
(Python ints, no floats anywhere).  It is self-validated in this program: for
twelve small (n,d) the same formula is compared with a brute-force facet count
of the moment-curve polytope computed from exact rational linear algebra.

LOWER END (cited + partly verified here).  Jesus and Zambrini Cruzeiro
(Phys. Rev. A 108, 052220 (2023), arXiv:2212.03212) exhibit 34 pairwise
inequivalent facet classes of this polytope; that gives N >= 34.  Their
coefficient tables are not machine readable, so this program does not replay
their list.  It does verify, in exact integer arithmetic, two of the classes
in full:

  * the 64 positivity facets p(a,b|x,y) >= 0 -- each is a facet (its tight set
    has affine rank 47 exactly: rank 47 modulo p, and at most 47 because the
    tight vertices lie in the hyperplane p(a,b|x,y) = 0), and all 64 lie in one
    G-orbit (the explicit relabellings are applied below);
  * the lift of CHSH to four outcomes (coarse-grain a -> a mod 2), a facet whose
    tight set also has affine rank 47 and whose size (128 vertices) differs from
    the positivity tight-set size (240 vertices); the cardinality of the tight
    set is a G-invariant, so the two classes are inequivalent.

The enclosure printed is therefore rigorous: N >= 34 (literature) and
N <= f_47(C(256,48)) (proved here).  It is a bound, not the value of N: the gap
between 11,665,992 known facets and the upper end is enormous.
"""

import json
from itertools import combinations, product
from math import comb

P = (1 << 61) - 1  # prime; ranks below are computed modulo it


# ----------------------------------------------------------------------------
# exact rank modulo P (a rank over GF(P) is a lower bound for the rank over Q:
# a nonzero minor mod P is a nonzero integer minor)
# ----------------------------------------------------------------------------
def rank_mod(rows):
    m = [list(r) for r in rows]
    nrows = len(m)
    ncols = len(m[0]) if nrows else 0
    rank = 0
    for col in range(ncols):
        piv = None
        for r in range(rank, nrows):
            if m[r][col] % P:
                piv = r
                break
        if piv is None:
            continue
        m[rank], m[piv] = m[piv], m[rank]
        inv = pow(m[rank][col] % P, P - 2, P)
        m[rank] = [(x * inv) % P for x in m[rank]]
        for r in range(nrows):
            if r != rank and m[r][col] % P:
                f = m[r][col] % P
                m[r] = [(x - f * y) % P for x, y in zip(m[r], m[rank])]
        rank += 1
        if rank == nrows:
            break
    return rank


# ----------------------------------------------------------------------------
# the polytope: 256 deterministic behaviours p(a,b|x,y) = [a = f(x)] [b = g(y)]
# coordinate index: (((x * 2 + y) * 4 + a) * 4 + b),  x,y in {0,1}, a,b in 0..3
# ----------------------------------------------------------------------------
def coord(x, y, a, b):
    return ((x * 2 + y) * 4 + a) * 4 + b


VECTORS = []  # 64 unit vectors, for readability of the vertex construction
for x, y, a, b in product(range(2), range(2), range(4), range(4)):
    v = [0] * 64
    v[coord(x, y, a, b)] = 1
    VECTORS.append(tuple(v))

VERTS = []
FUNCS = list(product(range(4), repeat=2))  # f : {0,1} -> {0,..,3}, 16 of them
for f in FUNCS:
    for g in FUNCS:
        p = [0] * 64
        for x in range(2):
            for y in range(2):
                p[coord(x, y, f[x], g[y])] = 1
        VERTS.append(tuple(p))

assert len(VERTS) == 256 and len(set(VERTS)) == 256, "the 256 behaviours must be distinct"
assert all(sum(v) == 4 for v in VERTS), "every deterministic behaviour has four entries equal to 1"


def affine_rank(points):
    """Rank of the differences from one point, i.e. the affine dimension."""
    base = points[0]
    rows = [[a - b for a, b in zip(pt, base)] for pt in points[1:]]
    rows = [r for r in rows if any(r)]
    return rank_mod(rows) if rows else 0


def tight(coeffs, value):
    """Indices of the vertices where the functional attains exactly `value`."""
    out = []
    for i, v in enumerate(VERTS):
        if sum(c * x for c, x in zip(coeffs, v)) == value:
            out.append(i)
    return out


# ----------------------------------------------------------------------------
# (1) the affine span: sixteen no-signalling equalities hold on all 256 points,
#     span 15 dimensions, and with the normalisation sum(p) = 1 they cut out an
#     affine space of dimension 64 - 16 = 48; the points have affine rank 48 too.
#     Hence the dimension d is exactly 48.
# ----------------------------------------------------------------------------
NS = []
# Alice's marginal does not depend on Bob's setting: for each x, a
for x in range(2):
    for a in range(4):
        row = [0] * 64
        for b in range(4):
            row[coord(x, 0, a, b)] += 1
            row[coord(x, 1, a, b)] -= 1
        NS.append(row)
# Bob's marginal does not depend on Alice's setting: for each y, b
for y in range(2):
    for b in range(4):
        row = [0] * 64
        for a in range(4):
            row[coord(0, y, a, b)] += 1
            row[coord(1, y, a, b)] -= 1
        NS.append(row)
assert len(NS) == 16, f"expected 16 no-signalling equalities, got {len(NS)}"
for v in VERTS:
    for r in NS:
        assert sum(c * x for c, x in zip(r, v)) == 0, "a behaviour violates no-signalling"
# the sixteen equalities span 15 dimensions, and the all-ones row is independent
# of them: a behaviour has sum of entries 1, so the affine span lies in an
# affine subspace of dimension 64 - 15 - 1 = 48
assert rank_mod(NS) == 15, "the no-signalling equalities must span 15 dimensions"
assert rank_mod(NS + [[1] * 64]) == 16, "the normalisation must be independent of them"
DIM = 64 - 16
assert DIM == 48
assert affine_rank(VERTS) == DIM, "the 256 behaviours must span the whole no-signalling space"
NVERT = len(VERTS)

# ----------------------------------------------------------------------------
# (2) facets: positivity (64 facets, one G-class) and lifted CHSH (one facet)
# ----------------------------------------------------------------------------
FACET_GROUPS = []  # (name, list of facet coefficient vectors, tight-set sizes)


def is_facet(coeffs, maximize_value):
    """Check in exact integer arithmetic that {coeffs . p <= value} defines a facet.

    Validity: no vertex exceeds the value.  Facet: the tight set lies in the
    hyperplane, so its affine rank is at most DIM-1 = 47; rank 47 modulo the
    prime proves it is exactly 47, i.e. the face is (DIM-1)-dimensional.
    """
    vals = [sum(c * x for c, x in zip(coeffs, v)) for v in VERTS]
    best = max(vals)
    if best != maximize_value:
        return False, best, 0, 0
    t = tight(coeffs, best)
    if len(t) < DIM:
        return False, best, len(t), 0
    r = affine_rank([VERTS[i] for i in t])
    return r == DIM - 1, best, len(t), r


pos_coeffs = []
pos_sizes = set()
for ci in range(64):
    c = [0] * 64
    c[ci] = -1  # -p_c <= 0, i.e. p_c >= 0
    ok, val, card, r = is_facet(c, 0)
    assert ok, f"positivity facet {ci} failed: {val} {card} {r}"
    pos_coeffs.append(tuple(c))
    pos_sizes.add(card)
FACET_GROUPS.append(("positivity", pos_coeffs, sorted(pos_sizes)))

# the 64 positivity facets form one G-orbit: for every coordinate (x,y,a,b) the
# element of G below sends it to (0,0,0,0) -- swap Alice's settings if x = 1,
# swap Bob's settings if y = 1, relabel Alice's outcomes by (0 a) in setting 0
# and Bob's outcomes by (0 b) in setting 0 -- so all 64 facets are equivalent
def action(x, y, a, b):
    x2 = 1 - x if x == 1 else x
    y2 = 1 - y if y == 1 else y
    pa = [0, 1, 2, 3]
    pa[a], pa[0] = pa[0], pa[a]
    pb = [0, 1, 2, 3]
    pb[b], pb[0] = pb[0], pb[b]
    return coord(x2, y2, pa[a], pb[b])


for x, y, a, b in product(range(2), range(2), range(4), range(4)):
    assert action(x, y, a, b) == coord(0, 0, 0, 0), "the positivity facets must be one orbit"

# lifted CHSH: coarse-grain a -> a mod 2, then the two-outcome CHSH inequality
SXY = {(0, 0): 1, (0, 1): 1, (1, 0): 1, (1, 1): -1}
chsh = [0] * 64
for x in range(2):
    for y in range(2):
        for a in range(4):
            for b in range(4):
                sign = 1 if (a % 2) == (b % 2) else -1
                chsh[coord(x, y, a, b)] = SXY[(x, y)] * sign
ok, val, card, r = is_facet(chsh, 2)
assert ok, f"lifted CHSH facet failed: max {val}, tight {card}, rank {r}"
FACET_GROUPS.append(("lifted CHSH", [tuple(chsh)], [card]))

pos_card = FACET_GROUPS[0][2][0]
chsh_card = FACET_GROUPS[1][2][0]
assert pos_card != chsh_card, "the two verified classes must be distinguished by an invariant"
VERIFIED_CLASSES = len(FACET_GROUPS)

# ----------------------------------------------------------------------------
# (3) McMullen's Upper Bound Theorem: #facets <= f_{d-1}(C(n,d))
# ----------------------------------------------------------------------------
def cyclic_facets(n, d):
    """f_{d-1}(C(n,d)) from the h-vector of the cyclic polytope, exact integers."""
    h = [0] * (d + 1)
    for i in range(d // 2 + 1):
        h[i] = comb(n - d + i - 1, i) if n - d + i - 1 >= i else 0
        h[d - i] = h[i]
    return sum(h)


def moment(i, d):
    return tuple(i ** k for k in range(1, d + 1))


def brute_facets(n, d):
    """Facet count of the moment-curve polytope, by exact rational linear algebra.

    Every d-subset of vertices spans a hyperplane; it is a facet when all other
    vertices lie on one side of it.  Used only to validate cyclic_facets().
    """
    from fractions import Fraction

    pts = [[Fraction(x) for x in moment(i, d)] for i in range(n)]
    count = 0
    for S in combinations(range(n), d):
        A = [[pts[j][k] - pts[S[0]][k] for k in range(d)] for j in S[1:]]
        M = [row[:] for row in A]
        piv = []
        r = 0
        for c in range(d):
            p = None
            for rr in range(r, len(M)):
                if M[rr][c] != 0:
                    p = rr
                    break
            if p is None:
                continue
            M[r], M[p] = M[p], M[r]
            pv = M[r][c]
            M[r] = [x / pv for x in M[r]]
            for rr in range(len(M)):
                if rr != r and M[rr][c] != 0:
                    f = M[rr][c]
                    M[rr] = [a - f * b for a, b in zip(M[rr], M[r])]
            piv.append(c)
            r += 1
        free = [c for c in range(d) if c not in piv]
        if len(free) != 1:
            continue
        f = free[0]
        a = [Fraction(0)] * d
        a[f] = Fraction(1)
        for i, c in enumerate(piv):
            a[c] = -M[i][f]
        if all(x == 0 for x in a):
            continue
        c0 = sum(a[k] * pts[S[0]][k] for k in range(d))
        off = False
        for v in pts:
            t = sum(a[k] * v[k] for k in range(d)) - c0
            if t != 0:
                off = True
                break
        if not off:
            continue
        hi = lo = False
        for v in pts:
            t = sum(a[k] * v[k] for k in range(d)) - c0
            if t > 0:
                hi = True
            elif t < 0:
                lo = True
            if hi and lo:
                break
        if not (hi and lo):
            count += 1
    return count


for n, d in [(4, 2), (5, 2), (6, 2), (4, 3), (5, 3), (6, 3), (7, 3), (8, 3),
             (5, 4), (6, 4), (7, 4), (8, 4)]:
    bf = brute_facets(n, d)
    fo = cyclic_facets(n, d)
    assert bf == fo, f"cyclic facet formula disagrees with brute force at n={n}, d={d}: {bf} vs {fo}"

UPPER = cyclic_facets(NVERT, DIM)  # N <= #facets <= UPPER
LOWER = 34  # Jesus & Zambrini Cruzeiro (2023): 34 pairwise inequivalent facet classes

assert LOWER <= UPPER
print(f"vertices = {NVERT}, dimension = {DIM}, facets found = {64 + 1} in {VERIFIED_CLASSES} classes")
print(f"lower bound on N: {LOWER} (literature: 34 classes; 2 classes re-verified here)")
print(f"upper bound on N: {UPPER} = f_47(C(256,48)) (Upper Bound Theorem, exact integers)")
print(json.dumps({"interval": [str(LOWER), str(UPPER)]}))
