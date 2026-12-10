# groups-api-v6 — Known risks and security exceptions

## Operational risk

A missing inherited membership can present as an authorization failure in another service. Compare direct and parent group edges before changing access.

## Exception status

Formal acceptance requires the restricted Security exception register. No approval identifier, expiry or residual-risk sign-off for this scenario was established by this source review.

## Accountability

The service owner tracks mitigation and closure evidence. Security maintains any formal acceptance, affected environment and artifact, compensating control, review date and expiry. Confirm current status in that register for the audit period.

## References and evidence

- [src/api/group-membership/groupMembership.service.ts](../src/api/group-membership/groupMembership.service.ts) · [src/api/subgroup/subGroup.service.ts](../src/api/subgroup/subGroup.service.ts)
- [README.md](../README.md)
- [Vulnerability and patch management](runbook-12-vulnerability-patch-management.md)
