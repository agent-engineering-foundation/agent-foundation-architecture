# ADR-0004: Require deterministic conformance tests independent of a real model

## Status
Proposed

## Context
Agent and skill behavior must be verified by deterministic tests even when a real model endpoint is not available.

## Decision
Require deterministic conformance tests that do not depend on an external or hosted model for Phase 1 acceptance.

## Consequences
- The project can be validated from a clean checkout without external network dependencies.
- Optional runtime profiles may add real model adapters for demonstration, but they are not sufficient for Phase 1 completion.
- Test authors must provide synthetic fixtures and fake adapters as part of the acceptance strategy.
