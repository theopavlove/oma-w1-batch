# Certified enclosure of N for the (2,2,4,4) local polytope

Claimed interval: **N in [34, 306698669818764698519216054097600]**, where `N` is the
number of `G`-classes of facets of the local polytope of the Bell scenario `(2,2,4,4)`
(two settings and four outcomes per party), positivity facets included.

This is a rigorous enclosure, not the value: the upper end is about `3.07e32` while the
smallest known number of facets is `11,665,992`, so the enclosure decides nothing about
whether 34 is the complete number of classes. What it does provide is the first upper end
below the trivial facet count bound `C(256,48) ~ 1e52`, and a from-scratch verification of
two of the published classes.

## What run.py proves, in exact integer arithmetic

No floating point number occurs anywhere in `run.py`; every comparison is between Python
integers, so there is no round-off error to analyse. Stage by stage:

1. **The polytope.** The 256 deterministic behaviours `p(a,b|x,y) = [a = f(x)][b = g(y)]`
   (`f, g : {0,1} -> {0,...,3}`) are written out explicitly as 0/1 vectors of length 64:
   256 distinct vectors, each with exactly four entries equal to 1. `L` is their convex
   hull, so it has at most 256 vertices.
2. **Dimension 48.** Sixteen no-signalling equalities (Alice's marginal independent of
   Bob's setting, Bob's marginal independent of Alice's setting) are satisfied by all 256
   vertices; they span 15 dimensions modulo `p = 2^61 - 1`, and the all-ones functional is
   independent of them, so the affine span has dimension at most `64 - 15 - 1 = 48`. The
   differences of the 256 vertices have rank 48 modulo `p`, and a rank `r` modulo a prime
   is a lower bound for the rank over the rationals (a non-zero minor modulo `p` is a
   non-zero integer minor), so the affine span has dimension exactly 48.
3. **Two facet classes, verified here.** For a candidate inequality the program checks
   validity by maximising exactly over the 256 vertices, and checks that it is facet
   defining by proving that its tight set has affine rank exactly 47: at most 47 because
   the tight vertices satisfy the equality form, and at least 47 by a rank computation
   modulo `p`. This certifies
   * all 64 positivity facets `p(a,b|x,y) >= 0` (tight sets of 240 vertices each), and that
     the 64 are a single `G`-orbit, by applying the explicit relabellings in the program;
   * the lift to four outcomes of CHSH (coarse-grain `a -> a mod 2`, the four-sign
     combination with signs `+,+,+,-`), an inequality with integer coefficients in
     `{-1,0,1}` whose maximum over the vertices is 2 and whose tight set has 128 vertices
     and affine rank 47.
   The tight-set cardinality is invariant under `G`, and `240 != 128`, so these are two
   inequivalent classes: `N >= 2` is established by this program alone.
4. **Upper end: McMullen's Upper Bound Theorem.** A `d`-polytope with `n` vertices has at
   most `f_{d-1}(C(n,d))` facets, the facet count of the cyclic polytope, where

   ```
   f_{d-1}(C(n,d)) = sum_{i=0..d} h_i,   h_i = C(n-d+i-1, i) for i <= floor(d/2),
                                          h_{d-i} = h_i.
   ```

   With `n = 256` and `d = 48` this gives `306698669818764698519216054097600`. Since the
   number of `G`-classes is at most the number of facets, `N` is at most that value. The
   formula is validated inside the program against brute-force facet enumeration of the
   moment-curve polytope (exact rational linear algebra) for twelve pairs `(n,d)` up to
   `(8,4)`; the implementation used for the bound is the same one that passes those tests.

## What is cited rather than recomputed

The lower end `34` is the published computation of Jesus and Zambrini Cruzeiro
(Phys. Rev. A 108, 052220 (2023), arXiv:2212.03212): 34 pairwise inequivalent classes,
`11,665,992` facets. Their coefficient tables are not machine readable, so this program
does not replay that list; it re-verifies two of the classes (positivity and lifted CHSH)
end to end and takes `N >= 34` from the paper. The upper end does not depend on the paper
at all.

## Limits, stated plainly

* This does not determine `N`; `34 <= N <= 3.07e32` leaves everything open beyond the
  published list. A complete answer needs the closure-under-adjacency certificate of the
  contract, i.e. the full `11,665,992`-facet structure, which is far beyond a 10-minute
  computation.
* The Upper Bound Theorem bound is sharp only for cyclic polytopes; for this polytope it
  is very far from the truth and should be read as "a finite bound, better than the
  trivial count", not as an estimate.

## Running it

`python3 run.py` prints the checks, then one JSON line with the interval. It needs only
the Python standard library, runs in about one second (well under the 10 minute limit),
uses well under 2 GB, and does not touch the network.
