# Versioning and Compatibility

Each of the five required repositories is independently versioned using semantic versioning. A
repository version identifies that repository's documentation, package, image, or runtime
composition; it does not redefine the shared contract version.

The `agent-foundation-specifications` repository exclusively owns shared contract versions and
their compatibility rules. Agents and skills must declare and test the contract versions they
accept. Infrastructure must select mutually compatible agent, skill, and contract versions.

Phase 1 coordinates version `0.1.0` across the five repositories to simplify the first experimental
release. Equal version numbers do not imply lockstep versioning. After Phase 1, repositories may
release independently while declaring their supported contract range.

Every repository must maintain its own `VERSION` and `CHANGELOG.md`. Released consumers must use
immutable package, schema, or image references. Local development may use sibling build contexts
and `:local` image tags, but those references are not release artifacts.
