# Register or look up a dependence family

`roy_register_dependence()` adds a family to the package registry so
that `roy(..., dependence = "name")` can use it. This is how the copula
module plugs into the core estimators.

## Usage

``` r
roy_register_dependence(family, overwrite = FALSE)

roy_get_dependence(name)

roy_dependence_families()
```

## Arguments

- family:

  A
  [`roy_dependence()`](https://brassbe1982.github.io/RoyAI/reference/roy_dependence.md)
  object.

- overwrite:

  Replace an existing family of the same name?

- name:

  Family name to look up.

## Value

`roy_register_dependence()` returns the family invisibly;
`roy_get_dependence()` returns the family; `roy_dependence_families()`
returns the registered names.

## Examples

``` r
g <- roy_dep_gaussian()
g$name <- "gaussian_copy"
roy_register_dependence(g, overwrite = TRUE)
"gaussian_copy" %in% roy_dependence_families()
#> [1] TRUE
roy_get_dependence("gaussian_copy")
#> <roy_dependence> gaussian_copy with 1 parameter(s): rho 
```
