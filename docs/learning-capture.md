# Learning Capture: Use Case and System Overview

This document is the durable architectural introduction to the first Agent Foundation use case. It
explains the user outcome, the responsibilities of the participating components, and how the Phase
1 implementation runs locally. Normative contracts and repository-specific operating instructions
remain authoritative in their owning repositories.

## Use case

A user has short, unstructured notes from recent engineering work and wants to preserve the useful
lesson in a consistent, reusable form.

The user submits the notes to the Learning Capture Agent. The agent validates the request, asks the
Extract Learning skill to structure the notes, validates the result, and saves a draft learning
record as Markdown. The user then reviews the draft before reusing or publishing it.

Example work notes:

> Giving an agent every available tool made tool selection unreliable. Restricting the tools to the
> current task made its behavior more predictable.

The implemented `0.1.0` learning record contains identifiers and version information together with
a `summary` and `details`. The canonical schemas are in
`agent-foundation-specifications/schemas/v0/`.

## Component diagram

This diagram shows logical responsibilities. It deliberately does not depend on the local container
layout.

```mermaid
flowchart LR
    User[User]
    Agent[Learning Capture Agent]
    Skill[Extract Learning Skill]
    Adapter[Model Adapter]
    Contracts[Versioned Contracts]
    Storage[(Markdown Store)]

    User -->|unstructured work notes| Agent
    Agent -->|validate request and record| Contracts
    Agent -->|extract-learning request| Skill
    Skill -->|extract structured content| Adapter
    Adapter -->|summary and details| Skill
    Skill -->|skill response| Agent
    Agent -->|persist draft| Storage
    Agent -->|status and record identifier| User
```

### Responsibilities

| Component | Responsibility | Owning repository |
| --- | --- | --- |
| Learning Capture Agent | Validate requests, invoke the skill, assemble and validate records, audit the operation, and persist Markdown | `agent-foundation-agents` |
| Extract Learning skill | Validate skill input and convert work notes into a summary and details | `agent-foundation-skills` |
| Model adapter | Provide deterministic extraction for acceptance tests or optional Ollama-compatible inference | `agent-foundation-skills` |
| Contracts | Define the request, response, learning-record, error, audit, and skill interfaces | `agent-foundation-specifications` |
| Local runtime | Build, connect, configure, and operate the containers and persistent bind mount | `agent-foundation-infrastructure` |
| Markdown store | Keep human-reviewable draft records across container restarts | `agent-foundation-infrastructure/data` |

## Deployment and implementation

Phase 1 uses two non-root containers on an internal Podman Compose network. The services are not
published on host ports. The agent reaches the skill by its Compose service name, and `/data` in the
agent container is bind-mounted to the infrastructure repository's `data/` directory.

```mermaid
flowchart TB
    subgraph Host[Developer workstation]
        Command[Podman Compose command]
        HostData[(agent-foundation-infrastructure/data)]

        subgraph Runtime[Podman Compose network: agentnet]
            subgraph AgentContainer[agent container]
                AgentCLI[Capture CLI]
                AgentHTTP[HTTP service<br/>POST /capture<br/>port 8080]
                AgentLogic[LearningCaptureAgent]
                MarkdownWriter[Markdown persistence]
                AgentCLI --> AgentLogic
                AgentHTTP --> AgentLogic --> MarkdownWriter
            end

            subgraph SkillContainer[skill container]
                SkillHTTP[HTTP service<br/>POST /extract-learning<br/>port 8000]
                Extractor[ExtractLearningSkill]
                Adapter[Deterministic adapter]
                SkillHTTP --> Extractor --> Adapter
            end

            AgentLogic -->|HTTP to skill:8000| SkillHTTP
        end

        Command -->|executes capture CLI in container| AgentCLI
        MarkdownWriter -->|bind mount /data| HostData
    end
```

The default Compose configuration selects the deterministic adapter. It makes the reference path
offline and repeatable; the optional Ollama-compatible adapter is a demonstration extension.

## Request sequence

```mermaid
sequenceDiagram
    actor User
    participant CLI as Agent CLI
    participant Agent as Learning Capture Agent
    participant Skill as Extract Learning Skill
    participant Adapter as Model Adapter
    participant Data as /data Markdown store

    User->>CLI: Submit work notes
    CLI->>Agent: Create versioned request envelope
    Agent->>Agent: Validate request
    Agent->>Skill: POST /extract-learning
    Skill->>Skill: Validate skill request
    Skill->>Adapter: Extract learning
    Adapter-->>Skill: Summary and details
    Skill-->>Agent: Versioned skill response
    Agent->>Agent: Assemble and validate record
    Agent->>Data: Write Markdown draft
    Agent-->>CLI: Success, record ID, and output path
    CLI-->>User: JSON result
```

Invalid input is rejected before extraction. Invalid skill output is not persisted. Normal Compose
shutdown does not delete existing learning records.

## Run the use case with Podman

From the `agent-foundation-infrastructure` repository, start both services:

```bash
podman compose up -d skill agent
podman compose ps
```

The `scripts/start.sh` helper currently starts only the skill service, so it is not sufficient by
itself for the complete learning-capture use case.

Submit a learning through the agent container:

```bash
podman compose exec agent \
  python -m agent_foundation_agents.cli \
  --notes "Restricting an agent's tools to the current task improved predictability." \
  --output-dir /data
```

The command returns a JSON success response. The generated Markdown draft is available on the host
in:

```text
agent-foundation-infrastructure/data/
```

Inspect the newest records with:

```bash
ls -lt data/*.md
```

Stop the runtime without removing learning records:

```bash
podman compose down
```

For the complete deterministic acceptance test, run:

```bash
./scripts/validate-e2e.sh
```

## Source of truth by concern

- Use-case intent and cross-project architectural overview: this document
- Canonical JSON schemas and examples: `agent-foundation-specifications`
- Agent behavior and configuration: `agent-foundation-agents`
- Skill behavior and model adapters: `agent-foundation-skills`
- Podman lifecycle, persistence, and troubleshooting: `agent-foundation-infrastructure`
- Architectural decisions: `agent-foundation-architecture`

## Human-review boundary

Every persisted learning is a draft. The workflow does not verify the notes as fact, publish the
record, send it to other people, or authorize confidential material for external use. A person must
review the record before reuse or publication.
