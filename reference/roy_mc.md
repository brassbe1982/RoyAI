# Monte Carlo experiments

Repeats `sim()` and `fit()` `R` times and summarizes bias, standard
deviation, RMSE, mean estimated standard error and coverage of nominal
`level` Wald intervals for every parameter present in `truth`.

## Usage

``` r
roy_mc(
  sim,
  fit,
  R = 100,
  truth = NULL,
  level = 0.95,
  seed = NULL,
  progress = FALSE
)
```

## Arguments

- sim:

  Function of no arguments returning a data set.

- fit:

  Function taking a data set and returning a `roy_fit`.

- R:

  Number of replications.

- truth:

  Named true parameter vector; defaults to `attr(sim(), "truth")`.

- level:

  Confidence level for coverage.

- seed:

  Optional seed.

- progress:

  Print a progress dot every 10 replications?

## Value

An object of class `roy_mc` with `summary` (data frame), `estimates` and
`se` (R x p matrices) and `failures`.

## Examples

``` r
# \donttest{
mc <- roy_mc(function() roy_sim_A(1000),
             function(d) roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = d), R = 20)
mc
#> RoyAI Monte Carlo: 20 replications, 0 failed; coverage at 0.95 
#>        parameter truth   mean   bias    sd  rmse mean_se coverage
#>  sel:(Intercept)  -0.2 -0.201 -0.001 0.066 0.064   0.064     0.90
#>           sel:x1   0.4  0.430  0.030 0.036 0.046   0.048     1.00
#>           sel:x2   0.2  0.207  0.007 0.081 0.079   0.090     1.00
#>            sel:z   0.8  0.790 -0.010 0.060 0.059   0.054     1.00
#>   y0:(Intercept)   1.0  1.038  0.038 0.057 0.067   0.090     1.00
#>            y0:x1   0.5  0.511  0.011 0.045 0.045   0.048     0.90
#>            y0:x2   0.3  0.288 -0.012 0.066 0.065   0.086     1.00
#>   y1:(Intercept)   1.4  1.370 -0.030 0.146 0.145   0.131     0.90
#>            y1:x1   0.8  0.800  0.000 0.072 0.070   0.062     0.95
#>            y1:x2   0.3  0.287 -0.013 0.123 0.120   0.110     1.00
#>           sigma0   1.0  0.989 -0.011 0.035 0.036   0.033     0.95
#>           sigma1   1.2  1.214  0.014 0.056 0.056   0.048     0.90
#>             rho0  -0.3 -0.263  0.037 0.095 0.099   0.117     1.00
#>             rho1   0.4  0.432  0.032 0.100 0.102   0.104     0.90
# }
```
