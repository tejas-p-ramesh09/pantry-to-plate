# DevOps strategy

**Status:** Proposed, pending team approval

This is part of the [project plan](PROJECT_PLAN.md). The cloud provider and budget are still open. Both developers own the CI pipeline. Availability and recovery figures are targets, not results. See the [open decisions](decisions/README.md#still-open).

We will establish the delivery pipeline before implementing substantial application features.

The pipeline will include:

- Issue-driven development and short-lived feature branches.
- Mandatory peer reviews and automated quality gates.
- Automated testing and security scanning.
- Immutable container images.
- Staging validation and production promotion.
- Automated application rollback.
- Backward-compatible database migrations.
- Infrastructure configuration through Ansible.
- Monitoring, alerting and structured logging.
- Automated off-site backups and verified restoration.
- Feature flags and controlled releases.
- Software supply chain security.

We will build each release artifact once and promote the same verified image to production.
