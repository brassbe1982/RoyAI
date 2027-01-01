# Copula families shipped with roy_copula

Character vector of the dependence families implemented in `roy_copula`
(registered for
[`roy()`](https://brassbe1982.github.io/RoyAI/reference/roy.md) at load
time by
[`roy_copula_register()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_register.md)).

## Format

A character vector of length 5.

## Value

`roy_copula_families` is an object, not a function: a character vector
of length 5 with the names of the copula families (`"gaussian"`, `"t"`,
`"clayton"`, `"gumbel"`, `"frank"`). Each name is a valid value of the
`family` argument of
[`roy_copula_fit()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_fit.md).

## Examples

``` r
roy_copula_families
#> [1] "gaussian" "t"        "clayton"  "gumbel"   "frank"   
```
