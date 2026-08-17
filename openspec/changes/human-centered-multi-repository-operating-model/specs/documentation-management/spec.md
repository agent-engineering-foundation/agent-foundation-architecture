# Documentation Management Specification

## ADDED Requirements

### Requirement: Canonical documentation ownership
Every durable document SHALL have one canonical repository owner determined by the concern it
describes.

#### Scenario: Cross-repository rule is documented
- **WHEN** guidance defines platform-wide ownership, lifecycle, routing, or release policy
- **THEN** architecture owns the canonical document and implementation repositories link to it

### Requirement: Public path compatibility
Moved public guidance SHALL retain a compatibility page at its previous path until a later reviewed
release explicitly removes it.

#### Scenario: System overview content moves
- **WHEN** canonical system-overview content is reorganized under reference architecture
- **THEN** the former path remains valid and points readers to the canonical replacement

### Requirement: Historical evidence separation
Accepted decisions, OpenSpec archives, schemas, and released milestone evidence SHALL remain
immutable and SHALL be separated from current task navigation.

#### Scenario: README current-state navigation changes
- **WHEN** a new operating-model release supersedes Phase 1 navigation
- **THEN** milestone summaries remain available as evidence but are not presented as the current operating model

### Requirement: Documentation release evidence
Every repository release SHALL include passing documentation validation, reviewed navigation, and
publication-readiness evidence appropriate to its public surface.

#### Scenario: Private reference is found before release
- **WHEN** publication-boundary validation detects a private identifier or path
- **THEN** release is blocked until the content is removed and validation passes
