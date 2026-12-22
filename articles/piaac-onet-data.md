# Preparing PIAAC and O\*NET data

RoyAI includes tools that link the OECD Survey of Adult Skills (PIAAC,
Cycle 2) to occupation-level measures of AI exposure. This guide runs
the pipeline on **synthetic** data made by
[`piaac_example()`](https://brassbe1982.github.io/RoyAI/reference/piaac_example.md).
The numbers below say nothing about any country.

``` r

library(RoyAI)
ex <- piaac_example(3000)
dim(ex$piaac)
#> [1] 3000   12
head(ex$exposure)
#>   isco08_2d      aioe complementarity  gpt_beta
#> 1        11 0.8074089       0.2746737 0.7824477
#> 2        12 0.8081211       0.5120182 0.7403257
#> 3        13 0.7817483       0.7977473 0.8367977
#> 4        14 0.8541849       0.5658584 0.7156358
#> 5        21 0.5663190       0.2243574 0.6716002
#> 6        22 0.6173719       0.5195440 0.6082098
```

## Build the analysis file

``` r

d <- piaac_onet_prep(ex$piaac, ex$exposure)
str(d[, c("country", "log_wage", "skill_num", "ict_work", "ai_exposure", "d", "s")])
#> 'data.frame':    2936 obs. of  7 variables:
#>  $ country    : chr  "BBB" "AAA" "AAA" "AAA" ...
#>  $ log_wage   : num  3.14 4.84 4.38 3.52 4.21 ...
#>  $ skill_num  : num  -1.734 -0.491 0.45 0.882 -0.594 ...
#>  $ ict_work   : num  1.92 1.4 1.11 2.54 2.02 ...
#>  $ ai_exposure: num  0.807 0.807 0.807 0.807 0.807 ...
#>  $ d          : int  0 0 0 1 0 0 1 1 1 0 ...
#>  $ s          : int  0 0 0 2 0 0 2 2 2 0 ...
attr(d, "notes")
#> [1] "PIAAC variables used: id=SEQID, country=CNTRYID, weight=SPFWT0, earnings=EARNHRBONUSPPPC2, occupation=ISCO2C, gender=GENDER_R, schooling=YRSQUALC2, ict_work=ICTWORKC2, age=AGE_R, age_group=NA, pv_literacy=PVLIT1, pv_numeracy=PVNUM1, pv_aps=PVAPS1"
#> [2] "AI exposure measure: aioe"                                                                                                                                                                                                                             
#> [3] "plausible value 1 used; repeat over PV1-PV10 and combine with Rubin's rules"                                                                                                                                                                           
#> [4] "2936 of 3000 respondents kept (valid earnings, matched occupation, earnings trimmed at 1.0% per tail within country)"                                                                                                                                  
#> [5] "LIMITATION: adoption is a PROXY (high-exposure occupation x high within-country ICT use at work); it measures AI-ready work, not observed AI use"                                                                                                      
#> [6] "Model B split by occupational complementarity (Pizzinelli et al. 2023 style)"                                                                                                                                                                          
#> [7] "ICT indices: valid skips (no ICT use) recoded to one unit below the observed minimum"                                                                                                                                                                  
#> [8] "PIAAC Cycle 2 names confirmed against the OECD international codebook (2026-11-25)"
```

## Know what the adoption variable measures

The package treats PIAAC Cycle 2 as having no direct question on AI use,
so adoption is a **proxy**: a worker in an AI-exposed occupation who
also uses ICT heavily at work. It measures AI-ready work, not observed
AI use. If your data have a direct item, pass your own rule:

``` r

own <- piaac_onet_prep(ex$piaac, ex$exposure,
  adoption = function(df) as.integer(df$ict_work > median(df$ict_work, na.rm = TRUE)))
table(own$d)
#> 
#>    0    1 
#> 1468 1468
```

## Use the real files

Downloading the public-use files means accepting the OECD terms of use.

``` r

download_piaac_puf(c("CHL", "ITA"), dest = "data")
piaac <- read_piaac_puf("data", countries = c("CHL", "ITA"))
```

Exposure measures come from their own sources:

| Step | Function | Source |
|----|----|----|
| Complementarity score | [`onet_complementarity()`](https://brassbe1982.github.io/RoyAI/reference/onet_complementarity.md) | O\*NET work context and job zones |
| Combine measures by SOC code | [`onet_exposure_soc()`](https://brassbe1982.github.io/RoyAI/reference/onet_exposure_soc.md) | Felten, Raj and Seamans; Eloundou et al. |
| Move from SOC to ISCO-08 | [`onet_to_isco2()`](https://brassbe1982.github.io/RoyAI/reference/onet_to_isco2.md) | Crosswalk included in the package |

## Before you report results

- Repeat the analysis over all ten plausible values (`pv = 1` to `10`)
  and combine them with Rubin’s rules.
- Rerun it with the second exposure measure,
  `exposure_col = "gpt_beta"`.
- Look for a defensible exclusion restriction, and read
  [`roy_diagnostics()`](https://brassbe1982.github.io/RoyAI/reference/roy_diagnostics.md)
  before
  [`roy_effects()`](https://brassbe1982.github.io/RoyAI/reference/roy_effects.md).
