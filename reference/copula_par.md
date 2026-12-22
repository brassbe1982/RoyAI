# Map Kendall's tau to native copula parameters

Map Kendall's tau to native copula parameters

## Usage

``` r
copula_par(family, tau, nu = NULL)
```

## Arguments

- family:

  one of roy_copula_families

- tau:

  Kendall's tau in (-1, 1)

- nu:

  degrees of freedom (t copula only)

## Value

list(family, theta, rot, nu, tau)

## Examples

``` r
cp <- copula_par("clayton", tau = 0.4)
str(cp)
#> List of 5
#>  $ family: chr "clayton"
#>  $ tau   : num 0.4
#>  $ rot   : num 0
#>  $ nu    : NULL
#>  $ theta : num 1.33
copula_par("t", tau = -0.2, nu = 5)$theta
#> [1] -0.309017
```
