# Human-Centered Multi-Repository Operating Model Proposal

## Why

Agent Foundation proves a working multi-repository vertical slice, but contributors must reconstruct
its complete operating model from separate artifact-oriented pages. A consistent task-oriented entry
point, deterministic routing, and repository context are needed so humans and AI agent sessions can
work safely from any repository without private background knowledge.

## What Changes

- Add a canonical operating model covering requirements, development, change, routing, release, and
  documentation management.
- Add a public reference architecture and capability model grounded in the Learning Capture slice.
- Require a concise `PROJECT_CONTEXT.md` in each of the five owner repositories.
- Extend governance with canonical policy and repository overlays.
- Preserve public documentation paths and treat navigation as release evidence.
- Reorganize documentation without changing existing runtime, contract, skill, agent, or
  infrastructure behavior.

## Capabilities

### New Capabilities

- `human-centered-operating-model`: Defines the connected work processes and their distinct purposes.
- `repository-context`: Defines minimum local context, routing, authority, and validation guidance.
- `documentation-management`: Defines ownership, compatibility, validation, and retirement of public guidance.
- `foundation-reference-architecture`: Defines system views and capability mapping grounded in implemented evidence.

### Modified Capabilities

- `foundation-governance`: Extends governance with deterministic change routing and canonical policy plus repository overlays.

## Impact

- Changes public documentation and governance across architecture, specifications, skills, agents,
  and infrastructure.
- Adds five proposed ADRs and implements RFC-0001 after acceptance.
- Preserves the Phase 1 executable vertical slice and independent component versions.
- Defers template implementation and any declarative-agent runtime behavior.
