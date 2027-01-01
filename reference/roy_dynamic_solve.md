# Solve Model E by backward induction

Solves the finite-horizon dynamic Roy model of the monograph (Section
5.5) for two arrangements with Bayesian learning about complementarity
and learning by doing. The state is `(t, n, m - c)`: period, number of
past AI periods (which fixes the posterior variance) and the expected
net current gain. Expectations over the next signal use Gauss-Hermite
quadrature.

## Usage

``` r
roy_dynamic_solve(par, n_periods, beta = 0.95, grid = NULL, gh = 15)
```

## Arguments

- par:

  list with `sd_k`, `sigma_e`, `psi`, `lambda` (other elements are
  ignored)

- n_periods:

  number of periods (the horizon)

- beta:

  discount factor

- grid:

  grid of net expected gains `m - c`; default spans the prior

- gh:

  number of Gauss-Hermite nodes

## Value

list with `grid` (numeric vector), `dv` (array of dimension
`n_periods x (n_periods + 1) x length(grid)`: the choice-specific value
difference `v_1 - v_0` by period, number of past AI periods plus one,
and grid point; `NA` for states that cannot be reached), `Vbar` (array
of the expected value functions) and the inputs `n_periods`, `beta` and
`par`

## Examples

``` r
sol <- roy_dynamic_solve(list(sd_k = 0.25, sigma_e = 0.3, psi = 0.05,
                              lambda = 0.1), n_periods = 5)
dim(sol$dv)
#> [1]   5   6 161
```
