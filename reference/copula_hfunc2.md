# Conditional copula CDF of u given v: dC(u, v)/dv (handles rotation)

Conditional copula CDF of u given v: dC(u, v)/dv (handles rotation)

## Usage

``` r
copula_hfunc2(u, v, cp)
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

A numeric vector of conditional probabilities \\P(U \le u \mid V = v)\\.

## Examples

``` r
cp <- copula_par("gumbel", tau = 0.5)
copula_hfunc2(c(0.2, 0.5, 0.8), v = 0.4, cp = cp)
#> [1] 0.1940991 0.6319827 0.9459299
```
