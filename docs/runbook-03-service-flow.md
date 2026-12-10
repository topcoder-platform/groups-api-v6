# groups-api-v6 — Service flow

## Processing sequence

1. Resolve a group or subgroup and apply the route's caller policy. Membership operations bind a user or subgroup to the identified group.
2. Downstream consumers use group relationships to determine eligibility. After a change, verify the direct membership and the effective hierarchy independently.

## Failure at the boundary

A missing inherited membership can present as an authorization failure in another service. Compare direct and parent group edges before changing access.

Use group and parent group references to trace membership changes. Correlate changes with authorization incidents in consuming services without exporting member rosters.

## References and evidence

- [src/api/group-membership/groupMembership.service.ts](../src/api/group-membership/groupMembership.service.ts) · [src/api/subgroup/subGroup.service.ts](../src/api/subgroup/subGroup.service.ts) · [src/shared/modules/global/eventBus.service.ts](../src/shared/modules/global/eventBus.service.ts)
- [L1 troubleshooting guide](runbook-09-l1-troubleshooting.md)
