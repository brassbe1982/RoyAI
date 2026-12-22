# Specify a generalized Roy model

Builds the design matrices shared by all RoyAI estimators. The number of
distinct values of the selection variable decides the model: two values
give Model A (binary AI adoption), three or more give Model B
(multinomial production arrangements; by convention 0 = human-only, 1 =
AI-augmented, 2 = AI-dominant).

## Usage

``` r
roy_spec(outcome, selection, data, regimes = NULL)
```

## Arguments

- outcome:

  Formula for the potential outcomes, e.g. `y ~ x1 + x2`. The same
  regressors enter every regime equation (\\Y_s = X'\beta_s + U_s\\).

- selection:

  Formula for selection, e.g. `d ~ x1 + x2 + z1`. Variables that appear
  here but not in `outcome` are the exclusion restrictions.

- data:

  A data frame.

- regimes:

  Optional labels for the regimes, in order.

## Value

An object of class `roy_spec`.

## Examples

``` r
dat <- roy_sim_A(n = 500, seed = 1)
roy_spec(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
#> <roy_spec> Model A | 500 obs | 2 regimes: no_ai (n=265), ai_adopter (n=235) 
#>   outcome:   y ~ x1 + x2 
#>   selection: d ~ x1 + x2 + z 
#>   excluded from outcome: z 
```
