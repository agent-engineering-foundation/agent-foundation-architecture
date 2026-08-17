# ADR-0007: Require repository-local project context

## Status

Proposed

Decision owner: Responsible architecture and governance maintainer

Decision date: Pending

## Context

A contributor entering through an implementation repository needs local purpose, ownership, routing,
authority, canonical guidance, and validation information without relying on a previous conversation.

## Decision

Require `PROJECT_CONTEXT.md` in each owner repository. Each context file uses a consistent minimum
shape and links to canonical architecture and contracts. It remains concise and does not duplicate
complete cross-repository policy.

## Alternatives considered

- Rely only on repository READMEs. READMEs introduce projects to readers but do not consistently
  carry task routing, authority, validation, and escalation context.
- Use one central context document. A central document cannot provide a reliable local entry point
  or repository-specific ownership and validation guidance.
- Depend on provider-specific instruction files. This makes the operating model dependent on one AI
  tool and does not provide a shared human-readable contract.

## Affected repositories and ownership

- Architecture owns the minimum context contract and canonical cross-repository guidance.
- Architecture, specifications, skills, agents, and infrastructure each own and validate their
  repository-local `PROJECT_CONTEXT.md`.
- Template may adopt the proven context contract in a later change; it is not affected now.

## Consequences

- Humans and AI agent sessions receive a predictable repository entry point.
- Context changes require review because they can alter work routing and authority interpretation.
- Cross-repository rules remain canonical in architecture rather than drifting into local copies.
- Context files become part of documentation validation and release review.

## Revisit when

- A portable, provider-neutral context standard replaces the Markdown contract without weakening
  human readability or repository-local use.
- Validation shows that context files create recurring duplication or authority conflicts that
  canonical links cannot resolve.
- The repository ownership model changes materially.

## Related material

- [RFC-0001: Human-Centered Multi-Repository Operating Model](../../rfc/proposed/0001-human-centered-multi-repository-operating-model.md)
- [OpenSpec change](../../openspec/changes/human-centered-multi-repository-operating-model/README.md)
- [Repository context requirements](../../openspec/changes/human-centered-multi-repository-operating-model/specs/repository-context/spec.md)
