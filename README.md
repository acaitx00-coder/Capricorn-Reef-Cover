# Hard coral cover on eight Capricorn Bunker reefs

I compared the same eight reefs across the 2024, 2025 and 2026 AIMS reporting years. Mean hard coral cover fell from 55.8% to 20.7%. Matching the reefs kept differences in survey coverage from changing the comparison group.

[Read the illustrated report](https://acaitx00-coder.github.io/Capricorn-Reef-Cover/) · [Paired reef results](results/paired_changes.csv)

From the repository root, run `source("analysis.R")` with jsonlite installed to reproduce the tables. Run `rmarkdown::render("report.Rmd", output_file="index.html")` to rebuild the report. The JSONs in `data/` preserve the AIMS survey release used here. Running `source("collect.R")` downloads an updated release to a separate dated folder.

[Australian Institute of Marine Science reef monitoring](https://apps.aims.gov.au/reef-monitoring/)
