# Human-Centered Multi-Repository Operating Model Design

## Context

The Foundation has five independently owned repositories, implemented architectural boundaries, shared
contracts, a working skill and agent, and a local runtime. Phase 0 accounted for all durable artifacts
and found that the primary deficiency is information and process structure, not implementation.

## Goals / Non-Goals

**Goals:**

- Make contributor questions the primary navigation model.
- Establish one canonical owner for every durable rule and document.
- Separate related operating processes precisely.
- Provide consistent repository-local context without policy duplication.
- Preserve public links and executable Phase 1 behavior.
- Produce evidence suitable for a public release and external explanation.

**Non-Goals:**

- Change runtime behavior, schemas, APIs, persistence, or deployment.
- Implement agent profiles, template generation, or additional infrastructure.
- Centralize implementation documentation in architecture.
- introduce lockstep semantic versioning.

## Decisions

### Architecture owns the operating model

Cross-repository processes, boundaries, terminology, routing, and minimum evidence are canonical in
architecture. Repositories link to these rules and add only local overlays. Central ownership avoids
policy drift while keeping implementation guidance close to code.

### Navigation begins with contributor questions

READMEs and indexes route goals such as understanding the system, changing a contract, adding a
skill, modifying an agent, or operating the runtime. Physical directories remain meaningful, but
symmetry is not required.

### Processes are distinct but traceable

Requirements management records the need and acceptance. Development lifecycle describes normal
work stages. Change management controls impact, risk, authority, and approval. Change routing selects
owners and processes. Release management establishes publication evidence. Documentation management
governs guidance throughout all stages.

### Context uses a minimum common contract

Every `PROJECT_CONTEXT.md` covers purpose, maturity, ownership, exclusions, canonical sources,
routing, authority, validation, and escalation. Content remains Markdown for human readability; its
required sections and links are validated structurally rather than introducing a runtime service.

### Existing public paths are compatibility interfaces

When a page moves, the old path remains a short compatibility page pointing to the canonical
replacement. Accepted ADRs, RFCs, OpenSpec archives, schemas, and historical evidence are not moved.

### Capability model is conceptual, not deployment topology

Capabilities describe what the Foundation must do across governance, contracts, skills, agents,
runtime, quality, and documentation. A capability does not imply a service or repository.

### Implementation proceeds in ownership order

Architecture is accepted first, followed by specifications, skills, agents, and infrastructure.
Each repository retains its existing quality gates. Cross-repository acceptance adds consistent
routing, link, terminology, publication, and end-to-end checks.

## Risks / Trade-offs

- [Documentation reorganization breaks links] → Inventory paths and retain compatibility pages.
- [Context files duplicate policy] → Define minimum local summaries and require canonical links.
- [Operating model becomes abstract] → Ground diagrams and examples in Learning Capture.
- [Governance becomes burdensome] → Scale process by impact and keep local overlays concise.
- [Private reference material leaks] → Run publication-boundary checks per repository and before release.
- [Historical Phase 1 evidence confuses current status] → Retain it immutably but move it out of primary navigation.

## Migration Plan

1. Accept RFC-0001 and ADR-0006 through ADR-0010.
2. Implement architecture navigation, operating model, context, governance, and views.
3. Align specifications, skills, agents, and infrastructure without changing behavior.
4. Run repository and cross-repository acceptance gates.
5. Archive OpenSpec changes, merge in dependency order, tag the milestone, and remove temporary plans.
6. Publish release notes and only then prepare final external communication.

Rollback is repository-local until merge. After release, revert an affected repository while
retaining compatibility pages and release evidence; never rewrite published decisions or archives.

## Open Questions

- Whether `agent profile` replaces `declarative chat agent` as the canonical public term is proposed
  here but requires explicit reviewer acceptance.
- The coordinated milestone tag date is selected only after acceptance completes.
