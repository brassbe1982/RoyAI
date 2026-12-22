# Read PIAAC Cycle 2 public-use CSV files

Reads and stacks the country files `prg<cnt>p2.csv` (semicolon
separated, as distributed by the OECD) with base R. All columns are read
as character so that the PUF missing codes (".n", ".v", ...) survive;
[`piaac_onet_prep()`](https://brassbe1982.github.io/RoyAI/reference/piaac_onet_prep.md)
converts them to `NA`. Columns absent from a country's file (suppressed
variables) are filled with `NA`.

## Usage

``` r
read_piaac_puf(folder, countries = NULL, columns = NULL)
```

## Arguments

- folder:

  Folder holding the PUF CSV files.

- countries:

  Optional ISO3 codes to read (matched against file names), e.g.
  `piaac_analysis_countries()$iso3`.

- columns:

  Optional subset of columns to keep.

## Value

A data frame.

## Examples

``` r
ex <- piaac_example(n = 200)
dir <- file.path(tempdir(), "puf")
dir.create(dir, showWarnings = FALSE)
utils::write.csv2(ex$piaac, file.path(dir, "prgchlp2.csv"), row.names = FALSE)
puf <- read_piaac_puf(dir, countries = "chl")
dim(puf)
#> [1] 200  12
unlink(dir, recursive = TRUE)
```
