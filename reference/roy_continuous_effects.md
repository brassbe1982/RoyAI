# Treatment effects for Model D

Computes, from a
[`roy_continuous()`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous.md)
fit,

- the average dose-response function `mu_bar(a) = E[Y(a)]` on `grid`;

- `TT(a)`: the effect of raising intensity by `delta` for workers
  currently at intensity `a`, `E[Y(a + delta) - Y(a) | A = a]`
  (monograph Section 5.4);

- `ATE(a)`: the same increase averaged over all workers;

- `TUT(a)`: the effect of moving current non-users from 0 to `a`,
  `E[Y(a) - Y(0) | A = 0]`. Conditioning on `A = a` integrates over the
  sample distribution of `(X, Z)` weighted by the density of intensity
  at `a`. Delta-method standard errors use the observed-information
  covariance.

## Usage

``` r
roy_continuous_effects(
  fit,
  a = c(0.2, 0.5, 0.8),
  delta = 0.1,
  grid = seq(0, 0.95, by = 0.05),
  se = TRUE
)
```

## Arguments

- fit:

  a `"roy_continuous"` fit

- a:

  intensities at which to evaluate TT, ATE and TUT

- delta:

  increase in intensity

- grid:

  intensity grid for the dose-response function

- se:

  compute delta-method standard errors

## Value

data.frame with columns `estimand`, `a`, `estimate`, `se`

## Examples

``` r
set.seed(1)
d <- roy_continuous_sim(600, tau = 0.4)
fit <- roy_continuous(y ~ x1, a ~ x1 + z1 + z2, d, family = "gaussian")
roy_continuous_effects(fit, a = c(0.2, 0.5), se = FALSE)
#>         estimand    a   estimate se
#> 1  dose_response 0.00 1.04351053 NA
#> 2  dose_response 0.05 1.08267634 NA
#> 3  dose_response 0.10 1.11900782 NA
#> 4  dose_response 0.15 1.15250498 NA
#> 5  dose_response 0.20 1.18316782 NA
#> 6  dose_response 0.25 1.21099634 NA
#> 7  dose_response 0.30 1.23599053 NA
#> 8  dose_response 0.35 1.25815040 NA
#> 9  dose_response 0.40 1.27747595 NA
#> 10 dose_response 0.45 1.29396717 NA
#> 11 dose_response 0.50 1.30762407 NA
#> 12 dose_response 0.55 1.31844665 NA
#> 13 dose_response 0.60 1.32643490 NA
#> 14 dose_response 0.65 1.33158884 NA
#> 15 dose_response 0.70 1.33390845 NA
#> 16 dose_response 0.75 1.33339373 NA
#> 17 dose_response 0.80 1.33004470 NA
#> 18 dose_response 0.85 1.32386134 NA
#> 19 dose_response 0.90 1.31484365 NA
#> 20 dose_response 0.95 1.30299165 NA
#> 21            TT 0.20 0.04666196 NA
#> 22            TT 0.50 0.01693655 NA
#> 23           ATE 0.20 0.05282271 NA
#> 24           ATE 0.50 0.01881083 NA
#> 25           TUT 0.20 0.10921476 NA
#> 26           TUT 0.50 0.18315974 NA
```
