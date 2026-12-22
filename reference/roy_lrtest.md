# Likelihood-ratio test between nested Roy models

Typical use: the classical or extended Roy model against the generalized
Roy model, or the independence family against the Gaussian family.

## Usage

``` r
roy_lrtest(restricted, full)
```

## Arguments

- restricted, full:

  Fitted `roy_fit` objects estimated by ML on the same data, with
  `restricted` nested in `full`.

## Value

A list of class `htest`.

## Examples

``` r
dat <- roy_sim_A(n = 1500, seed = 1)
f1 <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
f0 <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat, dependence = "independence")
roy_lrtest(f0, f1)
#> 
#>  Likelihood-ratio test for nested Roy models
#> 
#> data:  generalized/independence (restricted) vs generalized/gaussian (full)
#> LR = 19.569, df = 2, p-value = 5.632e-05
#> 
```
