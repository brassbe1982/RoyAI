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
# few replications of the fast two-step estimator; use R = 500 or more in research
mc <- roy_mc(function() roy_sim_A(500),
             function(d) roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = d, method = "twostep"),
             R = 10, seed = 1)
mc
#> RoyAI Monte Carlo: 10 replications, 0 failed; coverage at 0.95 
#>        parameter truth   mean   bias    sd  rmse mean_se coverage
#>  sel:(Intercept)  -0.2 -0.162  0.038 0.092 0.095   0.090      0.9
#>           sel:x1   0.4  0.410  0.010 0.051 0.050   0.068      1.0
#>           sel:x2   0.2  0.121 -0.079 0.131 0.148   0.128      0.9
#>            sel:z   0.8  0.828  0.028 0.067 0.069   0.079      1.0
#>   y0:(Intercept)   1.0  0.995 -0.005 0.165 0.156   0.125      0.9
#>            y0:x1   0.5  0.500  0.000 0.041 0.039   0.064      1.0
#>            y0:x2   0.3  0.366  0.066 0.107 0.121   0.120      0.9
#>   y1:(Intercept)   1.4  1.429  0.029 0.106 0.105   0.187      1.0
#>            y1:x1   0.8  0.804  0.004 0.080 0.076   0.086      1.0
#>            y1:x2   0.3  0.282 -0.018 0.120 0.115   0.155      1.0
#>           sigma0   1.0  0.979 -0.021 0.045 0.047     NaN      NaN
#>           sigma1   1.2  1.197 -0.003 0.064 0.061     NaN      NaN
#>             rho0  -0.3 -0.249  0.051 0.226 0.221     NaN      NaN
#>             rho1   0.4  0.395 -0.005 0.120 0.114     NaN      NaN
```
