# Gaussian dependence (the classical normal Roy / switching model)

With Gaussian margins this reproduces the textbook normal endogenous
switching likelihood exactly; `theta` is the correlation \\\rho\\.

## Usage

``` r
roy_dep_gaussian()
```

## Value

A
[`roy_dependence()`](https://brassbe1982.github.io/RoyAI/reference/roy_dependence.md)
object.

## Examples

``` r
g <- roy_dep_gaussian()
g
#> <roy_dependence> gaussian with 1 parameter(s): rho 
g$h(0.5, 0.3, 0.4)
#> [1] 0.5905139
```
