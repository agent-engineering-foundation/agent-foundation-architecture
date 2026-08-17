# RFC-0001: Human-Centered Multi-Repository Operating Model

## Status

Proposed

## Summary

Establish a durable operating model that lets a new human contributor or AI agent session enter
Agent Foundation through any owner repository and reliably determine system purpose, repository
ownership, applicable process, required authority, canonical guidance, quality gates, and release
evidence.

The change reorganizes public guidance around contributor questions while preserving the existing
Phase 1 Learning Capture implementation, contracts, skills, agents, infrastructure behavior, and
independent repository versioning.

## Motivation

Agent Foundation already proves a working five-repository vertical slice, but its documentation is
primarily organized around existing artifacts. A contributor can understand the implementation yet
must assemble the complete work process from separate lifecycle, governance, versioning, README,
RFC, ADR, and OpenSpec pages.

The Phase 0 inventory found five structural gaps:

1. no repository-local context document that explains ownership and change routing;
2. no single operating-model entry point covering requirements through release;
3. lifecycle, change control, routing, and release concepts overlap;
4. documentation is validated but lacks one explicit lifecycle and ownership model; and
5. reference architecture has no contributor-oriented capability view.

This matters for both people and AI-assisted engineering. A new participant should not need private
organizational knowledge or one particular chat history to work safely and consistently.

## Goals

- Organize guidance around questions and tasks rather than repository internals.
- Define requirements management, development lifecycle, change management, change routing,
  release management, and documentation management as related but distinct processes.
- Make architecture the canonical owner of cross-repository operating and governance rules.
- Give each repository a concise `PROJECT_CONTEXT.md` and repository-specific governance overlay.
- Publish a reference architecture and capability model grounded in the Learning Capture slice.
- Preserve existing runtime and contract behavior unless a separate requirement changes it.
- Make the complete public release suitable as evidence for an external engineering article or post.

## Non-Goals

- Change the Learning Capture workflow, schemas, skill, agent, or local runtime behavior.
- Introduce a service, database, provider, deployment target, or autonomous runtime capability.
- Implement declarative agent profiles or standardize instruction-package delivery.
- Implement the deferred repository template.
- Copy or publish private platform content, identifiers, paths, prompts, or use cases.
- Replace independent component versioning with lockstep semantic releases.

## Requirements and constraints

- Preserve the five required owner repositories and their explicit responsibility boundaries.
- Keep cross-repository operating, architecture, and governance rules canonical in architecture;
  repository-local guidance may narrow those rules but cannot redefine or weaken them.
- Preserve existing runtime, contract, skill, agent, infrastructure, and persisted-data behavior.
- Keep repository versions independent while allowing a coordinated milestone tag for this release.
- Preserve accepted decisions, archived OpenSpec changes, schemas, historical evidence, and other
  published paths or provide compatibility pages when guidance moves.
- Keep all released guidance suitable for the public Foundation repositories and exclude private
  source material, identifiers, prompts, paths, and use cases.
- Require a responsible human decision owner to accept or reject this RFC and its resulting ADRs.
- Retain repository-local quality gates and add cross-repository validation only where this change
  introduces shared navigation, terminology, routing, or release evidence.

### Selective alignment

Agent Foundation is an independent implementation, not a synchronized copy of another repository
set. It adopts reusable operating conventions and architecture principles through its own review
and decision process.

Projects that serve the same purpose should use compatible terminology, ownership boundaries,
artifact lifecycles, and validation expectations. Feature sets, implementations, versions,
repository structures, and release schedules may evolve independently.

## Terminology

- **Operating model**: the connected processes, responsibilities, authorities, and evidence used to
  move work from a need to an accepted release.
- **Development lifecycle**: the normal sequence used to understand, design, implement, verify, and
  deliver a change.
- **Change management**: the control applied to scope, impact, authority, compatibility, risk, and
  approval during a change.
- **Change routing**: the deterministic selection of the owning repository and required process from
  the affected artifact and impact.
