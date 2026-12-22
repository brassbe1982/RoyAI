# Fit Model D: copula Roy model for continuous AI-use intensity

Maximum-likelihood estimation of the censored-intensity copula Roy model
of the monograph (Section 5.4, Proposition "Likelihood of Model D").
Intensity `A` in \[0, 1) is zero for non-users (latent propensity
`Z'gamma + V <= 0`) and `Lambda(Z'gamma + V)` for users, where `Lambda`
is a known link. Outcomes are
`Y(a) = X'beta_x + D(a)'beta_a + sigma(a) eps` with
`log sigma(a) = W(a)'alpha` and the copula of `(Phi(eps), Phi(V))` given
by `family`, parameterised by Kendall's tau.

## Usage

``` r
roy_continuous(
  outcome,
  intensity,
  data,
  dose = NULL,
  scale = NULL,
  family = c("gaussian", "t", "clayton", "gumbel", "frank"),
  link = c("exp", "tanh"),
  fix_nu = NULL,
  start = NULL,
  multistart = NULL,
  score_tol = 1,
  control = list(maxit = 3000, reltol = 1e-10)
)
```

## Arguments

- outcome:

  formula `y ~ x1 + ...` for the part of `mu(x, a)` that does not
  involve intensity (the intercept lives here)

- intensity:

  formula `a ~ z1 + ...`: intensity on the left, selection regressors
  (including at least one excluded variable) on the right

- data:

  data.frame

- dose:

  one-sided formula in the intensity variable for the dose part of `mu`,
  e.g. `~ a + I(a^2)`; intercept is dropped. Default: linear and
  quadratic. Avoid data-dependent bases such as
  [`poly()`](https://rdrr.io/r/stats/poly.html).

- scale:

  one-sided formula for `log sigma(a)`, e.g. `~ a` (default) or `~ 1`
  (homoskedastic)

- family:

  copula family, one of
  [roy_copula_families](https://brassbe1982.github.io/RoyAI/reference/roy_copula_families.md)

- link:

  `"exp"` (`Lambda(t) = 1 - exp(-t)`) or `"tanh"`
  (`Lambda(t) = tanh(t/2)`)

- fix_nu:

  fix the t-copula degrees of freedom (NULL = estimate)

- start:

  optional start (unconstrained scale, see `fit$par` names)

- multistart:

  `NULL` (default) means `TRUE` for non-Gaussian families when `start`
  is not given

- score_tol:

  largest absolute score accepted at a regular maximum

- control:

  passed to [`stats::optim()`](https://rdrr.io/r/stats/optim.html)

## Value

object of class `"roy_continuous"`

## Details

The same safeguards as
[`roy_copula_fit()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_fit.md)
apply: for non-Gaussian families the likelihood is maximised from
several starts (two-step control function, independence, flipped tau)
and the best *regular* maximum is kept (positive definite Hessian, max
\|score\| \<= `score_tol`, \|tau\| \<= 0.98). The runs are stored in
`fit$multistart`.

## References

Niankara, I. et al. (2025)
[doi:10.1109/GCET68529.2025.11450624](https://doi.org/10.1109/GCET68529.2025.11450624)
.

## Examples

``` r
set.seed(1)
d <- roy_continuous_sim(800, tau = 0.4)
fit <- roy_continuous(y ~ x1, a ~ x1 + z1 + z2, d, family = "gaussian")
fit
#> Model D: copula Roy model for continuous AI-use intensity
#> family gaussian, link exp, n = 800 (users 74.6%), logLik -854.14, regular maximum
#>  beta:(Intercept)           beta:x1            beta:a       beta:I(a^2) 
#>            1.0524            0.5428            0.4154            0.1026 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.6005            0.3120            0.7814            0.6425 
#> alpha:(Intercept)           alpha:a               tau 
#>           -0.5403            0.5156            0.4117 
roy_continuous_effects(fit, a = 0.5, se = FALSE)
#>         estimand    a   estimate se
#> 1  dose_response 0.00 1.04352322 NA
#> 2  dose_response 0.05 1.06455002 NA
#> 3  dose_response 0.10 1.08609000 NA
#> 4  dose_response 0.15 1.10814315 NA
#> 5  dose_response 0.20 1.13070949 NA
#> 6  dose_response 0.25 1.15378899 NA
#> 7  dose_response 0.30 1.17738168 NA
#> 8  dose_response 0.35 1.20148754 NA
#> 9  dose_response 0.40 1.22610657 NA
#> 10 dose_response 0.45 1.25123879 NA
#> 11 dose_response 0.50 1.27688418 NA
#> 12 dose_response 0.55 1.30304274 NA
#> 13 dose_response 0.60 1.32971448 NA
#> 14 dose_response 0.65 1.35689940 NA
#> 15 dose_response 0.70 1.38459749 NA
#> 16 dose_response 0.75 1.41280876 NA
#> 17 dose_response 0.80 1.44153321 NA
#> 18 dose_response 0.85 1.47077083 NA
#> 19 dose_response 0.90 1.50052163 NA
#> 20 dose_response 0.95 1.53078561 NA
#> 21            TT 0.50 0.05022059 NA
#> 22           ATE 0.50 0.05283031 NA
#> 23           TUT 0.50 0.13714329 NA
```
