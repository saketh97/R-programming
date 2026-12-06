# deploy.R -- deploy the api-demo Shiny app to shinyapps.io
# Run from the folder that CONTAINS the api-demo folder:
#   source("deploy.R")

#rsconnect::setAccountInfo(name='*',
#                          token='****',
#                          secret='****')
# ---- Settings (edit these) --------------------------------------------
ACCOUNT  <- "*"   # shown by rsconnect::accounts()
APP_DIR  <- "Shinyapp"            # folder containing app.R
APP_NAME <- "Shinyapp"            # name on shinyapps.io (becomes part of the URL)
# -----------------------------------------------------------------------
2
# 1. Check required packages
needed  <- c("shiny", "httr", "jsonlite", "rsconnect")
missing <- needed[!vapply(needed, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing) > 0) {
  stop("Missing packages: ", paste(missing, collapse = ", "),
       "\nInstall them with install.packages().")
}

# 2. Check the app folder and file exist
if (!file.exists(file.path(APP_DIR, "app.R"))) {
  stop("Could not find ", file.path(APP_DIR, "app.R"),
       "\nCurrent working directory is: ", getwd())
}

# 3. Check the account is registered (token/secret are NOT stored in this file)
if (!(ACCOUNT %in% rsconnect::accounts()$name)) {
  stop("Account '", ACCOUNT, "' is not registered.\n",
       "Run once: rsconnect::setAccountInfo(name = '...', token = '...', secret = '...')\n",
       "Get the values from shinyapps.io > Account > Tokens.")
}

# 4. Deploy
rsconnect::deployApp(
  appDir      = APP_DIR,
  appName     = APP_NAME,
  account     = ACCOUNT,
  forceUpdate = TRUE,
  launch.browser = TRUE
)

message("\nDeployed: https://", ACCOUNT, ".shinyapps.io/", APP_NAME, "/")