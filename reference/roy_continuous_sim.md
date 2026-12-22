# Simulate data from Model D

Draws covariates `x1 ~ N(0,1)`, `z1 ~ N(0,1)`, `z2 ~ Bernoulli(0.5)`, a
latent propensity `Z'gamma + V` on `Z = (1, x1, z1, z2)`, intensity
`A = Lambda(Z'gamma + V)` when positive and 0 otherwise, and outcomes
`Y = b0 + b1 x1 + beta_a[1] a + beta_a[2] a^2 + exp(alpha[1] + alpha[2] a) eps`
with copula `family` and Kendall's `tau` between `Phi(eps)` and
`Phi(V)`. The default `gamma` gives about 30 percent non-users.

## Usage

``` r
roy_continuous_sim(
  n,
  beta_x = c(1, 0.5),
  beta_a = c(0.8, -0.4),
  alpha = c(log(0.6), 0.5),
  gamma = c(0.6, 0.3, 0.8, 0.6),
  tau = 0.4,
  family = "gaussian",
  nu = 5,
  link = c("exp", "tanh"),
  covariates = NULL
)
```

## Arguments

- n:

  sample size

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

  optional data.frame with x1, z1, z2

## Value

data.frame with `y`, `a`, covariates, `eps`, `v` and the
potential-outcome function is recoverable from the true parameters

## Examples

``` r
set.seed(1)
d <- roy_continuous_sim(500, tau = 0.4, family = "clayton")
summary(d$a)
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#>  0.0000  0.0000  0.5681  0.4759  0.8320  0.9948 
mean(d$a == 0)   # share of non-users
#> [1] 0.296
```
