# Foundation Governance Specification

## Purpose

Define the governance and ownership model for Agent Foundation Phase 1.

## Requirements

### Requirement: Explicit repository governance
The architecture repository SHALL own governance and review policy. Every required repository
SHALL document its responsibility, reviewers, and change thresholds without inventing personal
identities. Reviews MUST cover scope, security, compatibility, and publication readiness.

#### Scenario: Cross-repository governance review
- **WHEN** a proposed change affects repository ownership or a shared contract
- **THEN** its review record identifies affected repositories, required reviewers, compatibility,
  security, and publication impact
