# Download PIAAC Cycle 2 public-use CSV files from the OECD

Fetches `prg<cnt>p2.csv` (or the zipped CSV where the OECD distributes a
zip) from the OECD PIAAC public-use file server
(<https://webfs.oecd.org/piaac/index.html>). By downloading you accept
the OECD terms of use for the PIAAC data.

## Usage

``` r
download_piaac_puf(
  countries = piaac_analysis_countries()$iso3,
  dest = ".",
  base = "https://webfs.oecd.org/piaac/cy2-puf-data/CSV/"
)
```

## Arguments

- countries:

  ISO3 codes; defaults to
  [`piaac_analysis_countries()`](https://brassbe1982.github.io/RoyAI/reference/piaac_analysis_countries.md).

- dest:

  Destination folder.

- base:

  Base URL of the Cycle 2 CSV folder.

## Value

Paths of the CSV files, invisibly.

## Examples

``` r
if (FALSE) { # \dontrun{
# needs an internet connection; downloads one country file of several MB
files <- download_piaac_puf("CHL", dest = tempdir())
} # }
```
