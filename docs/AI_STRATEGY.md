# AI engineering strategy

**Status:** Proposed, pending team approval

This is part of the [project plan](PROJECT_PLAN.md). The AI model, its hardware needs and the quality targets are still open. See the [open decisions](decisions/README.md#still-open).

The application will remain functional without AI.

We will first implement a deterministic recipe matching baseline and then evaluate whether semantic embeddings improve recommendation quality.

AI development will include local embedding inference, model benchmarking, hybrid ranking, versioned embeddings, golden evaluation datasets, regression testing and deterministic fallback.

Evaluation metrics will include Precision@5, Recall@5, NDCG@5, ingredient normalization accuracy, false-match rate, inference latency and memory consumption.

Optional LLM-based recipe import will be restricted, usage-capped and subject to human review.
