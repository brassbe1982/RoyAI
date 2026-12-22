# Simulate Model A (binary AI adoption)

Covariates: `x1 ~ N(0,1)`, `x2 ~ Bernoulli(0.5)` and an excluded
instrument `z ~ N(0,1)` (e.g. exogenous variation in AI access cost).
\\D = 1(\gamma_0 + \gamma_1 x_1 + \gamma_2 x_2 + \gamma_3 z + U_D \>
0)\\, \\Y_s = \beta\_{s0} + \beta\_{s1} x_1 + \beta\_{s2} x_2 + U_s\\.

## Usage

``` r
roy_sim_A(
  n = 2000,
  beta0 = c(1, 0.5, 0.3),
  beta1 = c(1.4, 0.8, 0.3),
  gamma = c(-0.2, 0.4, 0.2, 0.8),
  sigma0 = 1,
  sigma1 = 1.2,
  rho0 = -0.3,
  rho1 = 0.4,
  rho01 = 0.2,
  dependence = "gaussian",
  theta0 = NULL,
  theta1 = NULL,
  seed = NULL
)
```

## Arguments

- n:

  Sample size.

- beta0, beta1:

  Outcome coefficients (intercept, x1, x2).

- gamma:

  Selection coefficients (intercept, x1, x2, z).

- sigma0, sigma1:

  Outcome error standard deviations.

- rho0, rho1, rho01:

  Gaussian correlations of (U0, UD), (U1, UD), (U0, U1).

- dependence:

  Family name or object.

- theta0, theta1:

  Dependence parameters for non-Gaussian families.

- seed:

  Optional random seed.

## Value

A data frame with `y`, `d`, `x1`, `x2`, `z`, the latent `y0`, `y1`, and
attribute `"truth"` holding the true parameter vector named as in
`coef(roy(...))`.

## Details

With the Gaussian family \\(U_0, U_1, U_D)\\ is trivariate normal with
correlations `rho0`, `rho1`, `rho01`. With another registered family the
draws follow a C-vine rooted at \\U_D\\: each \\U_s\\ is drawn from the
family's conditional distribution given \\U_D\\ with parameter `theta0`
/ `theta1`, and \\U_0 \perp U_1 \mid U_D\\. The vine draw assumes an
exchangeable copula (true for Gaussian, Clayton, Frank, Gumbel and
Student-t); rotated families should supply their own simulator.

## Examples

``` r
dat <- roy_sim_A(n = 1000, seed = 1)
head(dat)
#>           y d         x1 x2          z         y0        y1
#> 1 1.3776186 1 -0.6264538  1  0.8500435 -0.8187105 1.3776186
#> 2 0.7137810 0  0.1836433  1 -0.9253130  0.7137810 2.1281052
#> 3 0.4088276 0 -0.8356286  1  0.8935812  0.4088276 0.1846212
#> 4 2.8250575 0  1.5952808  0 -0.9410097  2.8250575 2.2495550
#> 5 0.5673663 0  0.3295078  0  0.5389521  0.5673663 1.8876580
#> 6 1.7496152 0 -0.8204684  0 -0.1819744  1.7496152 0.1902273
attr(dat, "truth")
#> sel:(Intercept)          sel:x1          sel:x2           sel:z  y0:(Intercept) 
#>            -0.2             0.4             0.2             0.8             1.0 
#>           y0:x1           y0:x2  y1:(Intercept)           y1:x1           y1:x2 
#>             0.5             0.3             1.4             0.8             0.3 
#>          sigma0          sigma1            rho0            rho1 
#>             1.0             1.2            -0.3             0.4 
```
