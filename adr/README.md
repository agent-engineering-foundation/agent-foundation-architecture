# Architecture Decision Records

Architecture Decision Records capture durable decisions affecting Foundation boundaries,
dependencies, security, governance, capabilities, or several repositories.

## Lifecycle

| Directory | Authority | Purpose |
| --- | --- | --- |
| [`proposed/`](proposed/README.md) | Non-authoritative | Decision draft under review |
| [`accepted/`](accepted/README.md) | Authoritative | Approved and currently applicable decision |
| [`rejected/`](rejected/README.md) | Historical only | Considered but not approved decision |
| [`superseded/`](superseded/README.md) | Historical only | Decision replaced by a newer accepted ADR |
| [`templates/`](templates/adr.md) | Template | Required structure for a new ADR |

## Naming

Use sequential names such as `0011-short-decision-name.md`. Never reuse or renumber an assigned ADR
identifier.

## Process

1. Confirm the decision is material and has a responsible human decision owner.
2. Use the [ADR template](templates/adr.md) in `proposed/`.
3. Link the accepted RFC or other sourced requirement when one exists.
4. Describe context, decision, credible alternatives, consequences, affected repositories, and
   revisit conditions.
5. Obtain required review.
6. Only the responsible human decision owner may accept or reject the ADR.
7. Move the file to the matching lifecycle directory and update indexes and links.
8. Supersede an accepted ADR with a new ADR rather than rewriting its decision history.

AI agents may draft and analyze ADRs but cannot approve them or change their authoritative status.
