# Treatment effects: ATE, ATT, ATU, MTE and LATE

Who gains from working with AI, and are they the ones who adopt it? This
guide reads the answers off a fitted Roy model and compares them with a
known truth.

``` r

library(RoyAI)
beta <- list(c(0.5, 0.3), c(1, 0.5)); gamma <- c(0.2, 0.3, 0.8, 0.6)
sigma <- c(0.8, 1); tau <- c(-0.3, 0.4)
set.seed(4)
d <- roy_copula_sim(3000, beta, gamma, sigma, tau, family = "gaussian")
fit <- roy_copula_fit(y ~ x1, s ~ x1 + z1 + z2, d, family = "gaussian")
```

## Average effects

``` r

roy_te(fit)
#>   parameter   estimate         se
#> 1       ATE  0.4854178 0.05911465
#> 2       ATT  0.9292070 0.07623958
#> 3       ATU -0.3051971 0.07744043
```

The population values at the true parameters:

``` r

set.seed(5)
cov <- data.frame(x1 = rnorm(20000), z1 = rnorm(20000), z2 = rbinom(20000, 1, 0.5))
truth <- roy_te_truth(beta, gamma, sigma, tau, "gaussian",
                      covariates = cov, instrument = "z2")
truth
#>        ATE        ATT        ATU       LATE 
#>  0.4991651  0.9349455 -0.2806856  0.2200168
```

Adopters gain more than non-adopters would (ATT above ATU). That is
sorting on gains, and it comes from $`\tau_1 > 0`$ and $`\tau_0 < 0`$ in
this design. The raw gap between adopters and non-adopters mixes the
effect with selection:

``` r

with(d, mean(y[s == 1]) - mean(y[s == 0]))
#> [1] 0.6118902
```

## The marginal treatment effect

[`roy_mte()`](https://brassbe1982.github.io/RoyAI/reference/roy_mte.md)
gives the effect for workers at each level $`u`$ of unobserved
resistance to AI adoption. A declining curve means that the most willing
adopters gain most.

``` r

m <- roy_mte(fit)
plot(m$u, m$mte, type = "n", ylim = range(m$lower, m$upper),
     xlab = "Unobserved resistance to adoption (u)", ylab = "MTE")
polygon(c(m$u, rev(m$u)), c(m$lower, rev(m$upper)), col = "#EEF2F8", border = NA)
lines(m$u, m$mte, lwd = 2, col = "#1F2F4D")
abline(h = 0, lty = 3)
```

![Marginal treatment effect falling as resistance to adoption rises,
with a 95 percent band.](treatment-effects_files/figure-html/mte-1.png)

## A local effect for an instrument

[`roy_late()`](https://brassbe1982.github.io/RoyAI/reference/roy_late.md)
averages the gain over the workers who adopt because `z2` moves from 0
to 1.

``` r

roy_late(fit, "z2", data = d)
#>        parameter  estimate         se
#> 1           LATE 0.2033794 0.05825111
#> 2 complier_share 0.1662893 0.01343183
truth
#>        ATE        ATT        ATU       LATE 
#>  0.4991651  0.9349455 -0.2806856  0.2200168
```

## Before you report an effect

- The estimates lean on the exclusion restriction. Without a variable
  that moves adoption and not earnings, only the functional form
  identifies them.
- The MTE at values of $`u`$ outside the range of the fitted
  propensities is an extrapolation.
- For a Model A or B fit from
  [`roy()`](https://brassbe1982.github.io/RoyAI/reference/roy.md), use
  [`roy_effects()`](https://brassbe1982.github.io/RoyAI/reference/roy_effects.md)
  and
  [`roy_diagnostics()`](https://brassbe1982.github.io/RoyAI/reference/roy_diagnostics.md).