- **Repository context**: a concise local entry point describing purpose, ownership, canonical
  guidance, routing, authority, and validation.
- **Governance overlay**: repository-specific application of canonical cross-repository policy.
- **Runtime agent**: executable software that coordinates work at runtime.
- **Agent profile**: governed provider-neutral role and behavioral guidance for a runtime session;
  implementation remains future work in this initiative.
- **Runtime session**: one instantiated interaction using a runtime agent or profile and its resolved
  context and capabilities.

## Proposal

### Canonical operating model

The architecture repository owns the public operating model. It defines:

- requirements intake, classification, traceability, acceptance, and closure;
- development lifecycle stages and evidence;
- change classes, impact review, approval, and escalation;
- routing by artifact ownership and cross-repository impact;
- coordinated and repository-specific release responsibilities; and
- documentation ownership, navigation, validation, compatibility, and retirement.

These processes link to one another but do not duplicate one another.

### Human-centered information architecture

Architecture guidance is organized into operating model, reference architecture, governance,
decisions, RFCs, diagrams, and implementation evidence. Repository READMEs begin with contributor
questions and route readers to canonical owners.

Existing public paths remain as compatibility pages when content moves. Accepted decisions,
OpenSpec archives, schema paths, and Phase 1 evidence remain stable.

### Repository context

Each of the five owner repositories contains `PROJECT_CONTEXT.md` with a consistent minimum shape:

- purpose and current maturity;
- owned and excluded concerns;
- canonical architecture and contracts;
- task-to-repository routing;
- applicable change processes and authority;
- local quality gates; and
- escalation for ambiguity or cross-repository impact.

Context files summarize and link. They do not duplicate complete cross-repository policy.

### Canonical governance and overlays

Architecture remains the canonical governance owner. Implementation repositories document only
local ownership, reviewers by role, change thresholds, validation, and release implications. A local
overlay cannot weaken cross-repository security, compatibility, review, or publication rules.

### Change routing

Routing follows the canonical owner of the changed artifact:

- architecture, boundaries, operating rules, and cross-project decisions → architecture;
- shared schemas and compatibility → specifications;
- reusable capability behavior → skills;
- end-to-end agent/application behavior → agents;
- deployment composition and operations → infrastructure.

Cross-repository impact begins in the primary owner and uses an architecture RFC when boundaries,
governance, or compatibility policy changes. Normative repository behavior uses OpenSpec in its owner.

### Documentation as a managed capability

Documentation changes follow ownership, review, validation, release, compatibility-link, and
retirement rules. Public paths are treated as interfaces. Historical evidence remains immutable and
is separated from current task navigation.

### Reference architecture and capability model

The public reference architecture describes actors, five repository roles, runtime relationships,
contract dependencies, information boundaries, and the Learning Capture deployment. The capability
model distinguishes governance, contract, skill, agent, runtime, quality, and documentation
capabilities without implying that every capability is a service.

## Alternatives

### Alternative A: Keep the current structure and improve only READMEs

This is low effort but leaves overlapping processes, missing repository context, and implicit
change routing unresolved. Readers still need to reconstruct the operating model.

### Alternative B: Copy the reference private structure exactly

This is fast but inappropriate. The public Foundation already has executable Phase 1 content,
different terminology, public links, and an independent publication boundary. Blind copying risks
regression and disclosure and would make the public project less coherent.

### Alternative C: Centralize all documentation in architecture

This creates one entry point but separates implementation guidance from its owner and encourages
drift. Canonical cross-repository rules belong in architecture; local engineering and operational
guidance stays with the implementing repository.

### Alternative D: Implement the template first and regenerate repositories

This prematurely freezes unproven conventions and conflicts with the template repository's stated
purpose. The five owner repositories must prove the model before template work begins.

## Impact and ownership

The architecture repository owns this RFC and the resulting cross-repository operating model. Each
affected implementation repository owns its local guidance, validation, and compatibility work.

### Architecture

