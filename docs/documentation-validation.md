# Documentation Validation

Documentation is a maintained interface of Agent Foundation. Every active, durable repository must
provide the same three validation integration points:

- scripts/validate-docs.sh is the authoritative local command.
- .pre-commit-config.yaml invokes that command before a commit when pre-commit is installed.
- .github/workflows/validate-docs.yaml invokes that command for every push and pull request.

Pre-commit and CI must not duplicate the validation logic. A contributor must be able to reproduce a
CI documentation failure by running the repository-local script.

## Baseline checks

The Phase 1 validator uses only POSIX shell and Python's standard library. It checks:

- Markdown files are UTF-8;
- the first non-empty line is a level-one heading;
- lines contain no trailing whitespace;
- fenced code blocks are closed;
- Mermaid blocks are non-empty and begin with a recognized diagram declaration;
- local Markdown link targets exist.

Generated data, dependency directories, caches, repository history snapshots, and version-control
metadata are excluded. External URLs are not fetched, keeping validation deterministic and offline.

## Repository scope

The baseline is enabled in the active durable repositories:

- agent-foundation-architecture;
- agent-foundation-specifications;
- agent-foundation-agents;
- agent-foundation-skills;
- agent-foundation-infrastructure.

The temporary agent-foundation-project-definition repository is excluded. The inactive
agent-foundation-template repository should receive the proven convention when it becomes a usable
template.

Repositories may add stricter checks to their local script, but they must retain the baseline and
keep the script as the single authoritative entry point.

## Usage

Run validation directly:

    ./scripts/validate-docs.sh

Install and run all configured pre-commit hooks when the optional pre-commit tool is available:

    pre-commit install
    pre-commit run --all-files
