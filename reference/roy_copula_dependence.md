# Copula families in the core plug-in format

Builds
[`roy_dependence()`](https://brassbe1982.github.io/RoyAI/reference/roy_dependence.md)
objects for the Clayton, Gumbel, Frank and Student-t copulas so that
`roy(..., dependence = "clayton")` estimates Model A through the core.
The dependence parameter is Kendall's tau (t copula: tau and nu), so
families are directly comparable. Negative tau for Clayton/Gumbel uses
the 90-degree rotation; the core simulator assumes exchangeable copulas,
so simulate rotated cases with
[`roy_copula_sim()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_sim.md).

## Usage

``` r
roy_copula_dependence()
```

## Value

named list of roy_dependence objects

## Examples

``` r
deps <- roy_copula_dependence()
names(deps)
#> [1] "clayton" "gumbel"  "frank"   "t"      
deps$clayton
#> <roy_dependence> clayton with 1 parameter(s): tau 
```
