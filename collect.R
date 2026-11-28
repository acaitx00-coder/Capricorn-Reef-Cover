# Run from the project directory. A new dated directory preserves the frozen snapshot.
base <- "https://api.aims.gov.au/data-v2.0/10.25845/5c09bc4ff315c/"
dest <- paste0("refresh-", Sys.Date())
if (dir.exists(dest)) stop("Refresh folder already exists. Use a new project copy.")
dir.create(dest)
fetch <- function(url, name) download.file(url, file.path(dest, name), mode="wb")
fetch(paste0(base,"reef"),"reef_inventory.json")
inventory <- jsonlite::fromJSON(file.path(dest,"reef_inventory.json"))
reefs <- sort(unique(subset(inventory,a_sector=="CB" & p_code=="LTMP")$aims_reef_name))
for (name in reefs) {
  url <- paste0(base,"data?domain_category=reef&data_type=manta&domain_name=",
                utils::URLencode(name,reserved=TRUE))
  fetch(url,paste0(gsub(" ","_",name,fixed=TRUE),".json"))
}
message("Downloaded ", length(reefs), " reef files and the inventory to ",dest)

