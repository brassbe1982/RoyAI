# Aggregate an O\*NET-SOC exposure measure to ISCO-08 2-digit occupations

Occupation-level AI-exposure measures are published on the O\*NET-SOC /
SOC classification (for example the AI Occupational Exposure index of
Felten, Raj and Seamans, or the GPT-exposure scores of Eloundou et al.),
while PIAAC reports ISCO-08. This helper maps SOC codes to ISCO-08 with
a crosswalk (e.g. the BLS ISCO-08 to SOC 2010 crosswalk) and averages to
the 2-digit ISCO level, optionally weighting by employment.

## Usage

``` r
onet_to_isco2(
  exposure,
  crosswalk = isco_soc_crosswalk(),
  measures,
  weight = NULL
)
```

## Arguments

- exposure:

  Data frame with a `soc` column and one or more numeric measure
  columns.

- crosswalk:

  Data frame with columns `soc` and `isco08`; defaults to
  [`isco_soc_crosswalk()`](https://brassbe1982.github.io/RoyAI/reference/isco_soc_crosswalk.md).
  ISCO codes of 3 or more digits; many-to-many links are allowed.

- measures:

  Names of the measure columns to aggregate.

- weight:

  Optional name of an employment-weight column in `exposure`.

## Value

Data frame with `isco08_2d` and the averaged measures.

## Examples

``` r
cw <- isco_soc_crosswalk()
set.seed(1)
ex <- data.frame(soc = unique(cw$soc), aioe = rnorm(length(unique(cw$soc))))
head(onet_to_isco2(ex, measures = "aioe"))
#>   isco08_2d        aioe
#> 1        01  0.13145436
#> 2        02  0.59405804
#> 3        03  0.10851873
#> 4        11  0.25639221
#> 5        12 -0.32984139
#> 6        13  0.08691127
```
