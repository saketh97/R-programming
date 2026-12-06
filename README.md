# R-programming

## for shiny app

### Request flow, step by step
![Request flow: Shiny on Posit Connect, Gravitee, Snowflake, MongoDB](Shinyapp/shiny_connect_gravitee_snowflake_mongodb_flow.png)


1. User opens the app. The browser hits the Connect URL over HTTPS. Connect authenticates the user (usually company SSO) and checks the app's access list. Connect then starts or reuses an R process for the Shiny session.
2. Shiny reacts to input. The user clicks a button, which triggers a reactive such as eventReactive. Your server code builds an httr request.
3. App calls Gravitee. The request goes to the gateway URL with the API key header, which comes from Connect's Vars panel (Sys.getenv). Gravitee validates the key and the subscription plan, applies rate limits and policies, and routes to the backend.
4. Backend reads from Snowflake. The backend service behind Gravitee runs the query and returns JSON to the gateway, which passes it back to the app. If the app instead connected to Snowflake directly (via ODBC or the odbc package), this hop would skip Gravitee.
5. Shiny processes and shows results. R transforms the data, renders tables or plots, and the browser updates over the Shiny websocket.
6. Results are saved to MongoDB. On save, the app sends a POST to Gravitee, which routes to a service that writes to MongoDB.
7. Team users read the results. They get them from MongoDB through their own route: another API on Gravitee, a BI tool, or another app, each with its own subscription and access control.

