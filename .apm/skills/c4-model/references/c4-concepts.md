# C4 concepts

## The abstractions

- **Person**: a human user, as a role (`Customer`, `Support Agent`), not a named individual.
- **Software system**: something that delivers value to its users, usually owned by one team.
- **Container**: something that must be running for the system to work, an application or a datastore: web app, SPA, mobile app, API, worker, function, database schema, bucket, topic. It is **not** specifically a Docker container.
- **Component**: a grouping of related code behind an interface, inside one container. Not separately deployable.
- **Code**: classes, functions, tables.

## Common mistakes

| Mistake | Instead |
| --- | --- |
| A shared library modelled as a container | It runs inside a container: leave it out, or model it as a component |
| A message broker as one box everything connects to | Model each queue or topic as a container, so producers and consumers are visible |
| A third-party SaaS modelled as your container | It is an external software system |
| Each microservice as a software system | Containers of one system, unless a separate team owns it |
| Load balancers and replicas in the container view | They belong in a deployment view |
| Arrows labelled "uses" | Say what and why: "Reads order history from" |
| Two-headed or unlabelled arrows | One direction per relationship, following the initiator or the data, consistently |

## Review checklist

- Every view has a title that states its type and scope.
- Every element has a name and a one-sentence description.
- Every container and component states its technology.
- Every relationship is labelled; those between containers state the protocol.
- External systems are visually distinct, and the key explains the notation.
- A view with more than about 20 elements is split by scenario or bounded context.
- The model matches the code. A wrong diagram is worse than a missing one.
