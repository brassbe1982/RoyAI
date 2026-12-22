# Occupational complementarity to AI from O\*NET work context

Builds an occupation-level complementarity score in the spirit of
Pizzinelli, Panton, Mendes Tavares, Cazzaniga and Li (2023, IMF Working
Paper 23/216): occupations whose tasks involve communication,
responsibility for others, physical presence, critical decisions,
unstructured work and high skill requirements are treated as shielded
by, and complementary to, AI. Each O*NET work-context item (scale "CX",
1-5) and the Job Zone (1-5) are rescaled to \[0, 1\]; items are averaged
within six components and the score is the mean of the components. This
is an **approximation** of the published index: the item list follows
the paper's components as closely as O*NET 31.0 allows, and routine
items enter reversed.

## Usage

``` r
onet_complementarity(work_context, job_zones)
```

## Arguments

- work_context:

  Data frame read from O\*NET `work_context.csv`.

- job_zones:

  Data frame read from O\*NET `job_zones.csv`.

## Value

Data frame with `soc` (6-digit, "XX-XXXX"), the six components and
`complementarity`.

## Examples

``` r
items <- c("Face-to-Face Discussions with Individuals and Within Teams",
  "Public Speaking", "Health and Safety of Other Workers",
  "Work Outcomes and Results of Other Workers",
  "Outdoors, Exposed to All Weather Conditions", "Physical Proximity",
  "Consequence of Error", "Freedom to Make Decisions",
  "Frequency of Decision Making", "Determine Tasks, Priorities and Goals",
  "Degree of Automation", "Importance of Repeating Same Tasks")
g <- expand.grid(code = c("11-1011.00", "43-9021.00"), item = items,
                 stringsAsFactors = FALSE)
set.seed(1)
work_context <- data.frame(`O*NET-SOC Code` = g$code, `Element Name` = g$item,
                           `Scale ID` = "CX", `Data Value` = runif(nrow(g), 1, 5),
                           check.names = FALSE)
job_zones <- data.frame(`O*NET-SOC Code` = c("11-1011.00", "43-9021.00"),
                        `Job Zone` = c(5, 2), check.names = FALSE)
onet_complementarity(work_context, job_zones)
#>       soc communication responsibility  physical criticality unstructured
#> 1 11-1011     0.4191810      0.5731786 0.4175443   0.7248276    0.2645521
#> 2 43-9021     0.6401658      0.7795937 0.1191715   0.6245697    0.8132492
#>   skills complementarity
#> 1   1.00       0.5665473
#> 2   0.25       0.5377917
```
