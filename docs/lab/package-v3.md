---
title: "ProtocolLab Component Package v3"
---

# ProtocolLab Component Package v3

Use v3 to declare the experiment domain of a package. A sorting experiment
can describe its implementations, tests and scenarios without inventing a
network protocol. Networking packages can use either version.

Select the [v3 schema](../../schemas/package/v3/package.schema.json)
by the exact `schemaVersion` in the root `protocol-lab-package.json`. The
[package requirements](../../specs/requirements/SPEC-PL-LAB-PACKAGE-V3.json) cover
both the root and its relationship to the component files.

| Manifest | Effective domain | Component YAML | Provider protocols |
| --- | --- | --- | --- |
| `protocol-lab-package-v2` | `networking` | Keep the [v2 contract](package-v2.md). | Required |
| `protocol-lab-package-v3`, domain `networking` | `networking` | Omit `domain` or repeat `networking`. | Nonempty |
| `protocol-lab-package-v3`, any other domain | Exact root value | Repeat the root `domain` on each entry. | Omitted or empty when no protocol applies, otherwise declare the binding. |

A domain starts with an ASCII letter or digit. Further characters may also
include dots, underscores, colons and hyphens. Matching is case-sensitive.
Do not add a domain field to a v2 manifest or rewrite its bytes. Reject
unknown versions.

## Check the inventory

The four [component kinds](package-v2.md#component-kinds) keep their v2
roles and package-relative paths. Match each listed component file to one
provider by type and ID. Use `id` on implementations, scenarios and suites.
A test executor can use `id` or `executorIdentity.id`. A filename cannot
replace an ID. Specification snapshots and toolchain entries do not declare
component domains.

Each implementation and executor lists the scenarios it supports. Check
the provided protocols against the component's `protocol`, `supportedProtocols`
or executor `supportedProtocolFamilies` when present. Toolchains still declare
`dependencies.requiredCapabilities`.

Networking scenario packs follow the same [classic DNS transport
rule](package-v2.md#classic-dns-transport-bindings) as v2. This rule applies
only when the provided list lacks a literal protocol match.

## Read a sorting example

The [scenario pack](../../fixtures/public-contracts/packages/v3-sort-pack/protocol-lab-package.json)
provides `sorting.order` and a smoke suite in `algorithms.sorting`.
The [scenario](../../fixtures/public-contracts/packages/v3-sort-pack/scenarios/order.yaml)
requires `sort.integers`. Compare the
[implementation](../../fixtures/public-contracts/packages/v3-sort-implementation/implementations/sort.yaml)
and [executor](../../fixtures/public-contracts/packages/v3-sort-executor/test-executors/sort.yaml)
in that domain. Check worker requirements separately, including required
values. The executor explicitly excludes `sorting.large`. An unmentioned
test has unknown support. A declaration alone cannot establish a test result.

Domain filters narrow discovery. They do not scope package or definition
identity, establish publisher ownership or make a run plan compatible.
Keep exact versions and digests when selecting a package. Existing networking
run plans retain their protocol requirements.

## Transport and discovery

A native `.plabpkg` is a ZIP archive with the manifest at its root. An
optional data-only `.nupkg` envelope can carry the unchanged archive at
`tools/package.plabpkg` and tag it `protocol-lab-v2` or `protocol-lab-v3`.
Read the native manifest to determine the domain. Pin the native archive's
SHA-256 separately from any digest used to verify the envelope.

Envelope metadata, package distribution and catalog query interfaces belong
to the distributor. A search result can summarize a provider, but selection
still depends on the pinned manifest and entry declarations.
