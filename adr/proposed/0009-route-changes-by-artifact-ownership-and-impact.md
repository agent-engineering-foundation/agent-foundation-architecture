# ADR-0009: Route changes by artifact ownership and impact

## Status

Proposed

Decision owner: Responsible architecture and governance maintainer

Decision date: Pending

## Context

The five-repository model defines boundaries, but it does not yet give contributors a deterministic
procedure for routing a concrete task or a change that crosses boundaries.

## Decision

Route a change first to the canonical owner of the affected artifact, then determine additional
process and reviewers from its cross-repository, compatibility, security, operational, and
publication impact. Boundary or governance changes require an architecture RFC. Normative behavior
changes use OpenSpec in the owning repository.

## Alternatives considered

- Route work to the repository where a request originates. Entry location does not reliably identify
  the canonical owner and can cause duplicated or misplaced changes.
- Coordinate every change centrally in architecture. This creates a bottleneck and separates local
  implementation decisions from their owners.
- Route only by artifact type without impact analysis. This misses compatibility, security,
  operational, publication, and cross-repository review obligations.

## Affected repositories and ownership

- Architecture owns the canonical ownership map, impact criteria, and routing process.
- Specifications, skills, agents, and infrastructure own changes to their artifacts and identify
  affected consumers and required reviewers.
- The primary owner coordinates cross-repository effects without taking ownership away from
  affected repositories.

## Consequences

- Task routing becomes consistent across repository entry points.
- Cross-repository changes retain one primary owner while coordinating affected consumers.
- Change routing remains distinct from the development lifecycle and change-control decisions.
- Ambiguous ownership must be resolved before implementation is duplicated.

## Revisit when

- Repository or artifact ownership boundaries change materially.
- Routing evidence shows repeated ambiguity, misrouting, or unnecessary coordination cost.
- A new change mechanism alters the relationship between RFCs, ADRs, OpenSpec changes, and direct
  repository changes.

## Related material

- [RFC-0001: Human-Centered Multi-Repository Operating Model](../../rfc/proposed/0001-human-centered-multi-repository-operating-model.md)
- [OpenSpec change](../../openspec/changes/human-centered-multi-repository-operating-model/README.md)
- [Human-centered operating model requirements](../../openspec/changes/human-centered-multi-repository-operating-model/specs/human-centered-operating-model/spec.md)
- [Foundation governance requirements](../../openspec/changes/human-centered-multi-repository-operating-model/specs/foundation-governance/spec.md)
