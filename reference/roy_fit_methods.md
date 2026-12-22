# Methods for fitted Roy models

Methods for fitted Roy models

## Usage

``` r
# S3 method for class 'roy_fit'
coef(object, part = "all", ...)

# S3 method for class 'roy_fit'
vcov(object, ...)

# S3 method for class 'roy_fit'
logLik(object, ...)

# S3 method for class 'roy_fit'
nobs(object, ...)

# S3 method for class 'roy_fit'
summary(object, ...)

# S3 method for class 'summary.roy_fit'
print(x, ...)

# S3 method for class 'roy_fit'
print(x, ...)

# S3 method for class 'roy_fit'
predict(
  object,
  newdata = NULL,
  type = c("potential", "observed", "propensity"),
  ...
)
```

## Arguments

- object, x:

  A `roy_fit` object.

- part:

  For [`coef()`](https://rdrr.io/r/stats/coef.html): `"all"`
  (natural-scale parameter vector) or one of `"selection"`, `"outcome"`,
  `"sigma"`, `"dependence"`, `"correction"`.

- ...:

  Unused.

- newdata:

  Optional data frame.

- type:

  For [`predict()`](https://rdrr.io/r/stats/predict.html): `"observed"`
  (\\E\[Y \mid X, Z, S\]\\ for the observed regime; needs the selection
  variable), `"potential"` (matrix of unconditional potential outcomes)
  or `"propensity"`.

## Value

[`coef()`](https://rdrr.io/r/stats/coef.html) a named numeric vector,
[`vcov()`](https://rdrr.io/r/stats/vcov.html) a matrix,
[`logLik()`](https://rdrr.io/r/stats/logLik.html) an object of class
`logLik`, [`nobs()`](https://rdrr.io/r/stats/nobs.html) an integer,
[`summary()`](https://rdrr.io/r/base/summary.html) an object of class
`summary.roy_fit`, [`predict()`](https://rdrr.io/r/stats/predict.html) a
numeric vector or matrix of predictions; the `print` methods return
their argument invisibly.

## Examples

``` r
dat <- roy_sim_A(n = 1500, seed = 1)
fit <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
coef(fit)
#> sel:(Intercept)          sel:x1          sel:x2           sel:z  y0:(Intercept) 
#>      -0.2107447       0.3734848       0.1665153       0.7697137       0.9552438 
#>           y0:x1           y0:x2  y1:(Intercept)           y1:x1           y1:x2 
#>       0.4798872       0.2958601       1.4907425       0.7176186       0.3169967 
#>          sigma0          sigma1            rho0            rho1 
#>       0.9848137       1.1895009      -0.3301261       0.3193745 
sqrt(diag(vcov(fit)))[1:3]
#> sel:(Intercept)          sel:x1          sel:x2 
#>      0.05088269      0.03750990      0.07277265 
logLik(fit); nobs(fit)
#> 'log Lik.' -2982.871 (df=14)
#> [1] 1500
head(predict(fit))
#>          no_ai ai_adopter
#> [1,] 0.9504768  1.3581843
#> [2,] 1.0433719  1.6225284
#> [3,] 0.5542364  0.8910799
#> [4,] 1.7207987  2.6355457
#> [5,] 1.4092305  2.0442002
#> [6,] 0.8573717  1.2189559
```
