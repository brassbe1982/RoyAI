# Methods for Model D fits

Methods for Model D fits

## Usage

``` r
# S3 method for class 'roy_continuous'
coef(object, ...)

# S3 method for class 'roy_continuous'
vcov(object, ...)

# S3 method for class 'roy_continuous'
logLik(object, ...)

# S3 method for class 'roy_continuous'
nobs(object, ...)

# S3 method for class 'roy_continuous'
print(x, ...)

# S3 method for class 'roy_continuous'
summary(object, ...)

# S3 method for class 'summary.roy_continuous'
print(x, ...)
```

## Arguments

- object, x:

  a `"roy_continuous"` fit

- ...:

  unused

## Value

[`coef()`](https://rdrr.io/r/stats/coef.html) a named numeric vector,
[`vcov()`](https://rdrr.io/r/stats/vcov.html) a matrix,
[`logLik()`](https://rdrr.io/r/stats/logLik.html) an object of class
`logLik`, [`nobs()`](https://rdrr.io/r/stats/nobs.html) an integer,
[`summary()`](https://rdrr.io/r/base/summary.html) an object of class
`summary.roy_continuous` (a coefficient table); the `print` methods
return their argument invisibly.

## Examples

``` r
set.seed(1)
d <- roy_continuous_sim(600, tau = 0.4)
fit <- roy_continuous(y ~ x1, a ~ x1 + z1 + z2, d, family = "gaussian")
coef(fit)
#>  beta:(Intercept)           beta:x1            beta:a       beta:I(a^2) 
#>         1.0377790         0.5005636         0.8116594        -0.5668646 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>         0.6336922         0.3193035         0.7462886         0.5343156 
#> alpha:(Intercept)           alpha:a               tau 
#>        -0.4020176         0.4022157         0.4016409 
summary(fit)
#> Model D: copula Roy model for continuous AI-use intensity
#> family gaussian, link exp, n = 600 (users 71.2%), logLik -728.35, regular maximum
#>  beta:(Intercept)           beta:x1            beta:a       beta:I(a^2) 
#>            1.0378            0.5006            0.8117           -0.5669 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.6337            0.3193            0.7463            0.5343 
#> alpha:(Intercept)           alpha:a               tau 
#>           -0.4020            0.4022            0.4016 
#> 
#>                   Estimate Std. Error z value Pr(>|z|)    
#> beta:(Intercept)   1.03778    0.06096  17.025  < 2e-16 ***
#> beta:x1            0.50056    0.03453  14.497  < 2e-16 ***
#> beta:a             0.81166    0.30974   2.620  0.00878 ** 
#> beta:I(a^2)       -0.56686    0.37810  -1.499  0.13381    
#> gamma:(Intercept)  0.63369    0.05744  11.033  < 2e-16 ***
#> gamma:x1           0.31930    0.04222   7.562 3.97e-14 ***
#> gamma:z1           0.74629    0.04116  18.131  < 2e-16 ***
#> gamma:z2           0.53432    0.07323   7.296 2.95e-13 ***
#> alpha:(Intercept) -0.40202    0.05049  -7.963 1.68e-15 ***
#> alpha:a            0.40222    0.07394   5.440 5.33e-08 ***
#> tau                0.40164    0.03235  12.414  < 2e-16 ***
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
logLik(fit); nobs(fit)
#> 'log Lik.' -728.3483 (df=11)
#> [1] 600
```
