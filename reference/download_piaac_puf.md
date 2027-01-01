# Download PIAAC Cycle 2 public-use CSV files from the OECD

Fetches `prg<cnt>p2.csv` (or the zipped CSV where the OECD distributes a
zip) from the OECD PIAAC public-use file server
(<https://webfs.oecd.org/piaac/index.html>). By downloading you accept
the OECD terms of use for the PIAAC data. Files already in `dest` are
not downloaded again. A country whose file cannot be downloaded is
skipped with a message.

## Usage

``` r
download_piaac_puf(
  countries = piaac_analysis_countries()$iso3,
  dest,
  base = "https://webfs.oecd.org/piaac/cy2-puf-data/CSV/"
)
```

## Arguments

- countries:

  ISO3 codes; defaults to
  [`piaac_analysis_countries()`](https://brassbe1982.github.io/RoyAI/reference/piaac_analysis_countries.md).

- dest:

  Destination folder, created if it does not exist. There is no default:
  nothing is written unless you name a folder.

- base:

  Base URL of the Cycle 2 CSV folder.

## Value

Character vector with the paths of the CSV files that are in `dest`,
invisibly; countries that could not be downloaded are left out.

## Examples

``` r
# \donttest{
# needs an internet connection; downloads one country file of about 13 MB
files <- download_piaac_puf("KOR", dest = tempdir())
basename(files)
#> [1] "prgkorp2.csv"
unlink(files)
# }
```
