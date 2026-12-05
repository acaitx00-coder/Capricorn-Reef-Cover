# All paths are relative to the project. Source this file from Capricorn-Reef-Cover.Rproj.
inventory <- jsonlite::fromJSON("data/reef_inventory.json")
sites <- unique(subset(inventory, a_sector=="CB" & p_code=="LTMP",
                       select=c(aims_reef_name, latitude, longitude)))
sites <- sites[order(sites$aims_reef_name),]
stopifnot(!anyDuplicated(sites$aims_reef_name))
years <- 2024:2026
extract_reef <- function(name) {
  path <- file.path("data",paste0(gsub(" ","_",name,fixed=TRUE),".json"))
  raw <- jsonlite::fromJSON(path)
  d <- subset(raw, domain_name==name & domain_category=="reef" &
              project_code=="LTMP" & data_type=="manta" & variable=="HC" &
              purpose=="MANTA" & reef_zone=="_" & report_year %in% years)
  data.frame(reef=d$domain_name,year=d$report_year,
    survey_decimal_year=as.numeric(d$date),cover=100*d$mean,
    lower=100*d$lower,upper=100*d$upper)
}
observed <- do.call(rbind,lapply(sites$aims_reef_name,extract_reef))
stopifnot(!anyDuplicated(observed[c("reef","year")]),!anyNA(observed),
          all(observed$cover>=0 & observed$cover<=100),
          all(observed$lower<=observed$cover & observed$cover<=observed$upper))
grid <- expand.grid(reef=sites$aims_reef_name,year=years,stringsAsFactors=FALSE)
audit <- merge(grid,observed,by=c("reef","year"),all.x=TRUE)
complete_names <- names(which(table(observed$reef)==length(years)))
audit$panel <- audit$reef %in% complete_names
panel <- subset(audit,panel)
wide <- reshape(panel[c("reef","year","cover")],idvar="reef",timevar="year",direction="wide")
wide$change_24_25 <- wide$cover.2025-wide$cover.2024
wide$change_25_26 <- wide$cover.2026-wide$cover.2025
wide$change_24_26 <- wide$cover.2026-wide$cover.2024
wide <- wide[order(wide$change_24_26),]
annual <- do.call(rbind,lapply(years,function(y){
  d <- subset(audit,year==y & !is.na(cover))
  data.frame(year=y,n_all=nrow(d),all_mean=mean(d$cover),n_panel=sum(d$panel),
             panel_mean=mean(d$cover[d$panel]),panel_median=median(d$cover[d$panel]))
}))
# Repeat the paired calculation while omitting one reef at a time.
loo <- data.frame(omitted=wide$reef,
  mean_change=sapply(wide$reef,function(s) mean(wide$change_24_26[wide$reef!=s])))
stopifnot(nrow(wide)>=3, nrow(panel)==nrow(wide)*3,
          isTRUE(all.equal(mean(wide$change_24_26),diff(annual$panel_mean[c(1,3)]))))
dir.create("results",showWarnings=FALSE)
write.csv(audit,"results/coverage_audit.csv",row.names=FALSE,na="")
write.csv(annual,"results/annual_summary.csv",row.names=FALSE)
write.csv(wide,"results/paired_changes.csv",row.names=FALSE)
write.csv(loo,"results/leave_one_out.csv",row.names=FALSE)

