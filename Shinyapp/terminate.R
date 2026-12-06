# teardown.R -- stop the app and clean up local credentials
# Run from the same folder as deploy.R:
#   source("teardown.R")

# ---- Settings (must match deploy.R) -----------------------------------
ACCOUNT  <- "*"
APP_NAME <- "Shinyapp"
APP_DIR  <- "Shinyapp"
# -----------------------------------------------------------------------

# 1. Stop all running instances of the app
try(rsconnect::terminateApp(appName = APP_NAME, account = ACCOUNT), silent = FALSE)

# 2. Remove the local deployment record
unlink(file.path(APP_DIR, "rsconnect"), recursive = TRUE)

# 3. Remove the stored token/secret from this computer
#try(rsconnect::removeAccount(ACCOUNT), silent = FALSE)

message("\nStill to do manually in the shinyapps.io dashboard:")
message("  1. Applications > ", APP_NAME, " > Archive, then delete it from the Archived list")
message("  2. Account > Tokens > delete the token you used")
message("  3. Account > Billing > confirm you are on the Free plan")