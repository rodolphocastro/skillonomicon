// Starter workspace: replace the example elements with your own.
// Every view uses autoLayout and the local UI is read-only: layout is never edited by hand.
workspace "Bookshop" "Architecture of the Bookshop system." {
    !identifiers hierarchical

    model {
        customer = person "Customer" "Buys books online."
        payments = softwareSystem "Payment Provider" "Processes card payments." "External"

        shop = softwareSystem "Bookshop" "Lets customers browse and order books." {
            web = container "Web App" "Serves the storefront." "TypeScript, React"
            api = container "API" "Handles the catalogue and orders." "C#, ASP.NET Core"
            database = container "Database" "Stores books and orders." "PostgreSQL" "Database"
        }

        customer -> shop.web "Browses and orders books using" "HTTPS"
        shop.web -> shop.api "Reads the catalogue from and places orders with" "JSON/HTTPS"
        shop.api -> shop.database "Reads from and writes to" "SQL/TCP"
        shop.api -> payments "Requests payments from" "JSON/HTTPS"
    }

    views {
        systemContext shop "SystemContext" "Who uses the Bookshop and what it depends on." {
            include *
            autoLayout lr
        }

        container shop "Containers" "The applications and datastores of the Bookshop." {
            include *
            autoLayout lr
        }

        styles {
            element "Element" {
                background #1168bd
                color #ffffff
            }
            element "Person" {
                shape person
                background #08427b
            }
            element "External" {
                background #6b6b6b
            }
            element "Database" {
                shape cylinder
            }
        }
    }

    configuration {
        scope softwaresystem
    }
}
