# Copula dependence and family choice (Model C)

Model A assumes that the selection error and the outcome errors are
jointly normal. Model C keeps the same equations and replaces that
assumption with a copula, so selection can be stronger in one tail than
in the other.

Dependence is reported as Kendall’s $`\tau`$ for every family, one value
per regime: `tau0` for human-only work and `tau1` for AI-assisted work.

## Simulate an economy with known truth

``` r

library(RoyAI)
set.seed(2)
d <- roy_copula_sim(1500,
  beta  = list(c(0.5, 0.3), c(1, 0.5)),   # outcome equations, regimes 0 and 1
  gamma = c(0.2, 0.3, 0.8, 0.6),          # selection on (1, x1, z1, z2)
  sigma = c(0.8, 1),
  tau   = c(-0.4, 0.5),
  family = "clayton")
table(d$s)
#> 
#>   0   1 
#> 506 994
```

`z1` and `z2` shift adoption and do not enter earnings. They are the
exclusion restrictions.

## Fit one family

``` r

fit <- roy_copula_fit(y ~ x1, s ~ x1 + z1 + z2, d, family = "clayton")
fit
#> Generalized Roy model with clayton copula dependence (Model C, ordered selection, probit)
#> Regimes: 2  n = 1500  logLik = -2504.3258  AIC = 5032.6516 
#> beta0:(Intercept)          beta0:x1 beta1:(Intercept)          beta1:x1 
#>            0.4604            0.3008            1.0099            0.5029 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.2019            0.2165            0.8247            0.5967 
#>            sigma0            sigma1              tau0              tau1 
#>            0.7796            1.0180           -0.4307            0.4988
coef(fit)[c("tau0", "tau1")]
#>       tau0       tau1 
#> -0.4306732  0.4987950
```

## Compare families

[`roy_copula_select()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_select.md)
fits each family and ranks them by information criteria.

``` r

sel <- roy_copula_select(y ~ x1, s ~ x1 + z1 + z2, d,
                         families = c("gaussian", "clayton", "gumbel", "frank"))
sel$table
#>            family    logLik npar      AIC      BIC
#> clayton   clayton -2504.326   12 5032.652 5096.410
#> gaussian gaussian -2520.680   12 5065.360 5129.119
#> frank       frank -2531.150   12 5086.301 5150.060
#> gumbel     gumbel -2534.121   12 5092.243 5156.002
```

A ranking says which family fits best among those tried. It does not
show that the best one is right, so report the treatment effects under
each family too:

``` r

do.call(rbind, lapply(names(sel$fits), function(f)
  cbind(family = f, roy_te(sel$fits[[f]], se = FALSE))))
#>      family parameter   estimate se
#> 1  gaussian       ATE  0.6593550 NA
#> 2  gaussian       ATT  1.2356730 NA
#> 3  gaussian       ATU -0.4838008 NA
#> 4   clayton       ATE  0.5597912 NA
#> 5   clayton       ATT  1.0980641 NA
#> 6   clayton       ATU -0.4896814 NA
#> 7    gumbel       ATE  0.7093494 NA
#> 8    gumbel       ATT  1.3071798 NA
#> 9    gumbel       ATU -0.5050657 NA
#> 10    frank       ATE  0.5859864 NA
#> 11    frank       ATT  1.1121249 NA
#> 12    frank       ATU -0.4377818 NA
```

## Why the fit starts several times

A copula likelihood can have two maxima that differ in the sign of
$`\tau`$, and it can spike as $`|\tau|`$ approaches 1. For non-Gaussian
families the package therefore maximises from several starting points
and keeps the best *regular* maximum: positive definite Hessian, small
score, and $`|\tau|`$ at most 0.98. The runs are stored with the fit.
`regular` is `NA` for a run that was not checked, because one with at
least as high a likelihood had already passed.

``` r

fit$multistart
#>          start    loglik regular chosen
#> 1      twostep -2504.326    TRUE   TRUE
#> 2 independence -2504.326      NA  FALSE
#> 3  flipped_tau -2504.326      NA  FALSE
```

## Next

The guide to [treatment
effects](https://brassbe1982.github.io/RoyAI/articles/treatment-effects.md)
turns this fit into ATE, ATT, ATU, MTE and LATE.
