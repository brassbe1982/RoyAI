# Package index

## Fit a Roy model (Models A and B)

Binary AI adoption, and three production arrangements.

- [`roy()`](https://brassbe1982.github.io/RoyAI/reference/roy.md) : Fit
  a generalized Roy model
- [`roy_spec()`](https://brassbe1982.github.io/RoyAI/reference/roy_spec.md)
  : Specify a generalized Roy model
- [`roy_twostep()`](https://brassbe1982.github.io/RoyAI/reference/roy_twostep.md)
  : Two-step Heckman / Lee estimator under joint normality
- [`roy_select()`](https://brassbe1982.github.io/RoyAI/reference/roy_select.md)
  : Estimate the selection equation
- [`roy_imr()`](https://brassbe1982.github.io/RoyAI/reference/roy_imr.md)
  [`roy_dmf_terms()`](https://brassbe1982.github.io/RoyAI/reference/roy_imr.md)
  [`roy_lee_terms()`](https://brassbe1982.github.io/RoyAI/reference/roy_imr.md)
  : Selection-correction terms
- [`roy_propensity()`](https://brassbe1982.github.io/RoyAI/reference/roy_propensity.md)
  : Fitted selection probabilities
- [`coef(`*`<roy_fit>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_fit_methods.md)
  [`vcov(`*`<roy_fit>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_fit_methods.md)
  [`logLik(`*`<roy_fit>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_fit_methods.md)
  [`nobs(`*`<roy_fit>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_fit_methods.md)
  [`summary(`*`<roy_fit>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_fit_methods.md)
  [`print(`*`<summary.roy_fit>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_fit_methods.md)
  [`print(`*`<roy_fit>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_fit_methods.md)
  [`predict(`*`<roy_fit>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_fit_methods.md)
  : Methods for fitted Roy models

## Effects and counterfactuals (Models A and B)

- [`roy_effects()`](https://brassbe1982.github.io/RoyAI/reference/roy_effects.md)
  : Average treatment parameters
- [`roy_potential()`](https://brassbe1982.github.io/RoyAI/reference/roy_potential.md)
  : Potential outcomes

## Diagnostics and model comparison

- [`roy_diagnostics()`](https://brassbe1982.github.io/RoyAI/reference/roy_diagnostics.md)
  : Diagnostics for a fitted Roy model
- [`roy_lrtest()`](https://brassbe1982.github.io/RoyAI/reference/roy_lrtest.md)
  : Likelihood-ratio test between nested Roy models
- [`roy_ic()`](https://brassbe1982.github.io/RoyAI/reference/roy_ic.md)
  : Information criteria for competing Roy models

## Copula Roy model (Model C)

- [`roy_copula_fit()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_fit.md)
  : Fit the copula generalized Roy model (Model C) by maximum likelihood

- [`roy_copula_select()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_select.md)
  : Fit every copula family and rank them by AIC/BIC

- [`roy_te()`](https://brassbe1982.github.io/RoyAI/reference/roy_te.md)
  :

  Average treatment parameters: ATE, ATT, ATU (binary) or effects of
  regime `to` versus `from` conditional on each observed regime (J \> 2)

- [`roy_mte()`](https://brassbe1982.github.io/RoyAI/reference/roy_mte.md)
  : Marginal treatment effect curve MTE(x, u_S)

- [`roy_late()`](https://brassbe1982.github.io/RoyAI/reference/roy_late.md)
  : Local average treatment effect for an instrument shift (binary
  model)

- [`roy_copula_families`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_families.md)
  : Copula families shipped with roy_copula

## AI-use intensity (Model D)

- [`roy_continuous()`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous.md)
  : Fit Model D: copula Roy model for continuous AI-use intensity
- [`roy_continuous_effects()`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_effects.md)
  : Treatment effects for Model D
- [`coef(`*`<roy_continuous>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_methods.md)
  [`vcov(`*`<roy_continuous>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_methods.md)
  [`logLik(`*`<roy_continuous>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_methods.md)
  [`nobs(`*`<roy_continuous>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_methods.md)
  [`print(`*`<roy_continuous>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_methods.md)
  [`summary(`*`<roy_continuous>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_methods.md)
  [`print(`*`<summary.roy_continuous>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_methods.md)
  : Methods for Model D fits

## Dynamic learning (Model E)

- [`roy_dynamic()`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic.md)
  : Fit Model E: dynamic Roy model with learning about AI
  complementarity
- [`roy_dynamic_effects()`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_effects.md)
  : Dynamic treatment effects for Model E
- [`roy_dynamic_solve()`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_solve.md)
  : Solve Model E by backward induction
- [`coef(`*`<roy_dynamic>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_methods.md)
  [`vcov(`*`<roy_dynamic>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_methods.md)
  [`logLik(`*`<roy_dynamic>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_methods.md)
  [`nobs(`*`<roy_dynamic>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_methods.md)
  [`print(`*`<roy_dynamic>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_methods.md)
  [`summary(`*`<roy_dynamic>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_methods.md)
  [`print(`*`<summary.roy_dynamic>`*`)`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_methods.md)
  : Methods for Model E fits

## Simulators with known truth

- [`roy_sim_classical()`](https://brassbe1982.github.io/RoyAI/reference/roy_sim_classical.md)
  : Simulate the classical (Roy 1951) and extended Roy models
- [`roy_sim_A()`](https://brassbe1982.github.io/RoyAI/reference/roy_sim_A.md)
  : Simulate Model A (binary AI adoption)
- [`roy_sim_B()`](https://brassbe1982.github.io/RoyAI/reference/roy_sim_B.md)
  : Simulate Model B (human-only / AI-augmented / AI-dominant)
- [`roy_copula_sim()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_sim.md)
  : Simulate from the copula generalized Roy model (Model C)
- [`roy_te_truth()`](https://brassbe1982.github.io/RoyAI/reference/roy_te_truth.md)
  : Population ("true") treatment parameters at known parameter values
- [`roy_continuous_sim()`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_sim.md)
  : Simulate data from Model D
- [`roy_continuous_truth()`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous_truth.md)
  : True Model D effects for a given parameter vector
- [`roy_dynamic_sim()`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_sim.md)
  : Simulate a panel from Model E
- [`roy_mc()`](https://brassbe1982.github.io/RoyAI/reference/roy_mc.md)
  : Monte Carlo experiments

## PIAAC and O\*NET data

- [`piaac_example()`](https://brassbe1982.github.io/RoyAI/reference/piaac_example.md)
  : Synthetic PIAAC-shaped data for testing the preparation pipeline
- [`piaac_onet_prep()`](https://brassbe1982.github.io/RoyAI/reference/piaac_onet_prep.md)
  : Prepare a PIAAC Cycle 2 + O\*NET analysis file for RoyAI
- [`piaac_varmap()`](https://brassbe1982.github.io/RoyAI/reference/piaac_varmap.md)
  : PIAAC variable map
- [`piaac_analysis_countries()`](https://brassbe1982.github.io/RoyAI/reference/piaac_analysis_countries.md)
  : Countries whose Cycle 2 PUF has every variable the RoyAI application
  needs
- [`download_piaac_puf()`](https://brassbe1982.github.io/RoyAI/reference/download_piaac_puf.md)
  : Download PIAAC Cycle 2 public-use CSV files from the OECD
- [`read_piaac_puf()`](https://brassbe1982.github.io/RoyAI/reference/read_piaac_puf.md)
  : Read PIAAC Cycle 2 public-use CSV files
- [`onet_exposure_soc()`](https://brassbe1982.github.io/RoyAI/reference/onet_exposure_soc.md)
  : Assemble SOC-level AI exposure measures
- [`onet_complementarity()`](https://brassbe1982.github.io/RoyAI/reference/onet_complementarity.md)
  : Occupational complementarity to AI from O\*NET work context
- [`onet_to_isco2()`](https://brassbe1982.github.io/RoyAI/reference/onet_to_isco2.md)
  : Aggregate an O\*NET-SOC exposure measure to ISCO-08 2-digit
  occupations
- [`isco_soc_crosswalk()`](https://brassbe1982.github.io/RoyAI/reference/isco_soc_crosswalk.md)
  : ISCO-08 to SOC 2010 crosswalk shipped with RoyAI
- [`read_soc_2010_2018()`](https://brassbe1982.github.io/RoyAI/reference/read_soc_2010_2018.md)
  : Read the BLS SOC 2010 to 2018 crosswalk
- [`soc18_to_soc10()`](https://brassbe1982.github.io/RoyAI/reference/soc18_to_soc10.md)
  : Convert SOC 2018 occupation measures to SOC 2010

## Copula functions

- [`copula_par()`](https://brassbe1982.github.io/RoyAI/reference/copula_par.md)
  : Map Kendall's tau to native copula parameters

- [`copula_hfunc()`](https://brassbe1982.github.io/RoyAI/reference/copula_hfunc.md)
  : Conditional copula CDF h(v \| u) = dC(u, v)/du (handles rotation)

- [`copula_hfunc2()`](https://brassbe1982.github.io/RoyAI/reference/copula_hfunc2.md)
  : Conditional copula CDF of u given v: dC(u, v)/dv (handles rotation)

- [`copula_logdens()`](https://brassbe1982.github.io/RoyAI/reference/copula_logdens.md)
  : Copula log-density

- [`copula_cond_mean()`](https://brassbe1982.github.io/RoyAI/reference/copula_cond_mean.md)
  :

  Conditional mean `E[U_j | W = w]` for a copula with `N(0, sigma^2)`
  margin

## Extending RoyAI

Register your own dependence families and estimators.

- [`roy_dependence()`](https://brassbe1982.github.io/RoyAI/reference/roy_dependence.md)
  : Construct a dependence family
- [`roy_register_dependence()`](https://brassbe1982.github.io/RoyAI/reference/roy_register_dependence.md)
  [`roy_get_dependence()`](https://brassbe1982.github.io/RoyAI/reference/roy_register_dependence.md)
  [`roy_dependence_families()`](https://brassbe1982.github.io/RoyAI/reference/roy_register_dependence.md)
  : Register or look up a dependence family
- [`roy_dep_gaussian()`](https://brassbe1982.github.io/RoyAI/reference/roy_dep_gaussian.md)
  : Gaussian dependence (the classical normal Roy / switching model)
- [`roy_dep_independence()`](https://brassbe1982.github.io/RoyAI/reference/roy_dep_independence.md)
  : Independence (no selection on unobservables)
- [`roy_copula_dependence()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_dependence.md)
  : Copula families in the core plug-in format
- [`roy_copula_register()`](https://brassbe1982.github.io/RoyAI/reference/roy_copula_register.md)
  : Register the copula families with the RoyAI core (called from
  .onLoad)
- [`roy_register_method()`](https://brassbe1982.github.io/RoyAI/reference/roy_register_method.md)
  [`roy_methods()`](https://brassbe1982.github.io/RoyAI/reference/roy_register_method.md)
  : Register an estimation method

## Package

- [`RoyAI`](https://brassbe1982.github.io/RoyAI/reference/RoyAI-package.md)
  [`RoyAI-package`](https://brassbe1982.github.io/RoyAI/reference/RoyAI-package.md)
  : RoyAI: Generalized Roy Models of Human-AI Complementarity and
  Endogenous Selection
