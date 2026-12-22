# Simulate from the copula generalized Roy model (Model C)

Simulate from the copula generalized Roy model (Model C)

## Usage

``` r
roy_copula_sim(
  n,
  beta,
  gamma,
  sigma,
  tau,
  family = "gaussian",
  nu = NULL,
  kappa = NULL,
  type = c("ordered", "mnl"),
  link = c("probit", "logit"),
  covariates = NULL
)
```

## Arguments

- n:

  sample size

- beta:

  list of J coefficient vectors (intercept first) on X = (1, x1, ...)

- gamma:

  selection coefficients on Z = (1, x1, z1, ...); for type = "mnl" a
  matrix with one column per regime 1..J-1

- sigma:

  outcome error sds (length J)

- tau:

  Kendall's tau between each U_j and its selection uniform (length J)

- family:

  copula family

- nu:

  t-copula df

- kappa:

  interior cutpoints beyond 0 (length J-2, increasing; ordered)

- type:

  "ordered" or "mnl" (Lee 1983 DGP with i.i.d. Gumbel utilities)

- link:

  "probit" or "logit" (ordered model)

- covariates:

  data.frame of covariates; default x1 ~ N(0,1), z1 ~ N(0,1), z2 ~
  Bernoulli(0.5). Columns are taken in order: X uses the first
  `length(beta[[1]]) - 1` columns, Z the first `nrow(gamma) - 1`.

## Value

data.frame with y, s (observed regime), potential outcomes y0, ...,
y(J-1), selection uniform(s) and covariates

## Examples

``` r
set.seed(1)
d <- roy_copula_sim(1000, beta = list(c(0.5, 0.3), c(1, 0.5)),
                    gamma = c(0.2, 0.3, 0.8, 0.6), sigma = c(0.8, 1),
                    tau = c(-0.3, 0.4), family = "frank")
table(d$s)
#> 
#>   0   1 
#> 343 657 
mean(d$y1 - d$y0)
#> [1] 0.4817553
```
