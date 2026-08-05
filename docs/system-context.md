# System Context

This repository defines the context and boundary relationships for Phase 1.

The system consists of:

- A user submitting unstructured work notes.
- A learning-capture agent that validates input, invokes a skill, and records the result.
- An extract-learning skill that converts notes into a schema-compliant learning record.
- A Markdown persistence layer for recorded learning.
- A local runtime environment managed by Podman Compose.

The architecture repository documents how these components interact without implementing their behavior.
