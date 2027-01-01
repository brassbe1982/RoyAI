# Fit Model E: dynamic Roy model with learning about AI complementarity

Estimates the two-arrangement dynamic Roy model of the monograph
(Section 5.5) from a balanced panel of choices (0 = human-only, 1 = AI)
and observed earnings. Workers learn their complementarity `kappa_i`
from AI earnings by Bayesian (Kalman) updating and acquire
complementarity by doing at rate `psi`; they choose by comparing
expected net current gains `m_it - c_i` plus continuation values, with
logit shocks of scale `lambda`. The discount factor is fixed (it is not
identified jointly with flow payoffs).

## Usage

``` r
roy_dynamic(
  data,
  id = "id",
  time = "t",
  choice = "s",
  outcome = "y",
  cost = ~1,
  beta = 0.95,
  method = c("nfxp", "ccp"),
  control = list(maxit = 500, reltol = 1e-10)
)
```

## Arguments

- data:

  long data.frame

- id, time, choice, outcome:

  column names

- cost:

  one-sided formula for the cost of AI use in terms of time-invariant
  worker covariates (first row per worker is used); `~ 1` by default

- beta:

  discount factor (fixed)

- method:

  `"nfxp"` or `"ccp"`

- control:

  passed to [`stats::optim()`](https://rdrr.io/r/stats/optim.html)

## Value

object of class `"roy_dynamic"`

## Details

Estimation is in two stages. Stage 1 maximises the earnings likelihood
(Kalman prediction errors) for `mu0, sigma0, mu_k, sd_k, sigma_e, psi`;
this is consistent on its own because choices depend on past earnings
only through beliefs. Stage 2 estimates the cost coefficients and
`lambda`:

- `method = "nfxp"` (default): nested fixed point. The model is solved
  by backward induction
  ([`roy_dynamic_solve()`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_solve.md))
  inside the choice likelihood; the two stages are then polished jointly
  on the full likelihood, so the standard errors are full-information
  ones.

- `method = "ccp"`: conditional choice probabilities (Hotz and Miller
  1993, monograph Lemma "lem:hm"). A flexible first-stage logit
  estimates `P(s = 1 | t, n, m, X)`; because staying human-only freezes
  the state, the continuation-value difference is
  `beta sum_{tau > t} beta^(tau-t-1) [ln P0_tau(n, m) - E ln P0_tau(n+1, m')]`,
  and the structural parameters come from one logit with this offset.
  Fast; stage-2 standard errors are conditional on stage 1.

## Examples

``` r
set.seed(2)
p <- roy_dynamic_sim(400, n_periods = 6)
fit <- roy_dynamic(p, cost = ~ x, method = "ccp")
fit
#> Model E: dynamic Roy model with learning (CCP)
#> N = 400 workers, 6 periods, beta = 0.95 (fixed), AI share 56.8%, logLik -1652.91
#>              mu0           sigma0             mu_k             sd_k 
#>           1.0004           0.2913           0.0488           0.2365 
#>          sigma_e              psi cost:(Intercept)           cost:x 
#>           0.2897           0.0384           0.1247           0.0926 
#>           lambda 
#>           0.0875 
```
