# deploy.R -- deploy the api-demo Shiny app to shinyapps.io
# Run from the folder that CONTAINS the api-demo folder:
#   source("deploy.R")


# ---- Settings (edit these) --------------------------------------------
ACCOUNT  <- "*"   # shown by rsconnect::accounts()
APP_DIR  <- "Shinyapp"            # folder containing app.R
APP_NAME <- "Shinyapp"            # name on shinyapps.io (becomes part of the URL)
# -----------------------------------------------------------------------

# registet account info
#rsconnect::setAccountInfo(name='*',
#                          token='****',
#                          secret='****')

# Deploy
rsconnect::deployApp(
  appDir      = APP_DIR,
  appName     = APP_NAME,
  account     = ACCOUNT,
  forceUpdate = TRUE,
  launch.browser = TRUE
)

message("\nDeployed: https://", ACCOUNT, ".shinyapps.io/", APP_NAME, "/")



################################################################################
# for postit connect

# Before the first run, set your Connect API key as an environment variable
# (do NOT paste it in this file). In ~/.Renviron add a line:
#   CONNECT_API_KEY=your-key-here
# Then restart R. Create the key in Connect: profile > API Keys (Publisher role).

# ---- Settings (edit these) --------------------------------------------
SERVER_URL  <- "https://connect.yourcompany.com"  # your Connect server
SERVER_NAME <- "company"                          # local nickname for the server
CONNECT_USER <- "your-connect-username"           # your Connect username
APP_DIR     <- "api-demo"                         # folder containing app.R
APP_NAME    <- "api-demo"                         # content name on the server
APP_TITLE   <- "API Demo"                         # title shown in Connect

# Environment variables to forward to the app (names only; values are read
# from your local environment). Leave empty to set them in Connect > Vars instead.
FORWARD_ENV <- c()          # e.g. c("API_BASE", "API_KEY")
# -----------------------------------------------------------------------


# 3. Register the server (once) and your API key
if (!(SERVER_NAME %in% rsconnect::servers()$name)) {
  rsconnect::addServer(url = paste0(SERVER_URL, "/__api__"), name = SERVER_NAME)
}

accts <- rsconnect::accounts()
registered <- nrow(accts) > 0 && any(accts$server == SERVER_NAME & accts$name == CONNECT_USER)

if (!registered) {
  key <- Sys.getenv("CONNECT_API_KEY")
  if (!nzchar(key)) {
    stop("CONNECT_API_KEY is not set.\n",
         "Add CONNECT_API_KEY=... to ~/.Renviron and restart R.")
  }
  rsconnect::connectApiUser(
    account = CONNECT_USER,
    server  = SERVER_NAME,
    apiKey  = key
  )
}

# 4. Warn if forwarded variables are missing locally
for (v in FORWARD_ENV) {
  if (!nzchar(Sys.getenv(v))) warning("Environment variable '", v, "' is empty locally.")
}

# 5. Deploy
rsconnect::deployApp(
  appDir      = APP_DIR,
  appName     = APP_NAME,
  appTitle    = APP_TITLE,
  server      = SERVER_NAME,
  account     = CONNECT_USER,
  envVars     = if (length(FORWARD_ENV) > 0) FORWARD_ENV else NULL,
  forceUpdate = TRUE,
  launch.browser = TRUE
)

message("\nDeployed. Next in Connect: set access to 'Only me' until tested,")
message("and set API_BASE / API_KEY under Vars if you did not forward them.")