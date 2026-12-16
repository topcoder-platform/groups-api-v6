# groups-api-v6 — Architecture diagram

Maintains group hierarchy, group roles, membership and community metadata used by platform access decisions.

```mermaid
flowchart LR
    inputNode["Community and group clients"] -->|"HTTPS"| serviceNode["groups-api-v6 on ECS"]
    serviceNode -->|"store groups and memberships"| dep0["PostgreSQL"]
    serviceNode -.->|"publish group notifications"| dep1["Bus API"]
```

CircleCI promotes an image digest to ECS. The production manifest identifies the service, task family and container-to-image mapping.

## References and evidence

- [src/api/group-membership/groupMembership.service.ts](../src/api/group-membership/groupMembership.service.ts) · [src/api/subgroup/subGroup.service.ts](../src/api/subgroup/subGroup.service.ts) · [src/shared/modules/global/eventBus.service.ts](../src/shared/modules/global/eventBus.service.ts)
- [Production target selection](https://github.com/topcoder-platform/groups-api-v6/blob/520b1878a2efb07217dcc3bc9e61efaac96bc1ac/deploy/prod.json)
- [Restricted infrastructure evidence](https://github.com/topcoder-platform/v6-services-iac/blob/dee28e8a34b08f5c049c863f49560f96f01b7ae7/services/groups-api-v6/deploy/prod-baseline.json)
