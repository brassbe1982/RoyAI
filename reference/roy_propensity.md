# Fitted selection probabilities

Fitted selection probabilities

## Usage

``` r
roy_propensity(fit, newdata = NULL)
```

## Arguments

- fit:

  A `roy_fit` object.

- newdata:

  Optional data frame.

## Value

n x J matrix of probabilities of each regime.

## Examples

``` r
dat <- roy_sim_A(n = 1500, seed = 1)
fit <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
head(roy_propensity(fit))
#>       no_ai ai_adopter
#> 1 0.2568278  0.7431722
#> 2 0.7647717  0.2352283
#> 3 0.8467489  0.1532511
#> 4 0.4249003  0.5750997
#> 5 0.8209513  0.1790487
#> 6 0.7509639  0.2490361
```
