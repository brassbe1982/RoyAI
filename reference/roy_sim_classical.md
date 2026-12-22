# Simulate the classical (Roy 1951) and extended Roy models

\\Y_s = \beta\_{s0} + \beta\_{s1} x_1 + \beta\_{s2} x_2 + U_s\\ with
\\(U_0, U_1)\\ bivariate normal, and \\D = 1(Y_1 - Y_0 - \pi w \> 0)\\.
With `pi = 0` this is Roy's original model: workers simply choose the
sector with the higher income. `w ~ N(0,1)` is an observed cost shifter
(e.g. AI training or subscription cost).

## Usage

``` r
roy_sim_classical(
  n = 2000,
  beta0 = c(1, 0.5, 0.3),
  beta1 = c(1.2, 0.9, 0.1),
  sigma0 = 1,
  sigma1 = 1.3,
  rho01 = 0.3,
  pi = 0,
  seed = NULL
)
```

## Arguments

- n:

  Sample size.

- beta0, beta1:

  Outcome coefficients (intercept, x1, x2).

- sigma0, sigma1:

  Outcome error standard deviations.

- rho01:

  Correlation of (U0, U1).

- pi:

  Cost coefficient on `w`.

- seed:

  Optional random seed.

## Value

A data frame with attribute `"truth"`.

## Examples

``` r
dat <- roy_sim_classical(n = 1000, seed = 1)
mean(dat$d)
#> [1] 0.504
```
