# Simulate Model B (human-only / AI-augmented / AI-dominant)

Choice: \\S = \arg\max_s \\Z'\gamma_s + \varepsilon_s\\\\, i.i.d. Gumbel
\\\varepsilon_s\\, \\\gamma_0 = 0\\, with \\Z = (1, x_1, x_2, z_1,
z_2)\\; `z1` shifts the cost of AI augmentation and `z2` the cost of
AI-dominant production. Outcomes: \\Y_s = X'\beta_s + U_s\\, \\U_s =
\sigma_s(\sum_j r\_{sj}\varepsilon^\*\_j + \sqrt{1 - \sum_j
r\_{sj}^2}\\\eta_s)\\, where \\\varepsilon^\*\_j\\ are the standardized
Gumbel errors. Under this design the Dubin-McFadden correction is
exactly correct, and the true correction coefficients are
\\\lambda\_{sj} = \sigma_s r\_{sj}\sqrt{6}/\pi\\.

## Usage

``` r
roy_sim_B(
  n = 3000,
  beta = list(c(1, 0.5, 0.3), c(1.3, 0.8, 0.3), c(1.1, 1, 0.1)),
  gamma = cbind(c(0, 0.4, 0.2, 0.8, 0), c(-0.5, 0.6, 0, 0, 0.8)),
  sigma = c(1, 1.1, 1.3),
  r = rbind(c(0.5, -0.2, -0.2), c(-0.2, 0.5, -0.1), c(-0.2, -0.1, 0.6)),
  seed = NULL
)
```

## Arguments

- n:

  Sample size.

- beta:

  List of three outcome coefficient vectors (intercept, x1, x2).

- gamma:

  5 x 2 matrix of choice coefficients for regimes 1 and 2.

- sigma:

  Outcome error standard deviations (length 3).

- r:

  3 x 3 loading matrix of outcome errors on choice errors.

- seed:

  Optional random seed.

## Value

A data frame with `y`, `s`, `x1`, `x2`, `z1`, `z2`, latent `y0`, `y1`,
`y2`, and attribute `"truth"`.

## Examples

``` r
dat <- roy_sim_B(n = 1500, seed = 1)
table(dat$s)
#> 
#>   0   1   2 
#> 550 608 342 
```
