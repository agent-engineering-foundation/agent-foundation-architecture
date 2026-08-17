# ADR-0008: Use canonical governance with repository overlays

## Status

Proposed

Decision owner: Responsible architecture and governance maintainer

Decision date: Pending

## Context

Every repository needs actionable governance, but copying complete policy into five repositories
would create drift and conflicting authority.

## Decision

Keep cross-repository ownership, review, security, compatibility, publication, and release policy
canonical in architecture. Each implementation repository maintains only an overlay for local
ownership, reviewer roles, change thresholds, validation, and release implications. An overlay
cannot weaken canonical policy.

## Alternatives considered

- Copy the complete governance policy into every repository. Copies would drift and could create
  conflicting authority.
- Keep all governance only in architecture. This preserves one source but leaves repository-local
  ownership, review thresholds, validation, and release implications difficult to apply.
- Allow each repository to define independent governance. This weakens cross-repository security,
  compatibility, and publication controls.

## Affected repositories and ownership

- Architecture owns canonical cross-repository governance and the rules overlays must satisfy.
- Specifications, skills, agents, and infrastructure own their local governance overlays.
- Each repository owner must update its overlay when an accepted canonical policy change affects
  local work.

## Consequences

- Governance has one durable source of truth.
- Contributors still receive repository-specific instructions close to implementation.
- Cross-repository links become required dependencies for documentation navigation, not runtime code.
- Policy changes begin in architecture and identify affected overlays.

## Revisit when

- The repository ownership or governance authority model changes materially.
- Tooling provides a governed inheritance mechanism that remains readable without specialized
  runtime support.
- Review evidence shows repeated conflicts between canonical policy and local overlays.

## Related material

- [RFC-0001: Human-Centered Multi-Repository Operating Model](../../rfc/proposed/0001-human-centered-multi-repository-operating-model.md)
- [OpenSpec change](../../openspec/changes/human-centered-multi-repository-operating-model/README.md)
- [Foundation governance requirements](../../openspec/changes/human-centered-multi-repository-operating-model/specs/foundation-governance/spec.md)
