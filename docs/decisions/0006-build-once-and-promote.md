# 0006: Build each image once and promote it

**Status:** Proposed

## Context

If staging and production build their own images, production can run something that was never tested.

## Decision

GitHub Actions builds one container image per release and pushes it to GHCR. Staging runs that image, and production gets the same image by digest after staging checks pass. Rolling back means redeploying the previous digest.

## Consequences

- Production runs exactly what was tested.
- All configuration must come from the environment, not from the image.
- The image must be built for the VM's processor type, which depends on the provider.
- Rollback covers the application only. Database changes must stay backward compatible.
