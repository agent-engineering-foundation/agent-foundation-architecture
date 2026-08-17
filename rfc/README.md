# Requests for Comments

RFCs are review documents for material architecture changes, including changes to ownership, trust
boundaries, Foundation capabilities, dependency direction, or several repositories.

## Lifecycle

| Directory | Authority | Purpose |
| --- | --- | --- |
| [`draft/`](draft/README.md) | Non-authoritative | Proposal being developed |
| [`proposed/`](proposed/README.md) | Non-authoritative | Proposal ready for review |
| [`accepted/`](accepted/README.md) | Approved proposal scope | Human-approved outcome that leads to canonical updates and ADRs |
| [`rejected/`](rejected/README.md) | Historical only | Proposal not approved |
| [`superseded/`](superseded/README.md) | Historical only | Proposal replaced by a newer source |
| [`templates/`](templates/rfc.md) | Template | Required structure for a new RFC |

## Process

1. Confirm requirements management routes the change to an RFC.
2. Copy the [RFC template](templates/rfc.md) into `draft/` and assign the next stable number.
3. Develop the problem, evidence, requirements, alternatives, risks, ownership, compatibility,
   migration, recovery, and validation.
4. Move a review-ready proposal to `proposed/` and identify the human decision owner.
5. Record the human outcome and move the RFC to `accepted/` or `rejected/`.
6. For an accepted RFC, create durable ADRs and link repository OpenSpec implementation changes.
7. Update canonical architecture sources instead of treating the RFC as their permanent substitute.

AI agents may draft and analyze RFCs but cannot accept or reject them.
