# groups-api-v6 — Service overview

Maintains group hierarchy, group roles, membership and community metadata used by platform access decisions.

CircleCI promotes an image digest to ECS. The production manifest identifies the service, task family and container-to-image mapping.

Reviewed against [`develop@82414906`](https://github.com/topcoder-platform/groups-api-v6/tree/82414906e38607064a0c9d17682013947af8849c) and [`master@520b1878`](https://github.com/topcoder-platform/groups-api-v6/tree/520b1878a2efb07217dcc3bc9e61efaac96bc1ac) on 10 December 2026. The release job identifies the artifact deployed for a particular run.

## Runbook

- [Architecture diagram](runbook-02-architecture.md)
- [Service flow](runbook-03-service-flow.md)
- [Data flow and classification](runbook-04-data-classification.md)
- [API and Swagger reference](runbook-05-api-reference.md)
- [Authentication and authorization](runbook-06-authentication-authorization.md)
- [Secrets and certificate management](runbook-07-secrets-certificates.md)
- [Logging and monitoring](runbook-08-logging-monitoring.md)
- [L1 troubleshooting guide](runbook-09-l1-troubleshooting.md)
- [Deployment and rollback](runbook-10-deployment-rollback.md)
- [Backup, recovery and disaster recovery](runbook-11-backup-recovery-dr.md)
- [Vulnerability and patch management](runbook-12-vulnerability-patch-management.md)
- [Known risks and security exceptions](runbook-13-risks-exceptions.md)

## References and evidence

- [README.md](../README.md) · [.nvmrc](../.nvmrc)
- [Production workflow](https://github.com/topcoder-platform/groups-api-v6/blob/520b1878a2efb07217dcc3bc9e61efaac96bc1ac/.circleci/config.yml) · [Production target selection](https://github.com/topcoder-platform/groups-api-v6/blob/520b1878a2efb07217dcc3bc9e61efaac96bc1ac/deploy/prod.json) · [Production deployment job](https://app.circleci.com/workflow/6e1e3b87-8dbb-4696-8e09-ba68cccceb13/job/3e8a6004-ed09-46db-b93e-0fc6e18e413d) · [Merged production PR](https://github.com/topcoder-platform/groups-api-v6/pull/42)
