# Lennard-Jones eight-atom cluster: a certified enclosure of E_8^*

Problem: https://lefttosolve.com/physics/p/lennard-jones-eight-atom-cluster-minimum
Claim: `-28 <= E_8^* <= -19.8214891921547`, both endpoints exact rationals.

**Read this first: the upper end is the contribution, the lower end is trivial.**
The lower end is the elementary pairwise bound, 8.18 below the true value, so this
is *not* progress in the contract's sense (progress needs a lower end above
-19.8215) and it is not a proof of global optimality. What it does give is the
first exact-rational certification of the energy of the known C_s minimiser: the
Cambridge Cluster Database value -19.821489 appears there only as a rounded
decimal, and it is reproduced here to 13 digits by exact rational arithmetic.

## Method

Upper end. `run.py` contains one explicit configuration `x*` of eight points with
rational coordinates (12 decimal places), obtained by BFGS minimisation of `V`
with basin hopping, polished to a gradient norm below 1e-10, and then rounded.
Its energy is evaluated with `fractions.Fraction`, i.e. exactly: the pair term
`4(r^-12 - r^-6)` with `r^2` rational is a rational number and the 28 terms are
summed without any rounding. That exact value is `-19.821489192154760636...`, and
the printed upper end is its ceiling at 13 decimal places, computed by integer
arithmetic (`ceil(-p*10^13/q)` on the exact fraction). Since `V(x*)` is the energy
of one admissible configuration, `E_8^* <= V(x*) <= upper end`.

Lower end. For every pair, with `t = r^-6 > 0`,
`4(t^2 - t) = 4(t - 1/2)^2 - 1 >= -1`, with equality only at `t = 1/2`, i.e.
`r = 2^(1/6)`. There are `C(8,2) = 28` pairs, so `V >= -28` for every
configuration, distinct or not; hence `E_8^* >= -28`.

Error analysis: there is none to account for, because there is no floating point
in the endpoints. Every printed digit is the value of an exact rational
expression; the only floating point in `run.py` is in the diagnostic lines
(pair distances, a preview of the energy), which no endpoint depends on. The
`assert`s re-check, in exact arithmetic, that the eight points are distinct, that
the lower end is below the exact energy, and that the upper end is above it.

Runtime: about one second, one core, standard library only, no network.

## Why the lower end could not be pushed further here, and how it can be

The pairwise inequality is sharp per pair, and it cannot be improved by pure
packing arguments: pairs at distance below 1 contribute a *positive* amount, so
they do not suppress the 28 near-optimal terms, and the usual kissing-number
bounds on how many neighbours a point can have within a factor of the optimal
distance give at most about 13 per point, i.e. 52 candidate pairs, more than the
28 available. Improving the lower end needs the rank-3 constraint of R^3 to
exclude "almost equidistant" sets of eight points.

That is exactly the frontier the literature reports. Kuznetsov and Sahinidis
(J. Global Optim. 2025) settle N = 5, 6 by spatial branch and bound; Li
(arXiv 2611.37098) settles N = 6, 7 by spectral Gram relaxations with
re-checkable rational receipts and, in Section 6, gives for N = 8 an
interval-Newton local certificate for the C_s structure (E about
-19.8214891922), diameter bounds for every configuration with
`E_8 <= -19.821489187`, and graph reductions, but not a global proof. A credible
next step for this problem is therefore: take Li's Gram relaxation for N = 8,
produce a *rational* dual feasible point (weak duality then makes the bound
checkable by exact PSD verification of rational matrices, no solver needed at
check time), and use the diameter bound to keep the search compact. A verified
branch and bound in the 21 remaining degrees of freedom is not feasible inside
this contract's 10 minute / 2 GB sandbox.

## Files

- `run.py`: prints the interval on its last line, exact endpoint arithmetic.
- `claim.json`: the same interval.
- `README.md`: this file.
