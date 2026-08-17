# Human-Centered Operating Model Specification

## ADDED Requirements

### Requirement: Contributor-oriented entry points
The Foundation SHALL provide a canonical operating-model entry point organized around contributor
questions and SHALL route each question to one authoritative process or repository owner.

#### Scenario: New contributor starts with a goal
- **WHEN** a contributor wants to change architecture, a shared contract, a skill, an agent, or runtime composition
- **THEN** the operating-model entry point identifies the primary owner and applicable process without requiring prior repository knowledge

### Requirement: Distinct connected processes
The operating model SHALL define requirements management, development lifecycle, change management,
change routing, release management, and documentation management as distinct processes with explicit
inputs, outputs, authorities, and links between them.

#### Scenario: Contributor distinguishes lifecycle from change control
- **WHEN** a contributor evaluates how to implement and govern a proposed change
- **THEN** development stages are described by the development lifecycle while impact, authority, risk, and approval are described by change management

#### Scenario: Contributor routes a task
- **WHEN** a contributor knows the affected artifact but not its repository
- **THEN** change routing identifies the owner before implementation begins

### Requirement: Requirements traceability
Every governed change SHALL trace its motivating need to acceptance criteria, owned implementation,
verification evidence, and release or closure outcome at a level proportionate to its impact.

#### Scenario: Cross-repository requirement is implemented
- **WHEN** an accepted requirement affects more than one repository
- **THEN** its RFC or OpenSpec record identifies affected owners, implementation order, acceptance evidence, and final disposition

### Requirement: Evidence-based release
A coordinated operating-model release SHALL require applicable repository quality gates,
cross-repository consistency checks, publication-boundary review, and stable release evidence.

#### Scenario: Documentation-only operating-model release
- **WHEN** no executable or contract compatibility behavior changes
- **THEN** the release uses a coordinated milestone tag without forcing unrelated component semantic versions to change
