# Dynamic treatment effects for Model E

By period, from a
[`roy_dynamic()`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic.md)
fit: the AI share; the average gain `E[kappa_it]` for everyone (ATE),
adopters (ATT) and non-adopters (ATU), estimated by posterior means
(unbiased under the model's rational expectations); the naive
cross-sectional earnings gap; the share of adopters whose expected net
current gain `m_it - c_i` is negative, who adopt for the option value of
learning and the human capital from doing (monograph Propositions
"prop:dyn"(b) and "prop:experiment"); and the predicted AI share of the
fitted forward-looking model versus a myopic worker (`beta = 0`) at the
same states.

## Usage

``` r
roy_dynamic_effects(fit)
```

## Arguments

- fit:

  a `"roy_dynamic"` fit

## Value

data.frame, one row per period

## Examples

``` r
set.seed(2)
p <- roy_dynamic_sim(300, n_periods = 5)
fit <- roy_dynamic(p, cost = ~ x, method = "ccp")
roy_dynamic_effects(fit)
#>   t  share_ai        ATE        ATT        ATU  naive_gap option_value_adopters
#> 1 1 0.6033333 0.04715489 0.04715489 0.04715489 0.02449931             0.5801105
#> 2 2 0.5266667 0.07531933 0.11678667 0.02917962 0.18023902             0.4430380
#> 3 3 0.5300000 0.10733430 0.17805968 0.02758014 0.16544764             0.3018868
#> 4 4 0.5500000 0.13770106 0.23254817 0.02177682 0.18823815             0.2060606
#> 5 5 0.5166667 0.16563359 0.28564255 0.03734815 0.30527782             0.1419355
#>   p_dynamic  p_myopic
#> 1 0.6568002 0.3648974
#> 2 0.5983483 0.4180224
#> 3 0.5701053 0.4688291
#> 4 0.5539297 0.5112393
#> 5 0.5442487 0.5442487
```
