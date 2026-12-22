# Copula log-density

Log of the copula density c(u, v) for the families of
[roy_copula_families](https://brassbe1982.github.io/RoyAI/reference/roy_copula_families.md),
parameterised by Kendall's tau through
[`copula_par()`](https://brassbe1982.github.io/RoyAI/reference/copula_par.md).
Rotated (negative-tau) Clayton and Gumbel copulas use c(1 - u, v),
consistent with
[`copula_hfunc()`](https://brassbe1982.github.io/RoyAI/reference/copula_hfunc.md).

## Usage

``` r
copula_logdens(u, v, cp)
```

## Arguments

- u:

  outcome uniform(s)

- v:

  selection uniform(s)

- cp:

  copula parameter list from
  [`copula_par()`](https://brassbe1982.github.io/RoyAI/reference/copula_par.md)

## Value

numeric vector of log-densities

## Examples

``` r
copula_logdens(c(0.2, 0.7), c(0.3, 0.6), copula_par("gumbel", tau = 0.5))
#> [1] 0.4725976 0.4456171
```
