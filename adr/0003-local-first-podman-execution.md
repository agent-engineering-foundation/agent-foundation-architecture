# ADR-0003: Use local-first Podman execution for Phase 1

## Status
Proposed

## Context
Phase 1 should be runnable by a new contributor on a local workstation with a reproducible environment.

## Decision
Use Podman and Podman Compose as the default local runtime execution platform for Phase 1.

## Consequences
- The runtime is local and container-based, supporting reproducibility.
- External cloud or production orchestration is deferred.
- Local runtime profiles may include optional Ollama-compatible adapters, but deterministic tests must not depend on them.
