# Assemble SOC-level AI exposure measures

Merges the Felten-Raj-Seamans AIOE (6-digit SOC 2010), the Eloundou et
al. GPT-exposure ratings (O\*NET-SOC 2019, averaged to 6 digits) and the
complementarity score from
[`onet_complementarity()`](https://brassbe1982.github.io/RoyAI/reference/onet_complementarity.md)
into one table ready for
[`onet_to_isco2()`](https://brassbe1982.github.io/RoyAI/reference/onet_to_isco2.md).

## Usage

``` r
onet_exposure_soc(aioe, gpt, complementarity, soc_xwalk = NULL)
```

## Arguments

- aioe:

  Data frame with columns `SOC Code` and `AIOE` (Appendix A of
  `AIOE_DataAppendix.xlsx`).

- gpt:

  Data frame read from `data/occ_level.csv` of the GPTs-are-GPTs
  repository (`O*NET-SOC Code`, `dv_rating_beta`, `human_rating_beta`).

- complementarity:

  Output of
  [`onet_complementarity()`](https://brassbe1982.github.io/RoyAI/reference/onet_complementarity.md).

- soc_xwalk:

  Optional SOC 2010-2018 crosswalk from
  [`read_soc_2010_2018()`](https://brassbe1982.github.io/RoyAI/reference/read_soc_2010_2018.md).
  When supplied, the GPT and complementarity measures (SOC 2018 based)
  are converted to SOC 2010 to match the AIOE and the ISCO crosswalk;
  otherwise codes are matched as they are.

## Value

Data frame with `soc`, `aioe`, `gpt_beta`, `gpt_beta_human`,
`complementarity`.

## Examples

``` r
aioe <- data.frame(`SOC Code` = c("11-1011", "43-9021"), AIOE = c(1.2, -0.4),
                   check.names = FALSE)
gpt <- data.frame(`O*NET-SOC Code` = c("11-1011.00", "43-9021.00"),
                  dv_rating_beta = c(0.5, 0.8), human_rating_beta = c(0.4, 0.7),
                  check.names = FALSE)
comp <- data.frame(soc = c("11-1011", "43-9021"), complementarity = c(0.7, 0.3))
onet_exposure_soc(aioe, gpt, comp)
#>       soc aioe gpt_beta gpt_beta_human complementarity
#> 1 11-1011  1.2      0.5            0.4             0.7
#> 2 43-9021 -0.4      0.8            0.7             0.3
```
