# Conditional copula CDF h(v \| u) = dC(u, v)/du (handles rotation)

Conditional copula CDF h(v \| u) = dC(u, v)/du (handles rotation)

## Usage

``` r
copula_hfunc(v, u, cp)
```

## Arguments

- v:

  selection uniform(s)

- u:

  outcome uniform(s)

- cp:

  copula parameter list from
  [`copula_par()`](https://brassbe1982.github.io/RoyAI/reference/copula_par.md)

## Value

A numeric vector of conditional probabilities \\P(V \le v \mid U = u)\\.

## Examples

``` r
cp <- copula_par("frank", tau = 0.3)
copula_hfunc(c(0.2, 0.5, 0.8), u = 0.4, cp = cp)
#> [1] 0.2145217 0.5724229 0.8677683
```
