# Population ("true") treatment parameters at known parameter values

Used by the Monte Carlo study: evaluates ATE/ATT/ATU/LATE at the true
structural parameters, averaging over a large covariate sample.

## Usage

``` r
roy_te_truth(
  beta,
  gamma,
  sigma,
  tau,
  family,
  nu = NULL,
  kappa = NULL,
  covariates,
  instrument = NULL,
  to = 1,
  from = 0,
  link = "probit"
)
```

## Arguments

- beta:

  list of J outcome coefficient vectors

- gamma:

  selection coefficients (ordered/probit index)

- sigma:

  outcome error sds

- tau:

  Kendall's tau for each regime

- family:

  copula family

- nu:

  t-copula df

- kappa:

  interior cutpoints beyond 0 (J \> 2)

- covariates:

  data.frame of covariates to average over (columns in the order used by
  [`roy_copula_sim()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_sim.md))

- instrument:

  optional name of a binary instrument for the LATE (0 -\> 1)

- to, from:

  regimes compared (Y_to - Y_from)

- link:

  "probit" or "logit"

## Value

named vector of true treatment parameters

## Examples

``` r
set.seed(1)
cov <- data.frame(x1 = rnorm(5000), z1 = rnorm(5000), z2 = rbinom(5000, 1, 0.5))
roy_te_truth(list(c(0.5, 0.3), c(1, 0.5)), c(0.2, 0.3, 0.8, 0.6), c(0.8, 1),
             c(-0.3, 0.4), "clayton", covariates = cov, instrument = "z2")
#>        ATE        ATT        ATU       LATE 
#>  0.4993623  0.9647935 -0.3313728  0.3629577 
```
