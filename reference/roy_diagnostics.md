# Diagnostics for a fitted Roy model

Collects the checks that decide whether a Roy model estimate can be
trusted:

- convergence:

  optimizer status, largest absolute score, smallest Hessian eigenvalue
  and its condition number (ML fits).

- selection:

  Wald test of no selection on unobservables (\\\rho_0 = \rho_1 = 0\\,
  or all correction coefficients zero).

- instruments:

  likelihood-ratio test that the excluded selection variables (exclusion
  restrictions) have no effect on selection; a weak result means
  identification leans on functional form.

- overlap:

  distribution of fitted regime probabilities and the share of
  observations with probabilities near 0 or 1 (limited support for
  counterfactuals and for MTE estimation).

- boundary:

  dependence parameters close to the edge of the parameter space, and
  (Model B) near-collinear correction terms.

## Usage

``` r
roy_diagnostics(fit, overlap_eps = 0.02, rho_bound = 0.95, kappa_bound = 1000)
```

## Arguments

- fit:

  A `roy_fit` object.

- overlap_eps:

  Threshold for "near 0 or 1" probabilities.

- rho_bound:

  Absolute correlation above which a boundary flag is raised.

- kappa_bound:

  Condition number above which second-stage designs are flagged as
  near-collinear.

## Value

An object of class `roy_diagnostics`: a list of the components above
plus `flags`, a character vector of warnings in plain language.

## Examples

``` r
dat <- roy_sim_A(n = 1500, seed = 1)
fit <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
roy_diagnostics(fit)
#> RoyAI diagnostics
#> =================
#> Convergence: TRUE | max |score| = 5.37e-07 | min Hessian eigenvalue = 39.1 | condition = 43.3
#> No selection on unobservables (H0: rho0, rho1 = 0): Wald = 22.32, df = 2, p = 1.42e-05
#> Kendall's tau (U0,UD), (U1,UD): -0.214, 0.207 
#> Exclusion restrictions (z): LR = 410.0, df = 1, p = 3.74e-91
#> Overlap: 2.9% of observations with a regime probability outside [0.02, 0.98]
#>              min   q05 median   q95   max
#> no_ai      0.005 0.085  0.541 0.950 0.998
#> ai_adopter 0.002 0.050  0.459 0.915 0.995
#> 
#> No flags raised.
```
