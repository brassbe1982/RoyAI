# PIAAC variable map

Names of the PIAAC Cycle 2 public-use-file (PUF) variables used by
[`piaac_onet_prep()`](https://brassbe1982.github.io/RoyAI/reference/piaac_onet_prep.md),
confirmed against the OECD Cycle 2 international codebook. Each element
is a vector of candidates tried in order (the Cycle 2 name first, then
the Cycle 1 name), so the same code also reads Cycle 1 files. The names
used are reported in the `variables` attribute of the prepared data.
Override any element, e.g. `piaac_varmap(earnings = "EARNHRPPPC2")` to
use earnings without bonuses.

## Usage

``` r
piaac_varmap(...)
```

## Arguments

- ...:

  Elements to override (character vectors).

## Value

A named list of character vectors.

## Details

Notes from the codebook: `ISCO2C` is the 2-digit ISCO-08 code of the
current job; `EARNHRBONUSPPPC2` is hourly earnings including bonuses for
wage and salary earners in PPP-corrected US dollars; `ICTWORKC2` is the
index of ICT use at work; `AGE_R` is suppressed in 15 PUFs, so
`AGEG10LFS` (10-year bands) is used as a fallback; plausible values run
from 1 to 10; replicate weights are `SPFWT1`-`SPFWT80` with the method
in `VEMETHOD`.

## Examples

``` r
str(piaac_varmap())
#> List of 13
#>  $ id         : chr "SEQID"
#>  $ country    : chr [1:2] "CNTRYID" "CNTRYID_E"
#>  $ weight     : chr "SPFWT0"
#>  $ earnings   : chr [1:2] "EARNHRBONUSPPPC2" "EARNHRBONUSPPP"
#>  $ occupation : chr "ISCO2C"
#>  $ age        : chr "AGE_R"
#>  $ age_group  : chr "AGEG10LFS"
#>  $ gender     : chr "GENDER_R"
#>  $ schooling  : chr [1:2] "YRSQUALC2" "YRSQUAL"
#>  $ ict_work   : chr [1:2] "ICTWORKC2" "ICTWORK"
#>  $ pv_literacy: chr "PVLIT"
#>  $ pv_numeracy: chr "PVNUM"
#>  $ pv_aps     : chr "PVAPS"
```
