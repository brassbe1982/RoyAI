# AI-use intensity as a dose (Model D)

Model D treats AI use as a matter of degree. Intensity `a` lies in
$`[0, 1)`$: it is exactly zero for non-users and positive for users, and
the outcome depends on it through a dose-response curve.

``` r

library(RoyAI)
set.seed(1)
d <- roy_continuous_sim(1500, tau = 0.4)
c(non_users = mean(d$a == 0), mean_intensity_users = mean(d$a[d$a > 0]))
#>            non_users mean_intensity_users 
#>            0.2706667            0.6793089
```

In this design the true dose part is $`0.8a - 0.4a^2`$, so returns
diminish.

## Fit

``` r

fit <- roy_continuous(y ~ x1, a ~ x1 + z1 + z2, data = d, family = "gaussian")
fit
#> Model D: copula Roy model for continuous AI-use intensity
#> family gaussian, link exp, n = 1500 (users 72.9%), logLik -1601.42, regular maximum
#>  beta:(Intercept)           beta:x1            beta:a       beta:I(a^2) 
#>            1.0086            0.4852            0.6223           -0.2445 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.5493            0.2896            0.8391            0.6443 
#> alpha:(Intercept)           alpha:a               tau 
#>           -0.5028            0.5045            0.4123
```

The dose defaults to a quadratic and can be changed with
`dose = ~ a + I(a^2) + I(a^3)`. The scale of the outcome error may also
depend on `a`.

## Dose-response

``` r

eff <- roy_continuous_effects(fit)
dr <- subset(eff, estimand == "dose_response")
set.seed(2)
cov <- data.frame(x1 = rnorm(5000), z1 = rnorm(5000), z2 = rbinom(5000, 1, 0.5))
tr <- subset(roy_continuous_truth(tau = 0.4, covariates = cov), estimand == "dose_response")
lo <- dr$estimate - 1.96 * dr$se; hi <- dr$estimate + 1.96 * dr$se
plot(dr$a, dr$estimate, type = "n", ylim = range(lo, hi, tr$truth),
     xlab = "AI-use intensity (a)", ylab = "Average outcome")
polygon(c(dr$a, rev(dr$a)), c(lo, rev(hi)), col = "#EEF2F8", border = NA)
lines(dr$a, dr$estimate, lwd = 2, col = "#1F2F4D")
lines(tr$a, tr$truth, lwd = 2, lty = 2, col = "#E0862B")
legend("topleft", c("estimate", "truth"), lwd = 2, lty = 1:2,
       col = c("#1F2F4D", "#E0862B"), bty = "n")
```

![Estimated and true average dose-response curves with a 95 percent
band.](ai-intensity_files/figure-html/dose-1.png)

## Effects at a given intensity

``` r

subset(eff, estimand != "dose_response")
#>    estimand   a   estimate          se
#> 21       TT 0.2 0.04305976 0.009074562
#> 22       TT 0.5 0.03292371 0.010334865
#> 23       TT 0.8 0.03079216 0.021254193
#> 24      ATE 0.2 0.05000560 0.009030290
#> 25      ATE 0.5 0.03533303 0.010147818
#> 26      ATE 0.8 0.02066046 0.021959810
#> 27      TUT 0.2 0.08098185 0.028194928
#> 28      TUT 0.5 0.15894794 0.046578435
#> 29      TUT 0.8 0.18352142 0.065774527
```

- `TT` is the effect of 0.1 more intensity for workers now at `a`.
- `ATE` is the same increase averaged over all workers.
- `TUT` is the effect of moving current non-users from 0 to `a`.
