# Learning to work with AI (Model E)

In Model E workers do not know how well they work with AI. They learn it
from their own AI earnings, and they get better by doing. Trying AI
therefore has value beyond this period’s pay.

``` r

library(RoyAI)
set.seed(2)
p <- roy_dynamic_sim(600, n_periods = 8, psi = 0.05)
head(p)
#>      id t s         y          x        y0        y1     kappa            m n
#> 1     1 1 1 0.8618622 -0.8969145 0.7458267 0.8618622 -0.278768  0.000000000 0
#> 601   1 2 1 0.5926128 -0.8969145 0.3584571 0.5926128 -0.228768 -0.006613852 1
#> 1201  1 3 0 0.9681748 -0.8969145 0.9681748 0.9658982 -0.178768 -0.073117720 2
#> 1801  1 4 0 0.6974604 -0.8969145 0.6974604 0.8193552 -0.178768 -0.073117720 2
#> 2401  1 5 0 1.0264662 -0.8969145 1.0264662 0.4453623 -0.178768 -0.073117720 2
#> 3001  1 6 1 0.7667275 -0.8969145 1.2311749 0.7667275 -0.178768 -0.073117720 2
round(tapply(p$s, p$t, mean), 2)   # share using AI, by period
#>    1    2    3    4    5    6    7    8 
#> 0.72 0.70 0.64 0.64 0.61 0.62 0.62 0.60
```

The data are a balanced panel in long form: a worker identifier, a
period, the choice (0 human-only, 1 AI), earnings, and time-invariant
covariates that shift the cost of AI use.

## Estimate

Two estimators are available. Conditional choice probabilities (`"ccp"`)
are fast. The nested fixed point (`"nfxp"`) solves the model inside the
likelihood and gives full-information standard errors.

``` r

fit <- roy_dynamic(p, cost = ~ x, method = "ccp")
fit
#> Model E: dynamic Roy model with learning (CCP)
#> N = 600 workers, 8 periods, beta = 0.95 (fixed), AI share 64.2%, logLik -3057.37
#>              mu0           sigma0             mu_k             sd_k 
#>           1.0006           0.2999           0.0182           0.2433 
#>          sigma_e              psi cost:(Intercept)           cost:x 
#>           0.2990           0.0454           0.0982           0.1139 
#>           lambda 
#>           0.0961
```

The simulation used `psi = 0.05` for learning by doing, `lambda = 0.1`
for the logit scale and costs of `0.1 + 0.1 x`.

The discount factor `beta` is fixed by the user (0.95 by default),
because it is not identified jointly with the payoffs. Report results
for more than one value.

## Effects over time

``` r

eff <- roy_dynamic_effects(fit)
eff
#>   t  share_ai        ATE        ATT         ATU    naive_gap
#> 1 1 0.7233333 0.01819039 0.01819039  0.01819039 -0.005176815
#> 2 2 0.6983333 0.05366268 0.09091617 -0.03257606  0.060577413
#> 3 3 0.6366667 0.08446090 0.15584140 -0.04061871  0.131825404
#> 4 4 0.6383333 0.11158048 0.19449727 -0.03476572  0.232850145
#> 5 5 0.6066667 0.14059666 0.25340851 -0.03340128  0.225479591
#> 6 6 0.6183333 0.16598267 0.29090933 -0.03640943  0.325476653
#> 7 7 0.6200000 0.19722045 0.33400647 -0.02595673  0.359306176
#> 8 8 0.5983333 0.22625751 0.38861947 -0.01560117  0.376633418
#>   option_value_adopters p_dynamic  p_myopic
#> 1            0.70046083 0.7460690 0.3252405
#> 2            0.50119332 0.6758477 0.4005050
#> 3            0.33769634 0.6451290 0.4568698
#> 4            0.27415144 0.6267384 0.4916445
#> 5            0.17857143 0.6134992 0.5273600
#> 6            0.16442049 0.6045467 0.5527067
#> 7            0.14247312 0.6057435 0.5821394
#> 8            0.07520891 0.6052344 0.6052344
```

`option_value_adopters` is the share of adopters whose expected net gain
in the current period is negative. They use AI for what it teaches them.
The last columns compare the fitted forward-looking model with a myopic
worker at the same states.
