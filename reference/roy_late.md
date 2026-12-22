# Local average treatment effect for an instrument shift (binary model)

Compares the propensity score under `data_from` and `data_to` (same
people, instrument changed, e.g. AI access z2 from 0 to 1). The LATE is
the average gain among compliers,
`LATE = sum_i [(P1_i - P0_i) x_i' dbeta + G(P1_i) - G(P0_i)] / sum_i (P1_i - P0_i)`
with `G(P) = E[(U_1 - U_0) 1{U_S <= P}]`.

## Usage

``` r
roy_late(fit, instrument, from = 0, to = 1, data = NULL, se = TRUE)
```

## Arguments

- fit:

  binary "roy_copula" fit

- instrument:

  name of the instrument column

- from, to:

  values of the instrument

- data:

  the estimation data (required)

- se:

  compute delta-method standard errors

## Value

A data frame with columns `parameter` (the LATE and the complier share),
`estimate` and, if `se = TRUE`, `se`.

## Examples

``` r
set.seed(2)
d <- roy_copula_sim(1500, list(c(0.5, 0.3), c(1, 0.5)), c(0.2, 0.3, 0.8, 0.6),
                    c(0.8, 1), c(-0.4, 0.5), "clayton")
fit <- roy_copula_fit(y ~ x1, s ~ x1 + z1 + z2, d, family = "clayton")
roy_late(fit, "z2", data = d)
#>        parameter  estimate         se
#> 1           LATE 0.3121402 0.06299677
#> 2 complier_share 0.1635126 0.01639455
```
