# Convert SOC 2018 occupation measures to SOC 2010

O*NET 31.0 and the GPT-exposure ratings use O*NET-SOC 2019 codes (built
on SOC 2018), while the AIOE and the ISCO crosswalk use SOC 2010. This
averages SOC 2018 measures onto SOC 2010 codes with the BLS
`soc_2010_to_2018_crosswalk.xlsx`.

## Usage

``` r
soc18_to_soc10(x, xwalk, measures)
```

## Arguments

- x:

  Data frame with `soc` (SOC 2018, "XX-XXXX") and measure columns.

- xwalk:

  Data frame with columns `soc2010` and `soc2018`.

- measures:

  Measure columns to convert.

## Value

Data frame with `soc` (SOC 2010) and the averaged measures.

## Examples

``` r
xw <- data.frame(soc2010 = c("15-1131", "15-1131", "43-9021"),
                 soc2018 = c("15-1251", "15-1252", "43-9021"))
x <- data.frame(soc = c("15-1251", "15-1252", "43-9021"), gpt = c(0.6, 0.8, 0.9))
soc18_to_soc10(x, xw, "gpt")
#>       soc gpt
#> 1 15-1131 0.7
#> 2 43-9021 0.9
```
