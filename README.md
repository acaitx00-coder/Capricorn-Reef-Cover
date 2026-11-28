# Did hard coral cover fall on the same reefs?

An R study of repeated AIMS manta-tow surveys in the Capricorn Bunker sector. Read index.html offline. The 2024–2026 comparison covers eight repeatedly observed reefs. For the Chinese walkthrough see START-HERE.md.

Open ReefCover.Rproj in RStudio and run source("analysis.R") to regenerate results/ using the bundled JSON snapshots. Requires R and jsonlite. To rebuild the HTML, run rmarkdown::render("report.Rmd", output_file="index.html"). Install knitr and rmarkdown if needed. RStudio supplies Pandoc. For a new download run Rscript collect.R. That creates a separate dated folder so the data used for the report remain reproducible.

Input: AIMS public Reef Monitoring API. Attribution, endpoint and reporting period are recorded in the report. Fields lower and upper in the audit are the published reef-level bounds converted to percent. The leave-one-out table describes variation from changing the roster of reefs. These quantities have different interpretations.

