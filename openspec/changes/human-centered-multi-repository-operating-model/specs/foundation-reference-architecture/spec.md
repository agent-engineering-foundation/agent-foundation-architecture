# Foundation Reference Architecture Specification

## ADDED Requirements

### Requirement: Multiple coherent architecture views
The Foundation SHALL publish coherent system-context, repository, runtime, information-boundary, and
deployment views that use shared terminology and identify their intended questions.

#### Scenario: Contributor investigates a runtime dependency
- **WHEN** a contributor follows an agent-to-skill-to-contract relationship
- **THEN** the reference architecture distinguishes runtime, contract, and governance dependencies

### Requirement: Capability model grounded in evidence
The Foundation SHALL maintain a capability model covering governance, contracts, skills, agents,
runtime operations, quality, security, and documentation, and SHALL relate implemented capabilities
to public evidence.

#### Scenario: Capability is not implemented
- **WHEN** a capability is planned but lacks released implementation evidence
- **THEN** the capability model identifies it as planned and does not imply production readiness or a deployed service

### Requirement: Learning Capture reference slice
The reference architecture SHALL use the Learning Capture vertical slice as the current concrete
example without making that use case the definition of the operating model.

#### Scenario: Architecture concept is explained
- **WHEN** a repository boundary or runtime relationship needs an example
- **THEN** the documentation may trace it through Learning Capture while keeping the general rule use-case independent

### Requirement: No runtime dependency on architecture files
Implementation repositories SHALL NOT require architecture documentation at runtime.

#### Scenario: Local runtime starts
- **WHEN** the infrastructure composes compatible agent and skill artifacts
- **THEN** runtime behavior depends on declared contracts and configuration rather than reading architecture documents
