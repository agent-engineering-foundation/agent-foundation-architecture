# ADR-0010: Manage documentation as a system capability

## Status

Proposed

Decision owner: Responsible architecture and governance maintainer

Decision date: Pending

## Context

Agent Foundation validates Markdown but does not yet define the complete ownership, compatibility,
review, release, and retirement lifecycle for public documentation and navigation.

## Decision

Treat documentation and navigation as a maintained system capability. Assign every durable document
a canonical owner, validate local links and structure, preserve public compatibility paths when
content moves, separate historical evidence from current guidance, and include documentation and
publication readiness in release acceptance.

## Alternatives considered

- Treat documentation as incidental output of implementation changes. This leaves ownership,
  compatibility, review, release, and retirement implicit.
- Improve only repository READMEs. READMEs cannot govern the complete lifecycle of canonical pages,
  decisions, specifications, navigation, and historical evidence.
- Centralize all documentation in architecture. This separates implementation and operational
  guidance from the repositories that own and validate it.

## Affected repositories and ownership

- Architecture owns the canonical documentation-management process, cross-repository navigation,
  and publication rules.
- Specifications, skills, agents, and infrastructure own and validate their local documentation.
- Each repository owner supplies release evidence for changed public guidance and compatibility
  paths.

## Consequences

- Documentation changes receive explicit ownership and evidence.
- Public paths are treated as interfaces rather than disposable file locations.
- Historical records remain available without dominating current navigation.
- Repository validation remains local while cross-repository consistency is checked at acceptance.

## Revisit when

- The Foundation publication model or supported documentation tooling changes materially.
- Evidence shows that compatibility pages or cross-repository checks impose disproportionate cost.
- A governed documentation system can preserve ownership, public paths, human readability, and
  repository-local validation more effectively.

## Related material

- [RFC-0001: Human-Centered Multi-Repository Operating Model](../../rfc/proposed/0001-human-centered-multi-repository-operating-model.md)
- [OpenSpec change](../../openspec/changes/human-centered-multi-repository-operating-model/README.md)
- [Documentation management requirements](../../openspec/changes/human-centered-multi-repository-operating-model/specs/documentation-management/spec.md)
