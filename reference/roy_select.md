# Estimate the selection equation

Model A uses a probit, \\D = 1(Z'\gamma + U_D \> 0)\\ with \\U_D \sim
N(0,1)\\. Model B uses a multinomial logit, \\S = \arg\max_s
\\Z'\gamma_s + \varepsilon_s\\\\ with i.i.d. Gumbel \\\varepsilon_s\\
and \\\gamma_0 = 0\\ (human-only is the base).

## Usage

``` r
roy_select(spec, control = list())
```

## Arguments

- spec:

  A
  [`roy_spec()`](https://brassbe1982.github.io/RoyAI/reference/roy_spec.md)
  object.

- control:

  List passed to [`stats::optim()`](https://rdrr.io/r/stats/optim.html)
  for the multinomial logit.

## Value

An object of class `roy_selection` with `coef` (vector for Model A,
`ncol(Z)` x `(J-1)` matrix for Model B), `vcov`, `prob` (n x J matrix of
fitted choice probabilities), `loglik` and `type`.

## Examples

``` r
dat <- roy_sim_A(n = 1000, seed = 1)
spec <- roy_spec(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
sel <- roy_select(spec)
sel
#> <roy_selection> probit | logLik -497.521 | converged: TRUE 
#> (Intercept)          x1          x2           z 
#>     -0.2908      0.3862      0.1632      0.8395 
```
