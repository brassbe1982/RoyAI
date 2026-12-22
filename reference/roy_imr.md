# Selection-correction terms

`roy_imr()` returns the inverse Mills ratios for Model A: \\\lambda_1 =
\phi(c)/\Phi(c)\\ for \\D=1\\ and \\\lambda_0 = -\phi(c)/\Phi(-c)\\ for
\\D=0\\, with \\c = Z'\gamma\\.

## Usage

``` r
roy_imr(index, d)

roy_dmf_terms(P, s)

roy_lee_terms(P, s)
```

## Arguments

- index:

  Selection index \\Z'\gamma\\.

- d:

  Selection indicator (0/1).

- P:

  n x J matrix of choice probabilities.

- s:

  Regime (0-based).

## Value

A numeric vector (`roy_imr`, `roy_lee_terms`) or an n x J matrix
(`roy_dmf_terms`).

## Details

`roy_dmf_terms()` returns, for regime `s`, the
Bourguignon-Fournier-Gurgand (2007) version of the Dubin-McFadden terms
\\m_j = E\[\varepsilon_j - \gamma_E \mid S = s\]\\: \\-\log P_s\\ for
\\j = s\\ and \\P_j \log P_j / (1 - P_j)\\ for \\j \neq s\\.

`roy_lee_terms()` returns Lee's (1983) term
\\-\phi(\Phi^{-1}(P_s))/P_s\\.

## Examples

``` r
roy_imr(c(-1, 0, 1), d = c(1, 0, 1))
#> [1]  1.5251353 -0.7978846  0.2876000
P <- matrix(c(0.5, 0.3, 0.2, 0.2, 0.5, 0.3), nrow = 2, byrow = TRUE)
roy_dmf_terms(P, s = 1)
#>              m0        m1         m2
#> [1,] -0.6931472 1.2039728 -0.4023595
#> [2,] -0.4023595 0.6931472 -0.5159883
roy_lee_terms(P, s = 1)
#> [1] -1.1589754 -0.7978846
```
