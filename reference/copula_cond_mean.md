# Conditional mean `E[U_j | W = w]` for a copula with `N(0, sigma^2)` margin

Uses `E[Z | w] = int_0^inf (1 - G(z|w)) dz - int_-inf^0 G(z|w) dz` with
`G(z|w) = dC(Phi(z), w)/dw`, Simpson's rule on `z` in `[-9, 9]`.

## Usage

``` r
copula_cond_mean(w, cp, sigma = 1)
```

## Arguments

- w:

  selection uniforms

- cp:

  copula parameter list from copula_par()

- sigma:

  outcome error sd

## Value

A numeric vector of conditional means, one per element of `w`.

## Examples

``` r
cp <- copula_par("gaussian", tau = 0.4)
copula_cond_mean(c(0.1, 0.5, 0.9), cp, sigma = 1.3)
#> [1] -9.792602e-01  4.156675e-16  9.792602e-01
```
