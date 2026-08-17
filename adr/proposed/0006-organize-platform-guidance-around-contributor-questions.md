# ADR-0006: Organize platform guidance around contributor questions

## Status

Proposed

Decision owner: Responsible architecture and governance maintainer

Decision date: Pending

## Context

The Phase 1 architecture is accurate but organized mainly by existing artifacts. New contributors
must assemble the complete operating model from several documentation and governance pages.

## Decision

Organize durable guidance around contributor questions and tasks. Provide separate entry points for
the operating model, reference architecture, governance, decisions, RFCs, diagrams, and implemented
evidence. Preserve stable public paths with compatibility pages when content moves.

## Alternatives considered

- Retain artifact-oriented navigation and improve only the root READMEs. This leaves contributors
  to reconstruct the operating model from separate sources.
- Require identical directory structures in every repository. This prioritizes visual symmetry over
  repository purpose and does not provide task-oriented routing.

## Affected repositories and ownership

- Architecture owns the cross-repository information model and canonical navigation rules.
- Specifications, skills, agents, and infrastructure own their task-oriented local navigation and
  links to canonical sources.
- Template remains unchanged until the five owner repositories prove the model.

## Consequences

- Readers can begin with their goal rather than prior knowledge of repository structure.
- Existing content must be inventoried and migrated deliberately.
- Some compatibility pages remain temporarily to protect public links.
- Directory symmetry is secondary to discoverability and canonical ownership.

## Revisit when

- Contributor walkthroughs show that task-oriented navigation is less effective than a credible
  alternative.
- The repository ownership model changes materially.
- Compatibility pages create sustained maintenance cost that justifies an approved retirement
  policy.

## Related material

- [RFC-0001: Human-Centered Multi-Repository Operating Model](../../rfc/proposed/0001-human-centered-multi-repository-operating-model.md)
- [OpenSpec change](../../openspec/changes/human-centered-multi-repository-operating-model/README.md)
- [Human-centered operating model requirements](../../openspec/changes/human-centered-multi-repository-operating-model/specs/human-centered-operating-model/spec.md)
