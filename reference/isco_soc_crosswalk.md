# ISCO-08 to SOC 2010 crosswalk shipped with RoyAI

Reads `inst/extdata/isco08_soc10.csv`: a one-to-many crosswalk from
3-digit ISCO-08 groups to detailed SOC 2010 occupations, taken from the
`iscoCrosswalks` package (MIT licence; IBS, after Hardy, Keister and
Lewandowski 2018, built on the BLS ISCO-08/SOC 2010 crosswalk). See
`isco08_soc10_SOURCE.txt` in the same folder. The official BLS file can
be used instead by passing it to
[`onet_to_isco2()`](https://brassbe1982.github.io/RoyAI/reference/onet_to_isco2.md).

## Usage

``` r
isco_soc_crosswalk()
```

## Value

Data frame with `isco08`, `soc` (SOC 2010, "XX-XXXX"), and labels.

## Examples

``` r
cw <- isco_soc_crosswalk()
head(cw[, c("isco08", "soc")])
#>   isco08     soc
#> 1    011 55-1011
#> 2    011 55-1012
#> 3    011 55-1013
#> 4    011 55-1014
#> 5    011 55-1015
#> 6    011 55-1016
```
