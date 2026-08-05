# Security Model

This repository documents trust boundaries and security expectations for Phase 1.

- Inputs are untrusted and must be validated at component boundaries.
- The runtime is local by default and should not require external network access for deterministic tests.
- Markdown persistence is treated as a simple, auditable store.
- Sensitive or secret data must never be committed or persisted in Phase 1.
- Security reviewers must verify public-release readiness before any publication.
