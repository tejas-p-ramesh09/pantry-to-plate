# 0005: One VM running Docker Compose

**Status:** Proposed. The cloud provider is not chosen.

## Context

The proposed budget target is $0-5 a month, which is still open, and we expect tens of users at launch. Free tiers change, and some have limited capacity.

## Decision

Run Caddy, the application, the worker and PostgreSQL with Docker Compose on one low-cost VM, configured by Ansible. Staging and production have separate databases and credentials.

## Consequences

- The setup is cheap and close to local development.
- The VM is a single point of failure, so off-site backups and a tested restore are required.
- Staging, production, Prometheus, Grafana and an embedding model may not all fit in memory on one small VM. We need to measure this before choosing a provider.
- Ansible keeps the setup reproducible if we have to change providers.
