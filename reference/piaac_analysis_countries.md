# Countries whose Cycle 2 PUF has every variable the RoyAI application needs

From the OECD file `piaac-cy2-missing_variables-puf.xlsx`: the countries
whose public-use file keeps `ISCO2C`, `EARNHRBONUSPPPC2`, `YRSQUALC2`,
`GENDER_R`, `ICTWORKC2` and the plausible values. Earnings are
suppressed in 17 PUFs and 2-digit occupation in 12, which leaves ten.
The released CSV files (checked 2026-11-25) suppress more than that
table says: Croatia and Lithuania code every `ISCO2C` as 999 ("not
stated"), and Spain and the Slovak Republic have no valid hourly
earnings. That leaves these six.

## Usage

``` r
piaac_analysis_countries()
```

## Value

A data frame with ISO3 code, numeric `CNTRYID` and country name.

## Examples

``` r
piaac_analysis_countries()
#>   iso3 cntryid    name
#> 1  CHL     152   Chile
#> 2  CZE     203 Czechia
#> 3  FRA     250  France
#> 4  ISR     376  Israel
#> 5  LVA     428  Latvia
#> 6  POL     616  Poland
```
