# True Model D effects for a given parameter vector

Evaluates the estimands of
[`roy_continuous_effects()`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_effects.md)
at known parameters of the
[`roy_continuous_sim()`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_sim.md)
design (dose `~ a + I(a^2)`, scale `~ a`), for Monte Carlo studies.

## Usage

``` r
roy_continuous_truth(
  beta_x = c(1, 0.5),
  beta_a = c(0.8, -0.4),
  alpha = c(log(0.6), 0.5),
  gamma = c(0.6, 0.3, 0.8, 0.6),
  tau = 0.4,
  family = "gaussian",
  nu = 5,
  link = "exp",
  covariates,
  a = c(0.2, 0.5, 0.8),
  delta = 0.1,
  grid = seq(0, 0.95, by = 0.05)
)
```

## Arguments

- beta_x:

  outcome coefficients on (1, x1)

- beta_a:

  dose coefficients on (a, a^2); `beta_a[2] < 0` gives diminishing
  returns

- alpha:

  coefficients of `log sigma(a)` on (1, a)

- gamma:

  selection coefficients on (1, x1, z1, z2)

- tau:

  Kendall's tau

- family:

  copula family

- nu:

  t-copula degrees of freedom

- link:

  `"exp"` or `"tanh"`

- covariates:

  data.frame with x1, z1, z2 over which to average

- a:

  intensities at which to evaluate TT, ATE and TUT

- delta:

  increase in intensity

- grid:

  intensity grid for the dose-response function

## Value

A data frame with columns `estimand` (`dose_response`, `TT`, `ATE`,
`TUT`), `a` and `truth`.

## Examples

``` r
set.seed(1)
cov <- data.frame(x1 = rnorm(2000), z1 = rnorm(2000), z2 = rbinom(2000, 1, 0.5))
tr <- roy_continuous_truth(tau = 0.4, covariates = cov, a = 0.5)
str(tr, max.level = 1)
#> 'data.frame':    23 obs. of  3 variables:
#>  $ estimand: chr  "dose_response" "dose_response" "dose_response" "dose_response" ...
#>  $ a       : num  0 0.05 0.1 0.15 0.2 0.25 0.3 0.35 0.4 0.45 ...
#>  $ truth   : num  0.993 1.032 1.069 1.104 1.137 ...
```
