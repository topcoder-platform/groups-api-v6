# groups-api-v6 — Data flow and classification

## Personally identifiable information (PII)

**Identity and membership.** For a membership whose subject is a person, `memberId` links that person to a group and its roles. The User table also stores a `universalUID`, and creator or updater fields can identify the person who changed the relationship. Subgroup membership uses a group as the subject. [schema.prisma](../prisma/schema.prisma) · [groupMembership.service.ts](../src/api/group-membership/groupMembership.service.ts)

**Handling.** Treat identifiable rosters, role assignments, membership changes and their exports as restricted PII. A group report can reveal a person’s affiliation even when it contains only platform IDs.

## Data in motion

Resolve a group or subgroup and apply the route's caller policy. Membership operations bind a user or subgroup to the identified group. Downstream consumers use group relationships to determine eligibility. After a change, verify the direct membership and the effective hierarchy independently.

| Boundary | Data or operation | Handling |
| --- | --- | --- |
| Business data | Group affiliations, role assignments, nested memberships and community metadata | Restricted membership and entitlement data. |
| Groups and membership tables | Group definitions, nested relationships, users and roles | Treat a roster or membership export as restricted entitlement evidence. |
| Group event consumers | Affected group or membership references | Check which consumers use the edge for eligibility before restoring or replaying a change. |
| Diagnostic record | Time, operation, status and redacted correlation reference | Internal operational data. Restrict access to any identifier that can be joined back to a person. |
| Authentication boundary | Credentials, tokens and signed capabilities used by this workload | Restricted. Keep values out of URLs shared for support, exports and scan evidence. |

## Persistence and disclosure

TokenRolesGuard interprets the route's role and scope metadata. Read, write and group-management methods declare different permissions, including machine scope restrictions.

Use the classifications above as engineering handling guidance. The data owner supplies the applicable retention period and deletion schedule for each production store and export.

## References and evidence

- [prisma/schema.prisma](../prisma/schema.prisma) · [src/api/group-membership/groupMembership.service.ts](../src/api/group-membership/groupMembership.service.ts) · [src/api/subgroup/subGroup.service.ts](../src/api/subgroup/subGroup.service.ts) · [src/shared/modules/global/eventBus.service.ts](../src/shared/modules/global/eventBus.service.ts)
- [Architecture diagram](runbook-02-architecture.md)
- [Backup, recovery and disaster recovery](runbook-11-backup-recovery-dr.md)
