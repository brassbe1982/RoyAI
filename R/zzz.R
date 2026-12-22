#' @keywords internal
#' @importFrom stats coef vcov logLik nobs predict
#' @rawNamespace export(roy_copula_families)
"_PACKAGE"

.onLoad <- function(libname, pkgname) {
  .register_builtin_dependence()
  # Extension modules shipped in the package (e.g. roy_copula) register
  # their dependence families and estimators here.
  ns <- environment(.onLoad)
  if (exists("roy_copula_register", envir = ns, inherits = FALSE)) {
    tryCatch(get("roy_copula_register", envir = ns)(), error = function(e)
      warning("RoyAI: copula registration failed: ", conditionMessage(e), call. = FALSE))
  }
  invisible()
}

#' Copula families shipped with roy_copula
#'
#' Character vector of the dependence families implemented in `roy_copula`
#' (registered for [roy()] at load time by `roy_copula_register()`).
#' @name roy_copula_families
#' @format A character vector of length 5.
#' @return `roy_copula_families` is an object, not a function: a character
#'   vector of length 5 with the names of the copula families (`"gaussian"`,
#'   `"t"`, `"clayton"`, `"gumbel"`, `"frank"`). Each name is a valid value of the
#'   `family` argument of [roy_copula_fit()].
#' @examples
#' roy_copula_families
NULL
