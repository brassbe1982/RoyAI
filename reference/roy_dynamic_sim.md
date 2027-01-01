# Simulate a panel from Model E

Simulates `N` workers over `n_periods` periods from the dynamic Roy
model with Kalman learning and learning by doing, solving the model by
[`roy_dynamic_solve()`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_solve.md).
The cost of AI use is `cost[1] + cost[2] * x` with `x ~ N(0, 1)` a
time-invariant worker covariate.

## Usage

``` r
roy_dynamic_sim(
  N,
  n_periods = 10,
  mu0 = 1,
  sigma0 = 0.3,
  mu_k = 0,
  sd_k = 0.25,
  sigma_e = 0.3,
  psi = 0.05,
  cost = c(0.1, 0.1),
  lambda = 0.1,
  beta = 0.95
)
```

## Arguments

- N:

  workers

- n_periods:

  number of periods

- mu0, sigma0:

  human-only earnings mean and sd

- mu_k, sd_k:

  mean and sd of initial complementarity `kappa_i1`

- sigma_e:

  noise sd of AI earnings (signal noise)

- psi:

  learning-by-doing rate

- cost:

  cost coefficients on (1, x)

- lambda:

  logit scale

- beta:

  discount factor

## Value

long data.frame with `id`, `t`, `s`, `y`, `x`, potential outcomes `y0`,
`y1`, true `kappa` and beliefs `m`, `n`

## Examples

``` r
set.seed(1)
p <- roy_dynamic_sim(200, n_periods = 5)
head(p)
#>     id t s         y          x        y0        y1     kappa           m n
#> 1    1 1 0 1.0231909 -0.6264538 1.0231909 0.8900800 0.1023505  0.00000000 0
#> 201  1 2 1 0.6352397 -0.6264538 1.3404895 0.6352397 0.1023505  0.00000000 0
#> 401  1 3 0 1.2550130 -0.6264538 1.2550130 1.6387113 0.1523505 -0.09949191 1
#> 601  1 4 0 0.7341551 -0.6264538 0.7341551 1.4274319 0.1523505 -0.09949191 1
#> 801  1 5 0 0.4583549 -0.6264538 0.4583549 1.0307487 0.1523505 -0.09949191 1
#> 2    2 1 1 2.0136899  0.1836433 0.9109394 2.0136899 0.4222183  0.00000000 0
tapply(p$s, p$t, mean)   # adoption rate by period
#>     1     2     3     4     5 
#> 0.615 0.555 0.510 0.530 0.480 
```
