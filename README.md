# Deep Citation RAG

Weeks 7–9 build and quantitatively evaluate grounded retrieval. The project is organized around evidence preservation and controlled ablations, not a framework demo.

## Problem

Naive RAG can discard document structure, retrieve plausible but irrelevant chunks, and generate unsupported answers. Without component-level metrics, there is no reliable way to locate or prevent regressions.

## Why it matters

Applied AI engineers must connect ingestion choices to retrieval quality, context quality to generated answers, and every claim to inspectable source evidence.

## Architecture

```text
documents → layout-aware ingestion → metadata-preserving chunks → embeddings/FTS
                                                              ↓
query → dense retrieval + sparse retrieval → fusion → reranking → cited context
                                                              ↓
                                                   grounded generation
```

PostgreSQL/pgvector provides dense storage and indexing. Sparse retrieval will use PostgreSQL full-text search or a deliberately selected BM25 implementation documented when Week 8 begins.

## Learning objectives

- Preserve layout, hierarchy, tables, page data, and chunk provenance.
- Implement dense, sparse, hybrid, and reranked retrieval paths.
- Enforce citations that resolve to exact document evidence.
- Build a reviewed golden dataset and run reproducible ablations.
- Diagnose quality, cost, and latency tradeoffs by component.

## Planned experiment

Compare:

1. Dense
2. Sparse
3. Hybrid
4. Hybrid + Cross-Encoder

Report Recall@5, Recall@10, MRR, faithfulness, answer relevancy, latency, and token usage where applicable. The minimum golden dataset is 30 verified questions, the target is 50, and 100 is stretch.

## Evaluation methodology

### Retrieval evaluation

Recall@5, Recall@10, and MRR use reviewed relevance judgments. Retrieval evaluation asks whether the correct evidence was found and ranked.

### Generation evaluation

Faithfulness and answer relevancy evaluate how the model uses supplied context. Generation evaluation does not substitute for retrieval labels. Latency and token use are reported alongside quality rather than folded into it.

## Engineering decisions

- Measure a simple retrieval baseline before adding fusion or reranking.
- Keep source metadata through every stage.
- Version and manually review golden questions and relevance labels.
- Add runtime dependencies only in the week they are used.

## Failure modes

Parsing loss, incorrect page attribution, table fragmentation, embedding drift, stale indexes, lexical misses, semantic false positives, fusion bias, reranker truncation, unsupported citations, and evaluator variance.

## Setup

```bash
cp .env.example .env
uv sync
docker compose up -d postgres
```

The Compose file declares only PostgreSQL/pgvector; the RAG application is not implemented yet.

## Tests

```bash
uv run pytest
uv run ruff check .
docker compose config --quiet
```

Tests will be added with behavior; no fake scaffold tests are included.

## Results

Not implemented yet — scheduled for Weeks 7–9. No metrics have been collected.

## Lessons learned

To be written from ingestion failures, ablations, and repository retrospectives.
