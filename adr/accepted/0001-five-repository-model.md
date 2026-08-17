# ADR-0001: Use five repositories with explicit ownership boundaries

## Status
Accepted

## Context
Phase 1 requires a lightweight but modular structure that separates governance, contracts, agents, skills, and runtime infrastructure.

## Decision
Use the following required repositories:

- `agent-foundation-architecture`
- `agent-foundation-specifications`
- `agent-foundation-agents`
- `agent-foundation-skills`
- `agent-foundation-infrastructure`

And one optional repository:

- `agent-foundation-template`

## Consequences
- Ownership and responsibility boundaries are explicit.
- Cross-repository contracts can be centralized in `specifications`.
- The optional template can be stabilized later without blocking Phase 1.
