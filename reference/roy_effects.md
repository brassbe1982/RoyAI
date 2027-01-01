# Average treatment parameters

For Model A: ATE, ATT (adopters) and ATU (non-adopters) of AI adoption,
\\E\[Y_1 - Y_0 \mid \cdot\]\\. For Model B: for every pair of regimes
\\(k, j)\\ with \\k \> j\\, the average effect of moving from regime
\\j\\ to \\k\\ in the population and within each observed regime.
Standard errors use the delta method on the fitted parameter covariance
(or the bootstrap draws when the fit used `se = "bootstrap"`).

## Usage

``` r
roy_effects(fit, se = TRUE)
```

## Arguments

- fit:

  A `roy_fit` object.

- se:

  Compute standard errors?

## Value

A data frame with columns `contrast`, `population`, `estimate`, `se`.

## Examples

``` r
dat <- roy_sim_A(n = 1500, seed = 1)
fit <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
roy_effects(fit)
#>              contrast         population   estimate        se
#> 1 ai_adopter vs no_ai          all (ATE) 0.54361774 0.1176464
#> 2 ai_adopter vs no_ai non-adopters (ATU) 0.09430907 0.1749609
#> 3 ai_adopter vs no_ai     adopters (ATT) 1.05032653 0.1337665
```
