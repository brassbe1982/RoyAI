# Fit the copula generalized Roy model (Model C) by maximum likelihood

Fit the copula generalized Roy model (Model C) by maximum likelihood

## Usage

``` r
roy_copula_fit(
  outcome,
  selection,
  data,
  family = c("gaussian", "t", "clayton", "gumbel", "frank"),
  type = c("ordered", "mnl"),
  link = c("probit", "logit"),
  fix_nu = NULL,
  start = NULL,
  multistart = NULL,
  hessian = TRUE,
  control = list(maxit = 2000, reltol = 1e-10)
)
```

## Arguments

- outcome:

  formula for potential outcomes, e.g. y ~ x1 + x2 (same regressors in
  every regime)

- selection:

  formula for selection, e.g. d ~ x1 + z1 + z2; the left-hand side is
  the observed regime, coded 0, 1, ..., J-1

- data:

  data.frame

- family:

  copula family: "gaussian", "t", "clayton", "gumbel", "frank"

- type:

  "ordered" (single latent AI-propensity index, the PDF's Model C with
  one U_D) or "mnl" (Lee 1983 copula switching with multinomial-logit
  selection; only (U_s, T_s) pairs are identified, so ATT-type effects
  across regimes are not available when J \> 2)

- link:

  "probit" (V ~ N(0,1)) or "logit" for the ordered model

- fix_nu:

  fix the t-copula degrees of freedom (NULL = estimate)

- start:

  optional starting values (unconstrained scale)

- multistart:

  maximise from several starts and keep the best regular maximum. `NULL`
  (default) means `TRUE` for non-Gaussian families when `start` is not
  given. Starts: the two-step values, independence (all tau = 0) and the
  two-step taus with flipped signs. Copula likelihoods are often bimodal
  in the sign of tau and can spike as \|tau\| -\> 1; a run is kept only
  if it is a regular maximum (positive definite Hessian, max \|score\|
  \<= 1, every \|tau\| \<= 0.98). Runs are stored in `fit$multistart`.

- hessian:

  compute the observed-information covariance matrix

- control:

  passed to optim()

## Value

object of class "roy_copula"

## Examples

``` r
set.seed(2)
d <- roy_copula_sim(1500, list(c(0.5, 0.3), c(1, 0.5)), c(0.2, 0.3, 0.8, 0.6),
                    c(0.8, 1), c(-0.4, 0.5), "clayton")
fit <- roy_copula_fit(y ~ x1, s ~ x1 + z1 + z2, d, family = "clayton")
coef(fit)[c("tau0", "tau1")]
#>       tau0       tau1 
#> -0.4306732  0.4987950 
```
