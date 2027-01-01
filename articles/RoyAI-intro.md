# RoyAI: generalized Roy models of human-AI production

``` r

library(RoyAI)
```

## 1. From Roy (1951) to AI adoption

In Roy’s model a worker earns $`Y_1`$ in one sector and $`Y_0`$ in
another and chooses the better one, $`D = 1(Y_1 > Y_0)`$. The
econometrician sees only $`Y = DY_1 + (1-D)Y_0`$, so observed earnings
are the outcome of selection.

RoyAI treats AI adoption as the sector choice. Model A is the binary
**generalized Roy model**

``` math
Y_s = X'\beta_s + U_s\ (s = 0, 1), \qquad D = 1(Z'\gamma + U_D > 0),
```

where $`D = 1`$ marks an AI adopter and $`Z`$ contains at least one
variable excluded from the outcome equation (an AI cost or access
shifter). The classical Roy model is the special case
$`Z'\gamma + U_D \propto Y_1 - Y_0`$, and the *extended* Roy model adds
an observed cost, $`D = 1(Y_1 - Y_0 - W'\pi > 0)`$. All three are fitted
by the same likelihood, so they can be tested against each other.

## 2. Model A on simulated data

[`roy_sim_A()`](https://brassbe1982.github.io/RoyAI/reference/roy_sim_A.md)
draws from a known data-generating process; the true parameters are
attached to the data.

``` r

dat <- roy_sim_A(n = 3000, rho0 = -0.3, rho1 = 0.4)
head(dat[, c("y", "d", "x1", "x2", "z")])
#>             y d          x1 x2           z
#> 1 -0.01420041 0  0.52058907  0 -1.62890175
#> 2  0.14428692 0 -1.07969076  0 -1.16345057
#> 3  0.97330628 1  0.13923812  1 -0.45998634
#> 4  0.87812847 0 -0.08474878  0 -0.08600566
#> 5  1.54862091 1 -0.66663962  1 -0.22915254
#> 6  0.04276638 1 -2.51608903  0  1.48979983
fit <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat)
summary(fit)
#> RoyAI fit: Model A (binary AI adoption), generalized Roy, ml, dependence: gaussian 
#> n = 3000 | regime sizes: 1588, 1412 | converged: TRUE 
#> 
#>                 Estimate Std. Error z value Pr(>|z|)    
#> sel:(Intercept)  -0.2068     0.0364   -5.68   <1e-04 ***
#> sel:x1            0.4235     0.0277   15.30   <1e-04 ***
#> sel:x2            0.2238     0.0509    4.39   <1e-04 ***
#> sel:z             0.7485     0.0306   24.45   <1e-04 ***
#> y0:(Intercept)    0.9423     0.0550   17.13   <1e-04 ***
#> y0:x1             0.5077     0.0282   18.01   <1e-04 ***
#> y0:x2             0.3663     0.0506    7.24   <1e-04 ***
#> y1:(Intercept)    1.3436     0.0748   17.96   <1e-04 ***
#> y1:x1             0.8153     0.0344   23.71   <1e-04 ***
#> y1:x2             0.3909     0.0619    6.32   <1e-04 ***
#> sigma0            1.0065     0.0208   48.45   <1e-04 ***
#> sigma1            1.1817     0.0275   42.91   <1e-04 ***
#> rho0             -0.3185     0.0713   -4.46   <1e-04 ***
#> rho1              0.4431     0.0606    7.31   <1e-04 ***
#> ---
#> Signif. codes: 0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1
#> 
#> log-likelihood: -5991.149  (df = 14 )
#> Standard errors: analytic
```

Compare with the truth:

``` r

tr <- attr(dat, "truth")
round(cbind(truth = tr, estimate = coef(fit)[names(tr)]), 3)
#>                 truth estimate
#> sel:(Intercept)  -0.2   -0.207
#> sel:x1            0.4    0.424
#> sel:x2            0.2    0.224
#> sel:z             0.8    0.748
#> y0:(Intercept)    1.0    0.942
#> y0:x1             0.5    0.508
#> y0:x2             0.3    0.366
#> y1:(Intercept)    1.4    1.344
#> y1:x1             0.8    0.815
#> y1:x2             0.3    0.391
#> sigma0            1.0    1.006
#> sigma1            1.2    1.182
#> rho0             -0.3   -0.318
#> rho1              0.4    0.443
```

The Heckman two-step estimator, with Murphy-Topel corrected standard
errors, gives a quick check and the starting values for maximum
likelihood:

``` r

fit2 <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat, method = "twostep")
round(cbind(ml = coef(fit)[1:10], twostep = coef(fit2)[names(coef(fit))[1:10]]), 3)
#>                     ml twostep
#> sel:(Intercept) -0.207  -0.209
#> sel:x1           0.424   0.423
#> sel:x2           0.224   0.230
#> sel:z            0.748   0.747
#> y0:(Intercept)   0.942   0.943
#> y0:x1            0.508   0.507
#> y0:x2            0.366   0.364
#> y1:(Intercept)   1.344   1.341
#> y1:x1            0.815   0.816
#> y1:x2            0.391   0.388
```

### Treatment parameters

Positive selection on gains ($`\rho_1 > 0`$, $`\rho_0 < 0`$) means
adopters gain more from AI than non-adopters would:

``` r

roy_effects(fit)
#>              contrast         population   estimate         se
#> 1 ai_adopter vs no_ai          all (ATE)  0.4099929 0.08173362
#> 2 ai_adopter vs no_ai non-adopters (ATU) -0.1403204 0.11258273
#> 3 ai_adopter vs no_ai     adopters (ATT)  1.0292585 0.10623871
c(true_ATE = mean(dat$y1 - dat$y0),
  true_ATT = mean((dat$y1 - dat$y0)[dat$d == 1]),
  true_ATU = mean((dat$y1 - dat$y0)[dat$d == 0]))
#>   true_ATE   true_ATT   true_ATU 
#>  0.3888485  0.9462096 -0.1067396
```

A naive comparison of adopters and non-adopters mixes the effect with
selection:

``` r

coef(lm(y ~ d + x1 + x2, data = dat))["d"]
#>         d 
#> 0.5788476
```

### Diagnostics

``` r

roy_diagnostics(fit)
#> RoyAI diagnostics
#> =================
#> Convergence: TRUE | max |score| = 5.60e-06 | min Hessian eigenvalue = 89.1 | condition = 37.7
#> No selection on unobservables (H0: rho0, rho1 = 0): Wald = 71.91, df = 2, p = 2.42e-16
#> Kendall's tau (U0,UD), (U1,UD): -0.206, 0.292 
#> Exclusion restrictions (z): LR = 753.9, df = 1, p = 5.65e-166
#> Overlap: 1.8% of observations with a regime probability outside [0.02, 0.98]
#>              min   q05 median   q95   max
#> no_ai      0.001 0.086  0.534 0.936 1.000
#> ai_adopter 0.000 0.064  0.466 0.914 0.999
#> 
#> No flags raised.
```

## 3. The classical Roy model as a special case

``` r

dc <- roy_sim_classical(n = 3000, rho01 = 0.3)
f_classical <- roy(y ~ x1 + x2, d ~ x1 + x2, data = dc, type = "classical")
f_general <- suppressWarnings(roy(y ~ x1 + x2, d ~ x1 + x2, data = dc))
roy_lrtest(f_classical, f_general)
#> 
#>  Likelihood-ratio test for nested Roy models
#> 
#> data:  classical/gaussian (restricted) vs generalized/gaussian (full)
#> LR = -4.7041, df = 4, p-value = 1
```

The test does not reject: on data generated by Roy’s rule the
restriction holds. Applied to the AI-adoption data, where costs and
other motives drive selection, it should reject:

``` r

f_c2 <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat, type = "extended")
roy_lrtest(f_c2, fit)
#> 
#>  Likelihood-ratio test for nested Roy models
#> 
#> data:  extended/gaussian (restricted) vs generalized/gaussian (full)
#> LR = 38.262, df = 4, p-value = 9.895e-08
```

## 4. Model B: human-only, AI-augmented, AI-dominant

Model B has three production arrangements,
$`S = \arg\max_s \{Z'\gamma_s + \varepsilon_s\}`$, with an outcome
equation for each. The core estimator is a multinomial logit followed by
regime-specific regressions with Dubin-McFadden correction terms (in the
form of Bourguignon, Fournier and Gurgand, 2007). These terms also
identify the counterfactual means, for example what AI-augmented workers
would have earned in human-only production.

``` r

db <- roy_sim_B(n = 5000)
table(db$s)
#> 
#>    0    1    2 
#> 1770 2016 1214
fb <- roy(y ~ x1 + x2, s ~ x1 + x2 + z1 + z2, data = db)
summary(fb)
#> RoyAI fit: Model B (multinomial: human_only / ai_augmented / ai_dominant), twostep, correction: dmf 
#> n = 5000 | regime sizes: 1770, 2016, 1214 | converged: TRUE 
#> 
#>                  Estimate Std. Error z value Pr(>|z|)    
#> sel1:(Intercept)   0.0464     0.0512    0.91 0.364232    
#> sel1:x1            0.4462     0.0367   12.15  < 1e-04 ***
#> sel1:x2            0.1695     0.0701    2.42 0.015694   *
#> sel1:z1            0.8215     0.0387   21.24  < 1e-04 ***
#> sel1:z2            0.0675     0.0364    1.86 0.063300   .
#> sel2:(Intercept)  -0.4422     0.0585   -7.56  < 1e-04 ***
#> sel2:x1            0.6514     0.0425   15.33  < 1e-04 ***
#> sel2:x2           -0.0957     0.0803   -1.19 0.233430    
#> sel2:z1            0.0357     0.0422    0.85 0.397557    
#> sel2:z2            0.8309     0.0437   19.03  < 1e-04 ***
#> y0:(Intercept)     1.0136     0.1990    5.09  < 1e-04 ***
#> y0:x1              0.4997     0.0314   15.92  < 1e-04 ***
#> y0:x2              0.2952     0.0466    6.33  < 1e-04 ***
#> y0:m0              0.3850     0.1027    3.75 0.000178 ***
#> y0:m1             -0.2061     0.3003   -0.69 0.492546    
#> y0:m2              0.0063     0.2719    0.02 0.981503    
#> y1:(Intercept)     1.1185     0.1648    6.78  < 1e-04 ***
#> y1:x1              0.7969     0.0339   23.50  < 1e-04 ***
#> y1:x2              0.2641     0.0514    5.14  < 1e-04 ***
#> y1:m0             -0.4941     0.3243   -1.52 0.127554    
#> y1:m1              0.3452     0.1313    2.63 0.008562  **
#> y1:m2             -0.4019     0.2827   -1.42 0.155057    
#> y2:(Intercept)     0.8327     0.3057    2.72 0.006461  **
#> y2:x1              0.9987     0.0511   19.55  < 1e-04 ***
#> y2:x2              0.0682     0.0768    0.89 0.374644    
#> y2:m0             -0.5683     0.4390   -1.29 0.195480    
#> y2:m1             -0.7942     0.4243   -1.87 0.061199   .
#> y2:m2              0.3914     0.1223    3.20 0.001370  **
#> ---
#> Signif. codes: 0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1
#> Standard errors: analytic
roy_effects(fb)
#>                       contrast       population    estimate        se
#> 1   ai_augmented vs human_only              all  0.09207192 0.2534160
#> 2   ai_augmented vs human_only   S = human_only -0.94759030 0.3433492
#> 3   ai_augmented vs human_only S = ai_augmented  1.15190337 0.3075412
#> 4   ai_augmented vs human_only  S = ai_dominant -0.15703604 0.4897989
#> 5    ai_dominant vs human_only              all -0.28985560 0.3615038
#> 6    ai_dominant vs human_only   S = human_only -1.14645317 0.5291737
#> 7    ai_dominant vs human_only S = ai_augmented -0.38102532 0.5229570
#> 8    ai_dominant vs human_only  S = ai_dominant  1.10805406 0.3540667
#> 9  ai_dominant vs ai_augmented              all -0.38192752 0.3443021
#> 10 ai_dominant vs ai_augmented   S = human_only -0.19886287 0.6410574
#> 11 ai_dominant vs ai_augmented S = ai_augmented -1.53292869 0.4196181
#> 12 ai_dominant vs ai_augmented  S = ai_dominant  1.26509010 0.3255212
```

``` r

roy_diagnostics(fb)
#> RoyAI diagnostics
#> =================
#> Convergence: TRUE
#> No selection on unobservables (H0: y0:m0, y0:m1, y0:m2, y1:m0, y1:m1, y1:m2, y2:m0, y2:m1, y2:m2 = 0): Wald = 202.42, df = 9, p = 1.03e-38
#> Exclusion restrictions (z1, z2): LR = 1129.3, df = 4, p = 3.31e-243
#> Overlap: 0.7% of observations with a regime probability outside [0.02, 0.98]
#>                min   q05 median   q95   max
#> human_only   0.022 0.110  0.334 0.665 0.928
#> ai_augmented 0.023 0.124  0.385 0.739 0.948
#> ai_dominant  0.005 0.047  0.203 0.571 0.900
#> 
#> No flags raised.
```

The correction coefficients are typically imprecise, which the
diagnostics report through the condition numbers of the second-stage
designs. Effects on the treated are better determined than the
individual correction terms.

## 5. Plugging in other dependence structures

Each pair $`(U_s, U_D)`$ is linked by a *dependence family*. The core
needs only the family’s conditional distribution function
$`h(v \mid u) = P(V \le v \mid U = u)`$ on the uniform scale, so a
copula family is added by registering it:

``` r

frank <- roy_dependence(
  name = "frank_demo", npar = 1L, par_names = "theta",
  h = function(v, u, theta) {
    a <- exp(-theta * u); b <- exp(-theta * v); g <- exp(-theta)
    a * (b - 1) / ((g - 1) + (a - 1) * (b - 1))
  },
  linkinv = function(eta) eta, link = function(theta) theta, start = 1)
roy_register_dependence(frank, overwrite = TRUE)
f_frank <- roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = dat, dependence = "frank_demo")
roy_ic(gaussian = fit, frank = f_frank)
#>             model    loglik npar    n      AIC      BIC
#> gaussian gaussian -5991.149   14 3000 12010.30 12094.39
#> frank       frank -6001.611   14 3000 12031.22 12115.31
```

The `roy_copula` module registers the Clayton, Gumbel, Frank and
Student-t families (with rotations) in the same way, and `roy_mte`
builds marginal treatment effects on top of
[`roy_potential()`](https://brassbe1982.github.io/RoyAI/reference/roy_potential.md).

## 5b. Model D: continuous AI-use intensity

AI use is a matter of degree. In Model D intensity `a` in \[0, 1) is
zero for non-users and `Lambda(Z'gamma + V)` for users; outcomes are
`Y(a) = mu(x, a) + sigma(a) eps`, and a copula joins `eps` and `V`.
[`roy_continuous()`](https://brassbe1982.github.io/RoyAI/reference/roy_continuous.md)
maximises the likelihood of the monograph’s Proposition “Likelihood of
Model D”, with the same multistart and regularity checks as Model C.

``` r

set.seed(10)
dD <- roy_continuous_sim(1500, tau = 0.4)
fitD <- roy_continuous(y ~ x1, a ~ x1 + z1 + z2, data = dD)
fitD
#> Model D: copula Roy model for continuous AI-use intensity
#> family gaussian, link exp, n = 1500 (users 73.9%), logLik -1636.80, regular maximum
#>  beta:(Intercept)           beta:x1            beta:a       beta:I(a^2) 
#>            0.9451            0.4855            0.9756           -0.5235 
#> gamma:(Intercept)          gamma:x1          gamma:z1          gamma:z2 
#>            0.5749            0.3047            0.7927            0.6351 
#> alpha:(Intercept)           alpha:a               tau 
#>           -0.5075            0.4665            0.3989
roy_continuous_effects(fitD, a = c(0.2, 0.5), grid = c(0, 0.5), se = FALSE)
#>        estimand   a   estimate se
#> 1 dose_response 0.0 0.95169400 NA
#> 2 dose_response 0.5 1.30862161 NA
#> 3            TT 0.2 0.06446781 NA
#> 4            TT 0.5 0.03757798 NA
#> 5           ATE 0.2 0.07138552 NA
#> 6           ATE 0.5 0.03997404 NA
#> 7           TUT 0.2 0.14210567 NA
#> 8           TUT 0.5 0.27075898 NA
```

`TT` is the effect of 0.1 more intensity for workers now at `a`; `TUT`
moves non-users from 0 to `a`.

## 5c. Model E: dynamic selection with learning

In Model E workers do not know their complementarity with AI. They learn
it from AI earnings (Kalman updating) and acquire it by doing at rate
`psi`.
[`roy_dynamic_solve()`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic_solve.md)
solves the Bellman equation by backward induction;
[`roy_dynamic()`](https://brassbe1982.github.io/RoyAI/reference/roy_dynamic.md)
estimates the model from a panel by conditional choice probabilities
(`"ccp"`) or nested fixed point (`"nfxp"`).

``` r

set.seed(11)
pE <- roy_dynamic_sim(500, n_periods = 6, psi = 0.05)
fitE <- roy_dynamic(pE, cost = ~ x, method = "ccp")
fitE
#> Model E: dynamic Roy model with learning (CCP)
#> N = 500 workers, 6 periods, beta = 0.95 (fixed), AI share 56.8%, logLik -2071.83
#>              mu0           sigma0             mu_k             sd_k 
#>           1.0138           0.2951          -0.0089           0.2569 
#>          sigma_e              psi cost:(Intercept)           cost:x 
#>           0.2926           0.0500           0.0852           0.1123 
#>           lambda 
#>           0.1008
roy_dynamic_effects(fitE)[, c("t", "share_ai", "ATT", "ATU", "option_value_adopters")]
#>   t share_ai          ATT          ATU option_value_adopters
#> 1 1    0.674 -0.008889618 -0.008889618             0.7032641
#> 2 2    0.604  0.071334589 -0.058927841             0.5033113
#> 3 3    0.548  0.154454340 -0.067367246             0.3138686
#> 4 4    0.532  0.203181222 -0.054734588             0.2142857
#> 5 5    0.530  0.249395630 -0.046432088             0.1660377
#> 6 6    0.520  0.301349102 -0.042852576             0.1500000
```

The last column is the share of adopters whose expected current net gain
is negative: they try AI for the information and the skills it brings.

## 6. Monte Carlo experiments

[`roy_mc()`](https://brassbe1982.github.io/RoyAI/reference/roy_mc.md)
repeats a simulation and an estimator and reports bias, RMSE and
coverage:

``` r

mc <- roy_mc(function() roy_sim_A(1000),
             function(d) roy(y ~ x1 + x2, d ~ x1 + x2 + z, data = d, method = "twostep"),
             R = 20, seed = 1)
mc
#> RoyAI Monte Carlo: 20 replications, 0 failed; coverage at 0.95 
#>        parameter truth   mean   bias    sd  rmse mean_se coverage
#>  sel:(Intercept)  -0.2 -0.219 -0.019 0.061 0.062   0.064     1.00
#>           sel:x1   0.4  0.400  0.000 0.056 0.054   0.047     0.85
#>           sel:x2   0.2  0.202  0.002 0.078 0.076   0.090     1.00
#>            sel:z   0.8  0.808  0.008 0.062 0.061   0.055     0.90
#>   y0:(Intercept)   1.0  0.984 -0.016 0.112 0.110   0.091     0.90
#>            y0:x1   0.5  0.491 -0.009 0.055 0.055   0.046     1.00
#>            y0:x2   0.3  0.314  0.014 0.084 0.083   0.086     0.95
#>   y1:(Intercept)   1.4  1.449  0.049 0.097 0.106   0.131     1.00
#>            y1:x1   0.8  0.794 -0.006 0.054 0.053   0.059     1.00
#>            y1:x2   0.3  0.281 -0.019 0.108 0.107   0.110     0.85
#>           sigma0   1.0  0.993 -0.007 0.027 0.027     NaN      NaN
#>           sigma1   1.2  1.192 -0.008 0.039 0.039     NaN      NaN
#>             rho0  -0.3 -0.313 -0.013 0.130 0.128     NaN      NaN
#>             rho1   0.4  0.347 -0.053 0.091 0.103     NaN      NaN
```

Use `R = 500` or more in research work; the full design is in
[`inst/montecarlo-core/mc_core.R`](https://github.com/brassbe1982/RoyAI/blob/main/inst/montecarlo-core/mc_core.R)
in the GitHub repository.

## 7. Applied data: PIAAC Cycle 2 and O\*NET

[`piaac_onet_prep()`](https://brassbe1982.github.io/RoyAI/reference/piaac_onet_prep.md)
turns the PIAAC public-use file and an occupation-level AI-exposure
table into an analysis file. The main exposure measure is the
Felten-Raj-Seamans AI Occupational Exposure index with an occupational
complementarity score; the Eloundou et al. GPT-exposure score is the
robustness check (`exposure_col = "gpt_beta"`). Because PIAAC Cycle 2 is
treated as having no direct AI-use item, adoption is a proxy (AI-exposed
occupation and high ICT use at work), which is a limitation of the
applied work. PUF variable names are resolved from candidate lists and
reported, so they can be checked against the Cycle 2 codebook. The
pipeline runs here on synthetic data:

``` r

ex <- piaac_example(3000)
pd <- piaac_onet_prep(ex$piaac, ex$exposure)
attr(pd, "notes")
#> [1] "PIAAC variables used: id=SEQID, country=CNTRYID, weight=SPFWT0, earnings=EARNHRBONUSPPPC2, occupation=ISCO2C, gender=GENDER_R, schooling=YRSQUALC2, ict_work=ICTWORKC2, age=AGE_R, age_group=NA, pv_literacy=PVLIT1, pv_numeracy=PVNUM1, pv_aps=PVAPS1"
#> [2] "AI exposure measure: aioe"                                                                                                                                                                                                                             
#> [3] "plausible value 1 used; repeat over PV1-PV10 and combine with Rubin's rules"                                                                                                                                                                           
#> [4] "2936 of 3000 respondents kept (valid earnings, matched occupation, earnings trimmed at 1.0% per tail within country)"                                                                                                                                  
#> [5] "LIMITATION: adoption is a PROXY (high-exposure occupation x high within-country ICT use at work); it measures AI-ready work, not observed AI use"                                                                                                      
#> [6] "Model B split by occupational complementarity (Pizzinelli et al. 2023 style)"                                                                                                                                                                          
#> [7] "ICT indices: valid skips (no ICT use) recoded to one unit below the observed minimum"                                                                                                                                                                  
#> [8] "PIAAC Cycle 2 names confirmed against the OECD international codebook (2026-11-25)"
table(pd$s)
#> 
#>    0    1    2 
#> 2312  322  302
pd_gpt <- piaac_onet_prep(ex$piaac, ex$exposure, exposure_col = "gpt_beta")
table(main = pd$s, gpt = pd_gpt$s)
#>     gpt
#> main    0    1    2
#>    0 2292    0   20
#>    1   23  299    0
#>    2    0    0  302
```
