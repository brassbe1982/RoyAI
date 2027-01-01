# Fit every copula family and rank them by AIC/BIC

Fit every copula family and rank them by AIC/BIC

## Usage

``` r
roy_copula_select(
  outcome,
  selection,
  data,
  families = roy_copula_families,
  ...
)
```

## Arguments

- outcome, selection, data:

  as in
  [`roy_copula_fit()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_fit.md)

- families:

  copula families to compare

- ...:

  passed to
  [`roy_copula_fit()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_fit.md)

## Value

list(table, fits, best)

## Examples

``` r
set.seed(2)
d <- roy_copula_sim(500, list(c(0.5, 0.3), c(1, 0.5)), c(0.2, 0.3, 0.8, 0.6),
                    c(0.8, 1), c(-0.4, 0.5), "clayton")
sel <- roy_copula_select(y ~ x1, s ~ x1 + z1 + z2, d,
                         families = c("gaussian", "clayton"))
sel
#> $table
#>            family    logLik npar      AIC      BIC
#> clayton   clayton -804.6360   12 1633.272 1683.847
#> gaussian gaussian -814.1211   12 1652.242 1702.818
#> 
#> $fits
#> $fits$gaussian
#> Generalized Roy model with gaussian copula dependence (Model C, ordered selection, probit)
#> Regimes: 2  n = 500  logLik = -814.12114  AIC = 1652.2423 
#> beta0:(Intercept)          beta0:x1 beta1:(Intercept)          beta1:x1 
#>            0.5001            0.3667            1.0824            0.5076 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.2847            0.2210            0.7796            0.7081 
#>            sigma0            sigma1              tau0              tau1 
#>            0.8658            0.8803           -0.3627            0.5540 
#> 
#> $fits$clayton
#> Generalized Roy model with clayton copula dependence (Model C, ordered selection, probit)
#> Regimes: 2  n = 500  logLik = -804.63595  AIC = 1633.2719 
#> beta0:(Intercept)          beta0:x1 beta1:(Intercept)          beta1:x1 
#>            0.5010            0.3313            1.0991            0.5021 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.2628            0.2373            0.8286            0.7320 
#>            sigma0            sigma1              tau0              tau1 
#>            0.7802            0.9098           -0.3838            0.4628 
#> 
#> 
#> $best
#> Generalized Roy model with clayton copula dependence (Model C, ordered selection, probit)
#> Regimes: 2  n = 500  logLik = -804.63595  AIC = 1633.2719 
#> beta0:(Intercept)          beta0:x1 beta1:(Intercept)          beta1:x1 
#>            0.5010            0.3313            1.0991            0.5021 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.2628            0.2373            0.8286            0.7320 
#>            sigma0            sigma1              tau0              tau1 
#>            0.7802            0.9098           -0.3838            0.4628 
#> 
```
