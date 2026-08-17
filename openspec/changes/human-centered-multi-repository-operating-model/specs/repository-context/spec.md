# Repository Context Specification

## ADDED Requirements

### Requirement: Context in every owner repository
Each architecture, specifications, skills, agents, and infrastructure repository SHALL contain a
root `PROJECT_CONTEXT.md` that is understandable independently of a prior chat or private context.

#### Scenario: Contributor enters through an implementation repository
- **WHEN** a contributor opens any owner repository directly
- **THEN** its context explains purpose, maturity, ownership, exclusions, canonical sources, routing, authority, validation, and escalation

### Requirement: Canonical links without policy duplication
Repository context SHALL summarize local implications and link to canonical cross-repository rules
instead of copying complete policy.

#### Scenario: Canonical governance changes
- **WHEN** architecture updates a cross-repository governance rule
- **THEN** repositories update only affected local implications or links and do not maintain divergent policy copies

### Requirement: Consistent task routing
Equivalent tasks SHALL route to the same canonical owner from every repository context.

#### Scenario: Shared schema change is considered from any repository
- **WHEN** a contributor identifies a change to a shared schema from architecture, skills, agents, or infrastructure
- **THEN** each context routes the normative contract change to specifications and identifies affected consumer coordination

### Requirement: Context validation
Repository documentation validation SHALL verify the presence and required structure of
`PROJECT_CONTEXT.md` and SHALL reject broken required local links.

#### Scenario: Required context section is removed
- **WHEN** a repository context no longer contains ownership or validation guidance
- **THEN** repository documentation validation fails
