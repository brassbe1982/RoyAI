# Synthetic PIAAC-shaped data for testing the preparation pipeline

Generates fake respondents with the column names of
[`piaac_varmap()`](https://brassbe1982.github.io/RoyAI/reference/piaac_varmap.md)
and a matching fake exposure table. The numbers are synthetic and carry
no information about any country.

## Usage

``` r
piaac_example(n = 3000, seed = 1)
```

## Arguments

- n:

  Number of respondents.

- seed:

  Random seed.

## Value

A list with `piaac` and `exposure` data frames.

## Examples

``` r
ex <- piaac_example(n = 500)
dim(ex$piaac)
#> [1] 500  12
head(ex$exposure)
#>   isco08_2d      aioe complementarity  gpt_beta
#> 1        11 0.8263053       0.2507278 0.9007791
#> 2        12 0.7895174       0.3927148 0.7539699
#> 3        13 0.7029750       0.1780083 0.8029751
#> 4        14 0.7679703       0.2366228 0.7183910
#> 5        21 0.7630525       0.8215847 0.6977799
#> 6        22 0.6569060       0.4225688 0.5568525
```
