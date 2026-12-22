# Fit a generalized Roy model

One entry point for the binary AI-adoption Roy model (Model A) and the
multinomial Roy model of human-only, AI-augmented and AI-dominant
production (Model B). The model is chosen from the number of values of
the selection variable.

## Usage

``` r
roy(
  outcome,
  selection,
  data,
  method = c("ml", "twostep"),
  dependence = "gaussian",
  type = c("generalized", "extended", "classical"),
  correction = c("dmf", "lee"),
  se = c("analytic", "bootstrap"),
  B = 199,
  control = list(),
  start = NULL,
  multistart = NULL,
  ...
)
```

## Arguments

- outcome, selection, data:

  See
  [`roy_spec()`](https://brassbe1982.github.io/RoyAI/reference/roy_spec.md).

- method:

  `"ml"` (full information maximum likelihood, Model A) or `"twostep"`
  (Heckman / multinomial correction). Methods registered with
  [`roy_register_method()`](https://brassbe1982.github.io/RoyAI/reference/roy_register_method.md)
  are also accepted.

- dependence:

  Name of a registered dependence family or a
  [`roy_dependence()`](https://brassbe1982.github.io/RoyAI/reference/roy_dependence.md)
  object (Model A, `method = "ml"`).

- type:

  `"generalized"`, `"extended"` or `"classical"` (Model A).

- correction:

  `"dmf"` or `"lee"` (Model B).

- se:

  `"analytic"` (inverse Hessian for ML; Murphy-Topel corrected sandwich
  for two-step) or `"bootstrap"`.

- B:

  Bootstrap replications when `se = "bootstrap"`.

- control:

  List of options passed to
  [`stats::optim()`](https://rdrr.io/r/stats/optim.html).

- start:

  Model A ML only. Either a full parameter vector on the working scale
  (as in `fit$optim$par`), or a list of two natural-scale dependence
  parameter vectors (regimes 0 and 1), for example `list(-0.5, -0.4)`
  for a Kendall-tau family, combined with the two-step coefficients.

- multistart:

  Model A ML with a non-Gaussian dependence family. If `TRUE` (the
  default for such families), the likelihood is maximised from the
  family's default start (independence), from the Kendall tau implied by
  the two-step correlations, \\2\arcsin(\rho)/\pi\\, and from its sign
  flip, and the best maximum is kept. Copula likelihoods are often
  bimodal in the sign of the dependence. Runs that end at an irregular
  point (Hessian not positive definite, large score, or \|dependence\|
  \> 0.98) are rejected in favour of the best regular maximum, with a
  warning. The runs are stored in `fit$multistart` (columns `loglik`,
  `regular`, `chosen`).

- ...:

  Passed to registered plug-in fitters.

## Value

An object of class `c("roy_fit_A", "roy_fit")` or
`c("roy_fit_B", "roy_fit")`.

## Details

**Model A.** \\Y_s = X'\beta_s + U_s\\ (s = 0, 1), \\D = 1(Z'\gamma +
U_D \> 0)\\, \\U_D \sim N(0,1)\\, \\U_s \sim N(0, \sigma_s^2)\\, with
each pair \\(U_s, U_D)\\ joined by a dependence family (Gaussian by
default, which gives the normal endogenous-switching / generalized Roy
model). `type` restricts the selection rule:

- `"generalized"`:

  selection index unrestricted (Heckman-Vytlacil generalized Roy model).

- `"extended"`:

  \\D = 1(Y_1 - Y_0 - W'\pi \> 0)\\: selection on gains net of an
  observed cost \\W'\pi\\, where \\W\\ are the selection variables
  excluded from the outcome.

- `"classical"`:

  Roy (1951): \\D = 1(Y_1 \> Y_0)\\.

The extended and classical models are parameter restrictions on the
generalized model, so
[`roy_lrtest()`](https://brassbe1982.github.io/RoyAI/reference/roy_lrtest.md)
tests them directly.

**Model B.** \\Y_s = X'\beta_s + U_s\\, s = 0, 1, 2; \\S =
\arg\max_s\\Z'\gamma_s + \varepsilon_s\\\\ with Gumbel
\\\varepsilon_s\\. Estimated in two steps: multinomial logit, then
regime-specific regressions with Dubin-McFadden terms in the
Bourguignon-Fournier-Gurgand (2007) form (`correction = "dmf"`, which
also identifies counterfactual means) or Lee's (1983) term (`"lee"`).

## Examples

``` r
dat <- roy_sim_A(n = 2000, seed = 1)
fit <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
summary(fit)
#> RoyAI fit: Model A (binary AI adoption), generalized Roy, ml, dependence: gaussian 
#> n = 2000 | regime sizes: 1044, 956 | converged: TRUE 
#> 
#>                 Estimate Std. Error z value Pr(>|z|)    
#> sel:(Intercept)  -0.1967     0.0456   -4.31  < 1e-04 ***
#> sel:x1            0.3863     0.0327   11.82  < 1e-04 ***
#> sel:x2            0.2461     0.0631    3.90  < 1e-04 ***
#> sel:z             0.8044     0.0381   21.10  < 1e-04 ***
#> y0:(Intercept)    0.9986     0.0648   15.41  < 1e-04 ***
#> y0:x1             0.4712     0.0329   14.33  < 1e-04 ***
#> y0:x2             0.2644     0.0627    4.22  < 1e-04 ***
#> y1:(Intercept)    1.3376     0.0856   15.63  < 1e-04 ***
#> y1:x1             0.7881     0.0402   19.60  < 1e-04 ***
#> y1:x2             0.3310     0.0774    4.27  < 1e-04 ***
#> sigma0            1.0110     0.0248   40.83  < 1e-04 ***
#> sigma1            1.2158     0.0334   36.42  < 1e-04 ***
#> rho0             -0.2997     0.0824   -3.64 0.000277 ***
#> rho1              0.4732     0.0630    7.52  < 1e-04 ***
#> ---
#> Signif. codes: 0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1
#> 
#> log-likelihood: -3993.279  (df = 14 )
#> Standard errors: analytic 
roy_effects(fit)
#>              contrast         population   estimate         se
#> 1 ai_adopter vs no_ai          all (ATE)  0.3686618 0.09212347
#> 2 ai_adopter vs no_ai non-adopters (ATU) -0.2027644 0.12236485
#> 3 ai_adopter vs no_ai     adopters (ATT)  0.9940960 0.12099420
```
