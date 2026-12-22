# Register an estimation method

Extension modules (e.g. a copula likelihood for Model B) can register an
estimator under a `(model, method)` key. The fitter receives a
[`roy_spec()`](https://brassbe1982.github.io/RoyAI/reference/roy_spec.md)
object plus `...` and must return an object inheriting from `roy_fit`
(see `PLUGIN_CONTRACT.md` in the package sources).

## Usage

``` r
roy_register_method(model, method, fitter, overwrite = FALSE)

roy_methods()
```

## Arguments

- model:

  `"A"` or `"B"`.

- method:

  Method name, e.g. `"copula_ml"`.

- fitter:

  Function `fitter(spec, ...)`.

- overwrite:

  Replace an existing registration?

## Value

The fitter, invisibly.

## Examples

``` r
# a toy method that refits the specification with the built-in two-step
# estimator; a real plug-in would implement its own estimator here
my_twostep <- function(spec, ...)
  roy(spec$outcome, spec$selection, data = spec$data, method = "twostep")
roy_register_method("A", "my_twostep", my_twostep, overwrite = TRUE)
roy_methods()
#> [1] "A:my_twostep"
dat <- roy_sim_A(n = 800, seed = 1)
fit <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat, method = "my_twostep")
coef(fit)[1:3]
#> sel:(Intercept)          sel:x1          sel:x2 
#>      -0.1880155       0.4351272       0.1202376 
```
