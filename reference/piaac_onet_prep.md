# Prepare a PIAAC Cycle 2 + O\*NET analysis file for RoyAI

Merges an occupation-level AI-exposure table onto PIAAC respondents,
builds the outcome (log hourly earnings), human-capital covariates, a
skill measure from one plausible value, and the selection variables for
Model A (`d`) and Model B (`s`).

## Usage

``` r
piaac_onet_prep(
  piaac,
  exposure,
  varmap = piaac_varmap(),
  pv = 1,
  thresholds = list(exposure = 0.5, ict = 2/3, complementarity = 0.5),
  adoption = NULL,
  min_wage_ppp = 1,
  exposure_col = "aioe",
  extra = NULL,
  trim = 0.01
)
```

## Arguments

- piaac:

  Data frame of the PIAAC public-use file (one or more countries).

- exposure:

  Data frame with `isco08_2d`, the exposure column named by
  `exposure_col`, and (for Model B) `complementarity`, e.g. from
  [`onet_to_isco2()`](https://brassbe1982.github.io/RoyAI/reference/onet_to_isco2.md).

- varmap:

  Variable map, see
  [`piaac_varmap()`](https://brassbe1982.github.io/RoyAI/reference/piaac_varmap.md).

- pv:

  Which plausible value to use (1-10). Full analyses should repeat over
  all plausible values and combine with Rubin's rules.

- thresholds:

  List with quantiles `exposure`, `ict` and `complementarity`.

- adoption:

  Optional function returning the regime for each row.

- min_wage_ppp:

  Drop hourly earnings below this value (top/bottom coding and
  misreporting).

- exposure_col:

  Column of `exposure` used as the AI-exposure measure. The main
  specification uses the Felten-Raj-Seamans AI Occupational Exposure
  index (`"aioe"`); rerun with the Eloundou et al. GPT-exposure score
  (e.g. `"gpt_beta"`) as a robustness check.

- extra:

  Optional named character vector of further PUF variables to carry
  along as numeric columns, e.g. `c(ict_home = "ICTHOMEC2")`. PUF CSV
  missing codes (".v", ".n", ...) become `NA`.

- trim:

  Share of hourly earnings trimmed at each tail within country (default
  1 percent), against misreporting and extreme values.

## Value

A data frame with `id`, `country`, `weight`, `log_wage`, `skill_lit`,
`skill_num`, `skill_aps`, `age`, `age2`, `female`, `schooling`,
`ict_work`, `isco08_2d`, `ai_exposure`, `complementarity`, `d`, `s`;
attribute `notes` lists the assumptions used.

## Details

**Regime definition (a documented limitation).** PIAAC Cycle 2
(fieldwork 2022-23) is treated as having no direct question on
generative-AI use, so adoption is proxied and the regimes measure
AI-ready work rather than observed AI use. Unless `adoption` is
supplied:

- Model A: `d = 1` if the occupation's AI exposure is above the
  `thresholds$exposure` quantile **and** the worker's ICT use at work is
  above the within-country `thresholds$ict` quantile.

- Model B, following the exposure-complementarity split of Pizzinelli et
  al. (2023, IMF): `s = 0` (human-only) if not adopting; among adopters
  `s = 1` (AI-augmented) if occupational complementarity is above the
  `thresholds$complementarity` quantile, else `s = 2` (AI-dominant).

Supply `adoption = function(df) <integer 0/1/2 vector>` to use your own
definition (for example a survey item on AI tool use, if available).

## Examples

``` r
ex <- piaac_example(n = 1000)
d <- piaac_onet_prep(ex$piaac, ex$exposure)
head(d)
#>    id country   weight log_wage  skill_lit   skill_num  skill_aps age  age2
#> 1 567     CCC 283.9312 4.045930  1.5085382  1.55302799  2.0180938  51 26.01
#> 2 938     AAA 219.1588 3.555690 -0.1043819 -0.65011337 -0.2471402  17  2.89
#> 3 529     CCC 173.4937 4.259488 -0.7900186 -0.30104925 -0.9673890  33 10.89
#> 4 362     AAA 248.7996 3.750536 -0.2064745 -0.08644229 -0.5170598  18  3.24
#> 5 792     AAA 288.8095 3.745492  0.8196319  0.67523241  1.3367561  59 34.81
#> 6 587     AAA 167.0802 4.174617  1.0299750  1.23172553  1.7369963  64 40.96
#>   female schooling ict_work isco08_2d ai_exposure complementarity d s
#> 1      1         8 2.351988        11   0.7253182       0.7319694 0 0
#> 2      1         9 2.165548        11   0.7253182       0.7319694 0 0
#> 3      0         7 3.234146        11   0.7253182       0.7319694 1 1
#> 4      1         6 2.912889        11   0.7253182       0.7319694 1 1
#> 5      0        15 1.905443        11   0.7253182       0.7319694 0 0
#> 6      0        20 2.905712        11   0.7253182       0.7319694 1 1
```
