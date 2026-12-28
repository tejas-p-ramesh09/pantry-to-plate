# 0007 — Cloud provider and processor for the first deployment

**Proposed · 28 December 2026 · [Issue #4](https://github.com/tejas-p-ramesh09/pantry-to-plate/issues/4)**

Tejas and Jagadesh will decide together. The provider, processor and USD 0–5 monthly budget remain open. This proposal assumes the single Docker Compose host described in [PR #10](https://github.com/tejas-p-ramesh09/pantry-to-plate/pull/10).

## Recommendation

Evaluate one Oracle Cloud Infrastructure (OCI) VM.Standard.A1.Flex with 2 Ampere OCPUs (Arm64), 12 GB RAM and a 50 GB boot volume in the tenancy's home region. Of the four offers below, only this one fits the estimated full stack within the proposed budget. Start with deterministic matching and run staging on demand. Defer the embedding worker until measured.

## Cost and capacity

Monthly USD for one Linux VM. Compare published allowances for an eligible account with no competing usage. These figures exclude taxes, domains and any extras outside the bundles. Regional inventory and account eligibility remain unverified.

| Candidate and official terms | Compute, storage and transfer | Budget implications |
| --- | --- | --- |
| [OCI Always Free](https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm) | A1 shares 1,500 OCPU-hours and 9,000 GB-hours per month across the tenancy. Boot and block volumes share 200 GB. | $0 for the proposed compute and disk within allowances. A 744-hour month uses 1,488 OCPU-hours and 8,928 GB-hours. Only six hours of equivalent replacement VM overlap fit. |
| [AWS Lightsail](https://aws.amazon.com/lightsail/pricing/) | Dual-stack Linux with 2 vCPUs, 0.5 GB RAM, 20 GB SSD and 1 TB transfer in US regions costs $5. [IPv6 only](https://docs.aws.amazon.com/lightsail/latest/userguide/amazon-lightsail-bundles.html) buys 1 GB and 40 GB for $5. | Neither fits. IPv6 alone excludes IPv4-only clients without a proxy. Even 4 GB dual-stack costs $24. |
| [Google Compute Engine](https://docs.cloud.google.com/free/docs/free-cloud-features) | One month of [e2-micro](https://docs.cloud.google.com/compute/docs/general-purpose-machines) time across us-west1, us-central1 and us-east1, 0.25 sustained vCPU, 1 GB RAM, 30 GB-month standard disk and 1 GB eligible outbound transfer. | $0 within compute and disk limits. One [in-use external IPv4](https://cloud.google.com/vpc/network-pricing) at $0.005/hour adds $3.72 for 744 hours before discounts. Too little RAM. |
| [Azure Linux VMs](https://azure.microsoft.com/en-us/pricing/details/virtual-machines/linux/) | Eligible new accounts get 750 hours/month of [B2ats v2](https://learn.microsoft.com/en-us/azure/virtual-machines/sizes/general-purpose/basv2-series) (AMD x86-64, 2 burstable vCPUs, 1 GiB) for 12 months. | $0 eligible compute during the offer. Check disk and IP charges separately. Too little RAM even before regional pay-as-you-go rates apply. |

## Memory estimate

Planning allowances for light traffic and small data sets, in MiB. No application measurements exist yet.

| Component | MiB | Assumptions |
| --- | ---: | --- |
| Host | 768 | Minimal Linux, Docker and Caddy |
| Production | 1,536 | 512 API, 768 PostgreSQL with bounded connections, 256 worker |
| Staging | 1,024 | 384 API, 512 separate PostgreSQL, 128 worker |
| Monitoring | 768 | 512 Prometheus with few time series, 256 Grafana |
| Optional embeddings | 2,048 | One CPU process, small batches. A hypothetical 25M FP32 model uses about 95 MiB for weights alone. Allow for runtime, tokenizer and temporary tensors. |

Production with monitoring totals 3,072 MiB. Concurrent staging brings that to 4,096 MiB. Adding one model gives 6,144 MiB. Reserving 25% of host memory for peaks implies 8 GiB minimum for that scenario (6 GiB / 0.75). Model duplication, image pulls, backups and database maintenance can change the peak.

## Consequences and checks before adoption

1. Confirm the home region has A1 capacity and check the cost estimate including public IP, outbound traffic, retained snapshots and encrypted off-site backups. Set billing alerts if using a paid account. Alerts cannot cap spend.
2. Check every image for linux/arm64 support and test the locked Python dependencies, PostgreSQL extensions and candidate inference runtime on native Arm. An amd64 host may simplify binary compatibility but needs a separate price check. Compare request latency and embedding throughput on the same workload.
3. Once a test deployment is authorized, record host MemAvailable, swap, CPU, container peaks and p95 latency during idle, representative traffic, staging deployment and a backup. Repeat with one model loaded. Record image digests, data volume and concurrency in #4. Proposed pass criteria include 25% available memory at peak, no OOM kills and no sustained swapping.
4. OCI can reclaim idle instances after a seven-day assessment. A single host outage affects both environments. Keep separate credentials and volumes, limit staging resources and test a restore from independent storage. Confirm recovery is practical even if replacement capacity is unavailable.
5. If capacity, compatibility or cost fails, keep development local, benchmark without staging and AI, then price a larger x86-64 alternative together. Record the agreed region, processor, measured results and monthly estimate before accepting this ADR.
