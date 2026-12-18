# Structurizr DSL

Full reference: <https://docs.structurizr.com/dsl/language>. Start from [../assets/workspace.dsl](../assets/workspace.dsl).

## Shape

```
workspace "Name" "Description" {
    !identifiers hierarchical

    model {
        // elements first, then relationships
    }

    views {
        // views, then styles
    }
}
```

## Rules that avoid rework

- **Give every view an explicit key**, so it stays addressable and its URL stable.
- **Give every view `autoLayout`** (`lr` suits wide systems, `tb` deep ones). Layout is never positioned by hand.
- **Use `!identifiers hierarchical`**, so two systems can both have an `api`. Refer to nested elements as `shop.api`.
- **Declare a relationship once**, at the most specific level that is true (`customer -> shop.web`). The wider relationships (`customer -> shop`) are implied.
- The opening `{` goes at the end of its line and the closing `}` on its own line.
- An element must be declared before it is referenced.
- Defining any view turns off the default ones, so list every view you want.
- Use tags (`"External"`, `"Database"`, `"Queue"`) and style by tag, not by element.

## Views

```
systemLandscape [key] [description]
systemContext <softwareSystem> [key] [description]
container <softwareSystem> [key] [description]
component <container> [key] [description]
dynamic <*|softwareSystem|container> [key] [description]
deployment <*|softwareSystem> <environment> [key] [description]
```

`include *` adds the default elements for the view's scope. `autoLayout lr` or `autoLayout tb` lays it out automatically.

## Dynamic view

Each step must correspond to a relationship already in the model; the description can be overridden.

```
dynamic shop "PlaceOrder" "A customer places an order." {
    customer -> shop.web "Submits the order"
    shop.web -> shop.api "Posts the order to"
    shop.api -> shop.database "Stores the order in"
    autoLayout lr
}
```

## Deployment

The environment goes inside `model`, the view inside `views`.

```
production = deploymentEnvironment "Production" {
    deploymentNode "AWS" "Production cloud account." "Amazon Web Services" {
        deploymentNode "ECS" "Runs the application containers." "AWS Fargate" {
            containerInstance shop.api
        }
        deploymentNode "RDS" "Managed database." "PostgreSQL" {
            containerInstance shop.database
        }
    }
}
```

```
deployment shop production "Production" {
    include *
    autoLayout lr
}
```

## Splitting and documentation

- `!include <file|directory|url>` inlines files, for when a workspace grows large.
- `!docs <directory>` attaches Markdown or AsciiDoc to the workspace, a system or a container.
- `!adrs <directory>` does the same for architecture decision records. If the project already has ADRs, link them.
