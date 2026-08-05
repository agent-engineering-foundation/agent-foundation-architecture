# Agent Foundation System Overview

Agent Foundation is an experimental reference implementation for designing, building, and operating
agent-based systems as a set of independently owned repositories. It demonstrates how architecture,
shared contracts, agents, reusable skills, and local infrastructure fit together without requiring
a large platform.

Phase 1 proves one end-to-end use case: a user submits unstructured engineering notes and receives a
validated learning record persisted as a human-reviewable Markdown draft.

## Start here

Choose the path that matches what you want to do:

| Goal | Start in |
| --- | --- |
| Understand the complete system | This document |
| Understand the implemented use case | [Learning Capture](learning-capture.md) |
| Understand architectural decisions | [`adr/`](../adr/README.md) |
| Inspect shared interfaces and schemas | `agent-foundation-specifications` |
| Develop an agent | `agent-foundation-agents` |
| Develop a reusable skill | `agent-foundation-skills` |
| Run the local container stack | `agent-foundation-infrastructure/docs/quickstart.md` |
| Create a future repository from established conventions | `agent-foundation-template` |

## Repository model

The repositories are independently versioned and have distinct ownership boundaries.

| Repository | Purpose | Does not own |
| --- | --- | --- |
| `agent-foundation-architecture` | System structure, repository boundaries, architectural decisions, governance, and cross-project documentation | Runtime code or canonical API schemas |
| `agent-foundation-specifications` | Versioned cross-repository contracts, JSON Schemas, examples, and compatibility rules | Agent or skill implementations |
| `agent-foundation-agents` | Executable agent workflows and, in a future phase, declarative chat-agent definitions | Reusable skill implementations or deployment composition |
| `agent-foundation-skills` | Reusable capabilities that agents can invoke, including their descriptors and implementations | End-to-end agent orchestration |
| `agent-foundation-infrastructure` | Podman Compose runtime, container wiring, configuration, health checks, and persistent local storage | Agent behavior or shared contract design |
| `agent-foundation-template` | Proven scaffolding conventions for future repositories | New conventions that have not been validated elsewhere |

The temporary `agent-foundation-project-definition` repository coordinates initial delivery. It is
not a permanent runtime component or the durable owner of system documentation. Material needed
after bootstrap must be migrated to one of the repositories above before it is retired.

## Repository relationships

```mermaid
flowchart TB
    Architecture[agent-foundation-architecture<br/>design and decisions]
    Specifications[agent-foundation-specifications<br/>shared contracts]
    Agents[agent-foundation-agents<br/>agent behavior]
    Skills[agent-foundation-skills<br/>reusable capabilities]
    Infrastructure[agent-foundation-infrastructure<br/>local runtime]
    Template[agent-foundation-template<br/>proven scaffolding]

    Architecture -.->|defines boundaries| Specifications
    Architecture -.->|defines boundaries| Agents
    Architecture -.->|defines boundaries| Skills
    Architecture -.->|defines boundaries| Infrastructure

    Agents -->|validates against| Specifications
    Skills -->|validates against| Specifications
    Agents -->|invokes| Skills
    Infrastructure -->|runs and connects| Agents
    Infrastructure -->|runs and connects| Skills
    Template -.->|reuses established conventions| Agents
    Template -.->|reuses established conventions| Skills
```

Solid arrows represent runtime or contract dependencies. Dotted arrows represent design guidance or
convention reuse. Architecture documents constrain implementations, but implementation repositories
must not depend on architecture files at runtime.

## Agent and skill terminology

The word “agent” is used for two related but different artifacts:

### Runtime agent

A runtime agent is executable software. It receives a structured request, coordinates skills and
tools, applies validation and policy, and produces a result. The current Learning Capture Agent is a
Python service and CLI packaged in a container.

### Declarative chat agent

A declarative chat agent configures an existing AI host with a role, responsibilities, instructions,
constraints, permitted tools, and selected skills. A “Senior Systems Architect” chat agent is an
example. It may not need its own Python process or container.

Declarative agent definitions are planned to live separately from executable source under
`agent-foundation-agents/definitions/<agent-id>/`. That convention has not yet been implemented and
must be specified and evaluated before it is treated as stable.

### Skill

A skill is a bounded, reusable capability or procedure that an agent can invoke. A skill should not
define the agent's overall identity. For example, “author an architecture decision record” is a
skill; “Senior Systems Architect” is an agent that may use that skill.

Skills may also have different delivery forms. The current `extract-learning` skill is executable
Python exposed through HTTP. A future chat-host skill could instead be an instruction package loaded
by that host. Both forms should declare their inputs, outputs, constraints, and compatibility.

## Implemented Phase 1 flow

```mermaid
flowchart LR
    User[User] -->|work notes| Agent[Learning Capture Agent]
    Agent -->|versioned request| Skill[Extract Learning Skill]
    Skill -->|summary and details| Agent
    Agent -->|validate| Contracts[Canonical Contracts]
    Agent -->|write draft| Markdown[(Markdown Store)]
    Agent -->|status and record ID| User
```

The local runtime builds the agent and skill as separate containers. Podman Compose connects them on
an internal network and bind-mounts the infrastructure repository's `data/` directory into the
agent container. See [Learning Capture](learning-capture.md) for component, deployment, and sequence
diagrams, and `agent-foundation-infrastructure/docs/quickstart.md` for operational commands.

## Dependency rules

- Shared interfaces belong only to `agent-foundation-specifications`.
- Agents may depend on shared contracts and invoke skills through declared interfaces.
- Skills may depend on shared contracts but must not depend on a specific agent implementation.
- Infrastructure selects compatible versions and connects components without owning their behavior.
- Architecture defines boundaries and decisions but is not a runtime dependency.
- Local repository behavior stays documented and tested in the repository that owns it.
- Persisted learning remains a draft until a person reviews it.

## Documentation ownership

Use this rule when deciding where documentation belongs:

| Documentation | Owner |
| --- | --- |
| System purpose, repository relationships, and cross-project diagrams | `agent-foundation-architecture` |
| Contract definitions and compatibility | `agent-foundation-specifications` |
| Agent behavior, configuration, and development | `agent-foundation-agents` |
| Skill behavior, descriptors, and development | `agent-foundation-skills` |
| Installation, Podman commands, deployment, and troubleshooting | `agent-foundation-infrastructure` |
| Temporary planning, milestones, and bootstrap coordination | `agent-foundation-project-definition` while it exists |

Each durable repository README links back to this overview so that a contributor can enter through
any repository and still discover the complete system.
