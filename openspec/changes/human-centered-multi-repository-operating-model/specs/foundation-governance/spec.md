# Foundation Governance Delta Specification

## MODIFIED Requirements

### Requirement: Explicit repository governance
The architecture repository SHALL own cross-repository governance, ownership, review, security,
compatibility, publication, and coordinated release policy. Every required repository SHALL document
its responsibility, reviewer roles, local change thresholds, validation, and release implications as
an overlay that MUST NOT weaken canonical policy. Reviews MUST cover scope, security, compatibility,
operational impact, and publication readiness in proportion to change impact.

#### Scenario: Cross-repository governance review
- **WHEN** a proposed change affects repository ownership or a shared contract
- **THEN** its review record identifies affected repositories, required reviewer roles, compatibility, security, operational, and publication impact

#### Scenario: Repository overlay conflicts with canonical policy
- **WHEN** a local governance document permits behavior prohibited by canonical architecture policy
- **THEN** canonical policy prevails and the repository overlay MUST be corrected before release

## ADDED Requirements

### Requirement: Deterministic change routing
Every change SHALL have one primary repository owner selected by the canonical owner of its affected
artifact, with additional reviewers and processes selected from cross-repository impact.

#### Scenario: Reusable skill behavior changes
- **WHEN** a change modifies reusable capability behavior consumed by agents
- **THEN** skills is the primary owner and affected contract, agent, and infrastructure consumers are coordinated as required

#### Scenario: Repository boundary changes
- **WHEN** a change alters ownership or dependency boundaries
- **THEN** architecture owns an RFC before implementation repositories apply the change

### Requirement: Escalation before duplication
Ambiguous ownership or conflicting mandatory guidance SHALL be resolved through architecture
governance before contributors duplicate contracts, policy, or implementation across repositories.

#### Scenario: Two repositories appear to own one normative artifact
- **WHEN** a contributor cannot identify one canonical owner
- **THEN** implementation pauses and the ownership conflict is escalated for an architecture decision
