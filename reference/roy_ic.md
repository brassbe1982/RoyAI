# Information criteria for competing Roy models

Information criteria for competing Roy models

## Usage

``` r
roy_ic(...)
```

## Arguments

- ...:

  Fitted `roy_fit` objects (ML), optionally named.

## Value

A data frame with log-likelihood, number of parameters, AIC and BIC,
sorted by AIC.

## Examples

``` r
dat <- roy_sim_A(n = 1500, seed = 1)
f1 <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
f0 <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat, dependence = "independence")
roy_ic(f0, f1)
#>                      model    loglik npar    n      AIC      BIC
#> 2     generalized/gaussian -2982.871   14 1500 5993.742 6068.127
#> 1 generalized/independence -2992.656   12 1500 6009.311 6073.070
```
