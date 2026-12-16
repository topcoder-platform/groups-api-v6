# groups-api-v6 — Authentication and authorization

## Trust decision

TokenRolesGuard interprets the route's role and scope metadata. Read, write and group-management methods declare different permissions, including machine scope restrictions.

## Verification

For an authorized test identity, compare the requested operation, caller class and target resource with the policy in the linked implementation. Verify an allowed case and the corresponding denial in a controlled environment. Retain the policy revision and outcome. Omit credentials, raw claims and personal identifiers from audit evidence.

## References and evidence

- [src/shared/guards/tokenRoles.guard.ts](../src/shared/guards/tokenRoles.guard.ts) · [src/api/group/group.controller.ts](../src/api/group/group.controller.ts)
- [Data flow and classification](runbook-04-data-classification.md)
