# Release Process

This repository documents the release rules for Phase 1.

- Tag compatible releases in each repository independently.
- Use semantic versioning for repository artifacts.
- Maintain a repository-local `VERSION` and `CHANGELOG.md`.
- Treat the shared contract version as independent from component versions.
- Allow coordinated `0.1.0` versions for the first release without establishing lockstep versioning.
- Record supported contract versions and pin immutable released dependencies or images.
- Mark `v0.x` releases as experimental.
- Document review and compatibility evidence before tagging.
- Do not publish from an unreviewed working tree.
