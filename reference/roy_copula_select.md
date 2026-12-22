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
# \donttest{
set.seed(2)
d <- roy_copula_sim(1500, list(c(0.5, 0.3), c(1, 0.5)), c(0.2, 0.3, 0.8, 0.6),
                    c(0.8, 1), c(-0.4, 0.5), "clayton")
sel <- roy_copula_select(y ~ x1, s ~ x1 + z1 + z2, d,
                         families = c("gaussian", "clayton"))
sel
#> $table
#>            family    logLik npar      AIC      BIC
#> clayton   clayton -2504.326   12 5032.652 5096.410
#> gaussian gaussian -2520.680   12 5065.360 5129.119
#> 
#> $fits
#> $fits$gaussian
#> Generalized Roy model with gaussian copula dependence (Model C, ordered selection, probit)
#> Regimes: 2  n = 1500  logLik = -2520.6802  AIC = 5065.3603 
#> beta0:(Intercept)          beta0:x1 beta1:(Intercept)          beta1:x1 
#>            0.3639            0.3006            1.0128            0.5035 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.2202            0.2118            0.8102            0.5814 
#>            sigma0            sigma1              tau0              tau1 
#>            0.8820            0.9703           -0.5129            0.5499 
#> 
#> $fits$clayton
#> Generalized Roy model with clayton copula dependence (Model C, ordered selection, probit)
#> Regimes: 2  n = 1500  logLik = -2504.3258  AIC = 5032.6516 
#> beta0:(Intercept)          beta0:x1 beta1:(Intercept)          beta1:x1 
#>            0.4604            0.3008            1.0099            0.5029 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.2019            0.2165            0.8247            0.5967 
#>            sigma0            sigma1              tau0              tau1 
#>            0.7796            1.0180           -0.4307            0.4988 
#> 
#> 
#> $best
#> Generalized Roy model with clayton copula dependence (Model C, ordered selection, probit)
#> Regimes: 2  n = 1500  logLik = -2504.3258  AIC = 5032.6516 
#> beta0:(Intercept)          beta0:x1 beta1:(Intercept)          beta1:x1 
#>            0.4604            0.3008            1.0099            0.5029 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.2019            0.2165            0.8247            0.5967 
#>            sigma0            sigma1              tau0              tau1 
#>            0.7796            1.0180           -0.4307            0.4988 
#> 
# }
```
