# Register the copula families with the RoyAI core (called from .onLoad)

Register the copula families with the RoyAI core (called from .onLoad)

## Usage

``` r
roy_copula_register()
```

## Value

The names of the registered dependence families, invisibly; called for
its side effect of registering the copula families.

## Examples

``` r
roy_copula_register()
roy_dependence_families()
#> [1] "gaussian"     "independence" "clayton"      "gumbel"       "frank"       
#> [6] "t"           
```
