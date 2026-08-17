# agent-foundation-architecture

This repository is the durable entry point for Agent Foundation. It defines the system architecture,
repository relationships, governance, and dependency rules for the Phase 1 initiative.

Maturity: experimental Phase 1 governance baseline; not production ready.

It is the canonical owner for:

- repository responsibilities and boundaries
- governance model and review policy
- ADR and RFC process
- dependency and runtime rules
- information-classification and publication boundaries

This repository does not implement agent or skill behavior. It documents the conditions under which implementation repositories operate.

## Start here

- [System overview](docs/system-overview.md) — project purpose, terminology, repositories, and relationships
- [Learning Capture](docs/learning-capture.md) — implemented use case, components, sequence, and deployment
- [Repository model](docs/repository-model.md) — repository ownership boundaries
- [Documentation validation](docs/documentation-validation.md) — repository-local validation policy
- [Architecture decisions](adr/README.md) — accepted architectural decisions

## Contents

- `docs/` — system context, principles, boundaries, lifecycle, and versioning
- `adr/` — accepted architecture decision records
- `rfc/` — cross-repository proposal process and template
- `governance/` — ownership, review, decision, and release processes
- `openspec/` — architecture-owned behavioral specifications

## Project status

Agent Foundation is experimental and evolves through small, independently reviewed changes.

- See [active OpenSpec changes](openspec/changes/README.md) for proposed and ongoing work.
- See the [changelog](CHANGELOG.md) for released changes.
- See [architecture decisions](adr/README.md) and [RFCs](rfc/README.md) for durable decisions and
  material proposals.

The [Phase 1 Milestone 1 summary](phase-1-milestone-1-summary.md) is retained as historical evidence
for the `0.1.0` baseline; it is not an active project plan.

## Versioning

This repository is independently versioned. See [Versioning and compatibility](docs/versioning.md)
for the cross-repository policy; coordinated Phase 1 version `0.1.0` does not establish lockstep
releases.

## Documentation validation

    ./scripts/validate-docs.sh
