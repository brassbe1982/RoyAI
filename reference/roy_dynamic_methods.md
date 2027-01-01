# Methods for Model E fits

Methods for Model E fits

## Usage

``` r
# S3 method for class 'roy_dynamic'
coef(object, ...)

# S3 method for class 'roy_dynamic'
vcov(object, ...)

# S3 method for class 'roy_dynamic'
logLik(object, ...)

# S3 method for class 'roy_dynamic'
nobs(object, ...)

# S3 method for class 'roy_dynamic'
print(x, ...)

# S3 method for class 'roy_dynamic'
summary(object, ...)

# S3 method for class 'summary.roy_dynamic'
print(x, ...)
```

## Arguments

- object, x:

  a `"roy_dynamic"` fit

- ...:

  unused

## Value

[`coef()`](https://rdrr.io/r/stats/coef.html) a named numeric vector,
[`vcov()`](https://rdrr.io/r/stats/vcov.html) a matrix,
[`logLik()`](https://rdrr.io/r/stats/logLik.html) an object of class
`logLik`, [`nobs()`](https://rdrr.io/r/stats/nobs.html) an integer,
[`summary()`](https://rdrr.io/r/base/summary.html) an object of class
`summary.roy_dynamic`; the `print` methods return their argument
invisibly.

## Examples

``` r
set.seed(2)
p <- roy_dynamic_sim(300, n_periods = 5)
fit <- roy_dynamic(p, cost = ~ x, method = "ccp")
coef(fit)
#>              mu0           sigma0             mu_k             sd_k 
#>       1.00609260       0.29794163       0.04715489       0.22344392 
#>          sigma_e              psi cost:(Intercept)           cost:x 
#>       0.31395145       0.05347107       0.11064943       0.10073669 
#>           lambda 
#>       0.09782809 
summary(fit)
#> Model E: dynamic Roy model with learning (CCP)
#> N = 300 workers, 5 periods, beta = 0.95 (fixed), AI share 54.5%, logLik -1146.21
#>              mu0           sigma0             mu_k             sd_k 
#>           1.0061           0.2979           0.0472           0.2234 
#>          sigma_e              psi cost:(Intercept)           cost:x 
#>           0.3140           0.0535           0.1106           0.1007 
#>           lambda 
#>           0.0978 
#> 
#>                  Estimate Std. Error z value Pr(>|z|)    
#> mu0              1.006093   0.011409  88.186  < 2e-16 ***
#> sigma0           0.297942   0.008067  36.932  < 2e-16 ***
#> mu_k             0.047155   0.024282   1.942   0.0521 .  
#> sd_k             0.223444   0.019754  11.311  < 2e-16 ***
#> sigma_e          0.313951   0.009776  32.114  < 2e-16 ***
#> psi              0.053471   0.009356   5.715  1.1e-08 ***
#> cost:(Intercept) 0.110649   0.007364  15.027  < 2e-16 ***
#> cost:x           0.100737   0.009362  10.761  < 2e-16 ***
#> lambda           0.097828   0.007178  13.629  < 2e-16 ***
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
#> 
#> Stage-2 (CCP) standard errors are conditional on stage 1.
```
