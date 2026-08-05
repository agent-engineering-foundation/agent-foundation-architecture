# ADR-0002: Keep canonical cross-repository contracts in `agent-foundation-specifications`

## Status
Proposed

## Context
Cross-repository contracts must be maintained in a single canonical location to avoid duplicate definitions and version drift.

## Decision
Use `agent-foundation-specifications` as the canonical owner for cross-repository contracts, schemas, and shared OpenSpec requirements.

## Consequences
- Implementation repositories can reference or consume canonical contracts without duplicating them.
- Contracts are easier to review and update consistently.
- Specification ownership is clear, reducing the risk of incompatible interpretations.
