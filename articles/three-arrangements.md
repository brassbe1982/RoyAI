# Three production arrangements (Model B)

Work is not only done with or without AI. Model B has three
arrangements: human-only (0), AI-augmented (1) and AI-dominant (2), each
with its own outcome equation.

``` r

library(RoyAI)
d <- roy_sim_B(n = 5000, seed = 1)
table(d$s)
#> 
#>    0    1    2 
#> 1767 2016 1217
```

`z1` shifts the cost of AI-augmented work and `z2` the cost of
AI-dominant work. Each alternative needs a variable of its own that
stays out of the outcome equations.

## Fit

[`roy()`](https://brassbe1982.github.io/RoyAI/reference/roy.md)
recognises the three-level choice. It fits a multinomial logit and then
one corrected regression per arrangement.

``` r

fit <- roy(y ~ x1 + x2, s ~ x1 + x2 + z1 + z2, data = d)
fit
#> RoyAI fit: Model B (multinomial: human_only / ai_augmented / ai_dominant), twostep, correction: dmf 
#> n = 5000 | regime sizes: 1767, 2016, 1217 | converged: TRUE 
#> 
#> sel1:(Intercept)          sel1:x1          sel1:x2          sel1:z1 
#>           0.0211           0.4163           0.2432           0.7792 
#>          sel1:z2 sel2:(Intercept)          sel2:x1          sel2:x2 
#>          -0.0271          -0.4366           0.6284          -0.0960 
#>          sel2:z1          sel2:z2   y0:(Intercept)            y0:x1 
#>           0.0668           0.7680           1.2492           0.4823 
#>            y0:x2            y0:m0            y0:m1            y0:m2 
#>           0.3423           0.6725           0.6134           0.2484 
#>   y1:(Intercept)            y1:x1            y1:x2            y1:m0 
#>           1.4331           0.8603           0.3509          -0.1250 
#>            y1:m1            y1:m2   y2:(Intercept)            y2:x1 
#>           0.5440           0.4211           1.7848           0.8921 
#>            y2:x2            y2:m0            y2:m1            y2:m2 
#>           0.0388           0.8670           0.5944           0.8263
```

## Effects between arrangements

``` r

eff <- roy_effects(fit)
eff
#>                       contrast       population    estimate        se
#> 1   ai_augmented vs human_only              all  0.18699665 0.3029411
#> 2   ai_augmented vs human_only   S = human_only -0.70116804 0.3617046
#> 3   ai_augmented vs human_only S = ai_augmented  0.50803416 0.3890004
#> 4   ai_augmented vs human_only  S = ai_dominant  0.94519784 0.5665653
#> 5    ai_dominant vs human_only              all  0.38253802 0.3985060
#> 6    ai_dominant vs human_only   S = human_only  0.22802168 0.5589045
#> 7    ai_dominant vs human_only S = ai_augmented  0.07340223 0.5917517
#> 8    ai_dominant vs human_only  S = ai_dominant  1.11919809 0.4206089
#> 9  ai_dominant vs ai_augmented              all  0.19554137 0.3669013
#> 10 ai_dominant vs ai_augmented   S = human_only  0.92918971 0.6672640
#> 11 ai_dominant vs ai_augmented S = ai_augmented -0.43463193 0.4436486
#> 12 ai_dominant vs ai_augmented  S = ai_dominant  0.17400024 0.3665409
```

The simulation keeps all three potential outcomes, so the population
contrasts can be checked. Compare the gaps with the standard errors
above: at this sample size the estimates are noisy.

``` r

with(d, c("1 vs 0" = mean(y1 - y0), "2 vs 0" = mean(y2 - y0), "2 vs 1" = mean(y2 - y1)))
#>       1 vs 0       2 vs 0       2 vs 1 
#>  0.345806515  0.004487148 -0.341319366
```

## Counterfactual means

What would AI-augmented workers have earned in human-only work?
Counterfactual means need many observations, so this block refits the
model on a larger sample.

``` r

big <- roy_sim_B(n = 40000, seed = 1)
fit_big <- roy(y ~ x1 + x2, s ~ x1 + x2 + z1 + z2, data = big)
i <- big$s == 1
c(estimate = mean(roy_potential(fit_big, regime = 0, given = 1)[i]),
  truth    = mean(big$y0[i]))
#>  estimate     truth 
#> 0.9906562 0.9268264
```

## Diagnostics

``` r

roy_diagnostics(fit)
#> RoyAI diagnostics
#> =================
#> Convergence: TRUE
#> No selection on unobservables (H0: y0:m0, y0:m1, y0:m2, y1:m0, y1:m1, y1:m2, y2:m0, y2:m1, y2:m2 = 0): Wald = 206.29, df = 9, p = 1.59e-39
#> Exclusion restrictions (z1, z2): LR = 994.9, df = 4, p = 4.6e-214
#> Overlap: 0.4% of observations with a regime probability outside [0.02, 0.98]
#>                min   q05 median   q95   max
#> human_only   0.030 0.119  0.339 0.646 0.918
#> ai_augmented 0.017 0.131  0.390 0.717 0.893
#> ai_dominant  0.010 0.054  0.205 0.559 0.862
#> 
#> No flags raised.
```

The correction terms are functions of the same three probabilities, so
they are often close to collinear. The diagnostics report the condition
numbers. Read the pairwise effects with their standard errors, and give
less weight to a single correction coefficient.

The default correction is Dubin and McFadden’s in the form of
Bourguignon, Fournier and Gurgand (2007). With `correction = "lee"` only
the own-arrangement means are identified, and counterfactual means are
returned as `NA`.
