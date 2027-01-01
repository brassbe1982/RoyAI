## Resubmission

This is a resubmission. Thank you for the review of RoyAI 0.3.0 (Konstanze
Lauseker, 22 December 2026). Version 0.3.1 makes these changes:

* T and F: the argument `T` of `roy_dynamic_solve()` and `roy_dynamic_sim()` is
  renamed `n_periods`, and no object, argument or list element in the package
  is called `T` or `F` any more.
* `\value`: added to `roy_copula_families.Rd`, with the class and the meaning
  of the object. Every other help page of an exported object has `\value`.
* `\dontrun{}`: no longer used. The example of `read_soc_2010_2018()` now runs
  on a small file shipped in `inst/extdata`. The example of
  `download_piaac_puf()` is in `\donttest{}` because it downloads about 13 MB;
  if the server cannot be reached the function gives a message, not an error.
  The two other examples that were in `\donttest{}` were shortened and unwrapped.
* Writing files: `download_piaac_puf()` had the default `dest = "."`. The
  default is removed, so the user must name the folder. It is the only
  function that writes files for the user. Examples and tests write
  to `tempdir()` only; the vignette writes no files.
* options(), par(), working directory: the only change to any of them in the
  package's functions is `options(timeout = )` in `download_piaac_puf()`, which
  is reset by an immediate `on.exit()`. Examples, tests and the vignette
  change none of them. The research scripts in `inst/scripts` and
  `inst/montecarlo*`, which did write files and set `par()` and `options()`,
  are no longer in the package.

## Submission

RoyAI is a new package; no version of it is on CRAN yet.

RoyAI estimates generalized Roy selection models of human-AI complementarity:
binary, multinomial and ordered copula Roy models, a copula model for
continuous treatment intensity with a mass of non-users, and a dynamic Roy
model with learning, with average, marginal and local average treatment
effects.

## Test environments

* Ubuntu 24.04, R 4.3.3: `R CMD check --as-cran --run-donttest` on the tarball
  built by `R CMD build`: Status OK. Complete test suite with
  `NOT_CRAN = "true"`: 178 expectations, 0 failures.
* Windows 11 x64 (maintainer's machine), R 4.6.2 ucrt: `R CMD check --as-cran
  --run-donttest`: 0 errors, 0 warnings, 2 notes (see below).
* win-builder, R-devel (2026-12-27 r91164 ucrt): 0 errors, 0 warnings, 1 note
  (see below).
* GitHub Actions (`R CMD check --no-manual`, complete test suite): Windows,
  macOS and Ubuntu with R release, devel and oldrel-1: all 9 jobs passed.

## R CMD check results

0 errors | 0 warnings | 1 note

* `checking CRAN incoming feasibility ... NOTE`
  `Maintainer: 'Ibrahim Niankara <Ibrahim.niankara@aau.ac.ae>'`
  `New submission`

  This is a first submission.

  On Windows and win-builder this note also listed
  `https://ieeexplore.ieee.org/document/11450624` in `inst/CITATION` (status
  202). That URL has since been removed; the entry keeps its DOI.

The second note on the Windows machine only,
`checking for detritus in the temp directory ... 'lastMiKTeXException'`,
is a file left by the local MiKTeX installation, not by the package.

Words in DESCRIPTION that a spell checker may flag are proper names
(Bourguignon, Dubin, Fournier, Gurgand, Heckman, Hotz, Niankara), "et al.", or
terms of the field (complementarity, pluggable).

## Timing

On the machine above: examples 34 seconds, tests 50 seconds, vignette 85
seconds. No example takes more than 5 seconds. The ten slowest test blocks
call `testthat::skip_on_cran()`; they run when `NOT_CRAN` is `"true"` and pass.

## Other

* No compiled code. Imports only stats, utils and numDeriv. Packages in
  Suggests are used conditionally.
* Examples, tests and the vignette use one core.
* Every exported function has an example. Only `download_piaac_puf()`, which
  needs the internet, has its example in `\donttest{}`.
* Nothing is written outside `tempdir()`; the example of `read_piaac_puf()`
  writes a small file to `tempdir()` and deletes it.
* Source and issue tracker: <https://github.com/brassbe1982/RoyAI>.

## Downstream dependencies

None (new package).
