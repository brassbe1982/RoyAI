# Average treatment parameters: ATE, ATT, ATU (binary) or effects of regime `to` versus `from` conditional on each observed regime (J \> 2)

Average treatment parameters: ATE, ATT, ATU (binary) or effects of
regime `to` versus `from` conditional on each observed regime (J \> 2)

## Usage

``` r
roy_te(fit, to = 1, from = 0, se = TRUE, newdata = NULL)
```

## Arguments

- fit:

  a "roy_copula" fit

- to, from:

  regimes compared (Y_to - Y_from)

- se:

  compute delta-method standard errors

- newdata:

  optional data to average over (default: estimation sample)

## Value

data.frame of estimates and standard errors

## Examples

``` r
set.seed(2)
d <- roy_copula_sim(1500, list(c(0.5, 0.3), c(1, 0.5)), c(0.2, 0.3, 0.8, 0.6),
                    c(0.8, 1), c(-0.4, 0.5), "clayton")
fit <- roy_copula_fit(y ~ x1, s ~ x1 + z1 + z2, d, family = "clayton")
roy_te(fit)
#>   parameter   estimate         se
#> 1       ATE  0.5597912 0.06254985
#> 2       ATT  1.0980641 0.07222047
#> 3       ATU -0.4896814 0.08762696
```
