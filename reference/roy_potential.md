# Potential outcomes

Returns \\E\[Y_s \mid X\]\\ (`given = NULL`) or \\E\[Y_s \mid X, Z, S =
k\]\\ (`given = k`) for every row. With `regime != given` this is the
counterfactual mean that the Roy model is built to recover: what an
adopter would have earned without AI, and so on.

## Usage

``` r
roy_potential(fit, regime, given = NULL, newdata = NULL, coef_list = NULL)
```

## Arguments

- fit:

  A `roy_fit` object.

- regime:

  Potential outcome to predict (0-based regime code).

- given:

  Conditioning regime, or `NULL` for the unconditional mean.

- newdata:

  Optional data frame (defaults to the estimation sample).

- coef_list:

  Internal: coefficient list to use instead of `fit$coef`.

## Value

Numeric vector.

## Details

For Model A with a non-Gaussian dependence family the conditional mean
is integrated numerically from the family's h-function. For Model B the
counterfactual means require `correction = "dmf"`; with Lee's correction
only own-regime conditional means are identified and `NA` is returned.

## Examples

``` r
dat <- roy_sim_A(n = 1500, seed = 1)
fit <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
head(roy_potential(fit, regime = 1))           # E[Y1 | X]
#>         1         2         3         4         5         6 
#> 1.3581843 1.6225284 0.8910799 2.6355457 2.0442002 1.2189559 
head(roy_potential(fit, regime = 1, given = 0)) # E[Y1 | X, Z, D = 0]
#>         1         2         3         4         5         6 
#> 0.8814293 1.4697962 0.7849709 2.2851968 1.9231780 1.0585293 
```
