# Construct a dependence family

Construct a dependence family

## Usage

``` r
roy_dependence(
  name,
  h,
  npar,
  linkinv,
  link,
  start,
  tau = NULL,
  cond_mean = NULL,
  par_names = if (npar == 1) "theta" else paste0("theta", seq_len(npar))
)
```

## Arguments

- name:

  Family name, e.g. `"gaussian"`.

- h:

  Function `h(v, u, theta)` returning \\P(V \le v \mid U = u)\\ for
  vectors of uniforms `u`, `v` and a parameter vector `theta`.

- npar:

  Number of dependence parameters per outcome-selection pair.

- linkinv:

  Map from unconstrained real vector `eta` to `theta`.

- link:

  Inverse of `linkinv`.

- start:

  Default starting value of `theta`.

- tau:

  Optional function `tau(theta)` giving Kendall's tau, used for
  reporting and for comparing families on a common scale.

- cond_mean:

  Optional closed form for \\E\[U_s \mid U_D \> c\]\\; when absent the
  core integrates numerically (see
  [`roy_potential()`](https://brassbe1982.github.io/RoyAI/reference/roy_potential.md)).

- par_names:

  Names of the elements of `theta`.

## Value

An object of class `roy_dependence`.

## Examples

``` r
# a copy of the Gaussian family under a new name, built from its pieces
g <- roy_dep_gaussian()
g2 <- roy_dependence("gaussian_copy", h = g$h, npar = 1, linkinv = g$linkinv,
                     link = g$link, start = g$start, tau = g$tau)
g2
#> <roy_dependence> gaussian_copy with 1 parameter(s): theta 
```
