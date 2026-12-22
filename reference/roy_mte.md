# Marginal treatment effect curve MTE(x, u_S)

`MTE(x, u) = x'(beta_to - beta_from) + E[U_to - U_from | U_S = u]`, U_S
= 1 - W the unobserved resistance to AI adoption. For J \> 2 (ordered)
this is the MTE along the single latent AI-propensity index.

## Usage

``` r
roy_mte(
  fit,
  u = seq(0.01, 0.99, by = 0.01),
  x = colMeans(.as_roy_copula(fit)$X),
  to = 1,
  from = 0,
  se = TRUE
)
```

## Arguments

- fit:

  a "roy_copula" fit

- u:

  grid of resistance values in (0, 1)

- x:

  covariate vector (default: sample mean of X)

- to, from:

  regimes compared (MTE of Y_to - Y_from)

- se:

  delta-method pointwise standard errors

## Value

A data frame with columns `u`, `mte` and, if `se = TRUE`, `se`, `lower`
and `upper` (pointwise 95% interval).

## Examples

``` r
set.seed(2)
d <- roy_copula_sim(1500, list(c(0.5, 0.3), c(1, 0.5)), c(0.2, 0.3, 0.8, 0.6),
                    c(0.8, 1), c(-0.4, 0.5), "clayton")
fit <- roy_copula_fit(y ~ x1, s ~ x1 + z1 + z2, d, family = "clayton")
roy_mte(fit, u = c(0.1, 0.5, 0.9))
#>     u        mte         se      lower     upper
#> 1 0.1  1.8206887 0.10902964  1.6069906  2.034387
#> 2 0.5  0.9092106 0.06668534  0.7785073  1.039914
#> 3 0.9 -1.2377005 0.11657779 -1.4661930 -1.009208
```