Adds the operating model, repository context, reference architecture, capability model, diagrams,
governance index, compatibility navigation, and five ADRs. Existing Phase 1 evidence remains.

### Specifications

Adds context and human-oriented contract lifecycle navigation. Schemas, fixtures, versions, and
conformance behavior remain unchanged.

### Skills

Adds context and engineering/governance navigation around the existing skill. Runtime behavior and
provider adapters remain unchanged.

### Agents

Adds context, application-model navigation, and precise agent terminology. Learning Capture behavior
and persistence remain unchanged; agent profiles remain unimplemented.

### Infrastructure

Adds context and operational lifecycle navigation. Compose services, scripts, and data behavior
remain unchanged.

### Template

No change. A later initiative may incorporate only conventions proven by this release.

## Compatibility, migration, and rollback

- Preserve stable repository, ADR, RFC, OpenSpec archive, schema, and Phase 1 evidence paths.
- Retain compatibility pages at moved documentation paths with a link to the canonical replacement.
- Do not alter executable APIs, schemas, persisted data, containers, or runtime configuration.
- Keep component semantic versions independent; use a coordinated milestone tag for the operating
  model release.
- Delete temporary planning material before public publication.
- Before merge, roll back repository-locally by reverting the affected documentation changes. After
  release, use a reviewed revert or follow-up change while retaining published decisions, OpenSpec
  archives, compatibility pages, and release evidence; do not rewrite published history.

## Security and publication

Every repository diff receives a publication-boundary review. The release must contain no private
repository identifiers, private paths, employer/customer information, credentials, private prompts,
or private use cases. Security, approval, and information-boundary rules cannot be weakened through
a repository overlay.

## Risks and open questions

### Risks and mitigations

- Documentation moves could break public links. Inventory affected paths, retain compatibility
  pages, and validate links before release.
- Repository context files could duplicate or drift from canonical policy. Keep them concise, link
  to canonical sources, and include them in cross-repository consistency checks.
- The operating model could become abstract or burdensome. Ground examples in the implemented
  Learning Capture slice and scale process requirements by impact.
- Public changes could disclose private reference material. Run publication-boundary checks in each
  repository and across the complete release diff.
- Historical Phase 1 evidence could be mistaken for current guidance. Preserve it as historical
  evidence while removing it from primary task navigation.

### Open questions

- Whether `agent profile` replaces `declarative chat agent` as the canonical public term requires
  explicit reviewer acceptance.
- The coordinated milestone tag and date remain undecided until implementation and acceptance
  evidence are complete.

## Validation and acceptance evidence

- Strict OpenSpec and documentation validation in every repository.
- Existing schema, fixture, unit, contract, typing, linting, and Compose gates remain green.
- Full deterministic infrastructure end-to-end validation during cross-repository acceptance.
- Cross-repository link and terminology review.
- Fresh-contributor walkthrough from each repository README and `PROJECT_CONTEXT.md`.
- Final publication-boundary scan.

## Reviewers and decision owner

- Architecture and governance maintainers
- Specifications maintainers
- Skills maintainers
- Agents maintainers
- Infrastructure maintainers
- Security and publication reviewer

Decision owner: the responsible architecture and governance maintainer acting with the required
cross-repository review evidence.

## Decision

Outcome: Pending

Decision date: Pending

Record the decision rationale here after review. Only the human decision owner may change the
outcome and decision date.

## Related material

- [OpenSpec change: Human-Centered Multi-Repository Operating Model](../../openspec/changes/human-centered-multi-repository-operating-model/README.md)
- [OpenSpec proposal](../../openspec/changes/human-centered-multi-repository-operating-model/proposal.md)
- [OpenSpec design](../../openspec/changes/human-centered-multi-repository-operating-model/design.md)
- [OpenSpec implementation tasks](../../openspec/changes/human-centered-multi-repository-operating-model/tasks.md)
- [Proposed ADR-0006 through ADR-0010](../../adr/proposed/README.md)
