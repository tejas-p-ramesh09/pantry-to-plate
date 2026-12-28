# 0004: Rule-based matching before embeddings

**Status:** Proposed

## Context

Matching a pantry to recipes is the core of the product. Embeddings might improve it, but without a baseline we couldn't show that they do.

## Decision

Release 1 matches recipes with rules over canonical ingredients. We then build a golden evaluation set and add embeddings only if they measurably beat the baseline. The rule-based matcher stays as the fallback.

## Consequences

- The product works fully without AI.
- Canonical ingredients need careful modelling early on.
- Embeddings may turn out not to be worth shipping, and we accept that result.
- Neither matcher may claim that a recipe is safe for people with allergies.
