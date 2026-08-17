# ADR-0005: Use Markdown as required Phase 1 persistence

## Status
Accepted

## Context
Persistence must be simple, auditable, and easy to review for a first vertical slice.

## Decision
Use Markdown persistence as the required Phase 1 storage mechanism for learning records.

## Consequences
- Learning records are human-readable and easy to inspect.
- The storage model remains lightweight and local.
- Database-backed persistence may be added later as an optional profile, but Markdown is required for Phase 1.
