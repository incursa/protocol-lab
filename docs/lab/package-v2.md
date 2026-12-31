---
title: "ProtocolLab Component Package v2"
---

# ProtocolLab Component Package v2

Component Package v2 is the public manifest contract for separately versioned
implementation packages, test-executor packages, scenario-pack packages, and
toolchain packages. The contract identifies package bytes and the public
catalog entries they provide. It does not make this repository a package
producer or package runner.

The canonical JSON Schema is [`schemas/package/v2/package.schema.json`](../../schemas/package/v2/package.schema.json).

## Component Kinds

| Kind | Purpose | Required provided metadata |
| --- | --- | --- |
| `implementation` | Describes one or more target implementations. | `providedImplementations` |
| `test-executor` | Describes one or more test executors. | `providedTestExecutors` |
| `scenario-pack` | Provides scenarios and/or suites. | `providedScenarios` or `providedSuites` |
| `toolchain` | Declares shared capabilities required by other packages. | `dependencies.requiredCapabilities` |

Package manifests are declarative. A concrete package archive may contain
runnable payloads in an implementation repository or package store, but this
public repository contains only contract examples.

Package manifests in this repository describe component inventory and
compatibility metadata. They do not define executable entrypoints, local
launch commands, runtime collectors, or package execution mechanics.

## Identity And Paths

Package IDs, implementation IDs, test-executor IDs, scenario IDs, suite IDs,
and capability names are stable public contract keys. Entry manifest paths are
package-relative and must not be absolute, drive-qualified, or path traversal
paths.

Package IDs are identity keys, not ownership proof. A manifest that uses a
familiar company, project, lab, product, or package-index prefix does not by
itself establish authority to publish under that name.

Packages intended for publication outside a single controlled lab should use
an owner-scoped ID that the publisher can defend, such as a verified DNS name,
organization account, or lab-reserved prefix. Labs and package indexes that
admit packages from more than one publisher need their own namespace
reservation or publisher-verification policy before accepting reserved,
first-party, organizational, or otherwise confusing prefixes.

The `protocol-lab-` prefix is reserved for ProtocolLab-owned package examples
and contract fixtures in this repository. Neutral fixture IDs are examples
only; they are not registered public package names.

Entry manifest layout is part of the contract:

- implementation packages use `implementations/`
- test-executor packages use `test-executors/`
- scenario-pack packages use [`scenarios/`](../../scenarios/) and/or
  [`suites/`](../../suites/), and may carry versioned specification catalogs,
  scenario mappings, and named profiles under `specifications/`

When a scenario pack declares `providedSpecificationCoverage`, its catalog,
mapping, and profile paths are package-relative entry manifests. Their bytes
are covered by the package digest and can therefore be pinned by run evidence.
This metadata declares available mapping snapshots; it does not claim that an
implementation passed a check or requirement.

Test-executor metadata may declare `checkIds` that the packaged executor can
emit as structured validation outcomes. This is capability metadata only. A
check outcome exists only when the run produces the corresponding validated
artifact.

The package manifest declares what a package provides. A run plan declares
which package-provided components should be used for a repeatable run.

## Compatibility Semantics

A package-backed job is compatible only when the selected inputs can be
satisfied by the referenced packages:

- the selected implementation ID is provided by an implementation package
- the selected test-executor ID is provided by a test-executor package
- the selected suite or scenario is provided by a scenario-pack package
- selected protocols intersect across implementation, executor, suite, and
  scenario declarations
- required capabilities are available to the runner or hosted lab

Implementations must reject or report incompatible selections explicitly. They
must not silently substitute another implementation, test executor, protocol
lane, suite, scenario, package version, or load profile.

## Classic DNS transport bindings

A literal protocol match still works. In v2 and [v3](package-v3.md) networking
scenario packs, a diagnostic scenario can instead declare the exact transport
set below. Its YAML must use schema version `"2.0"`, kind `diagnostic`, family
`dns` and protocol `dns`.

| `dns.transport` | Provided protocols |
| --- | --- |
| `udp` | `dns-udp` |
| `tcp` | `dns-tcp` |
| `udp-tcp` | `dns-udp` and `dns-tcp` |

For a suite with protocol `dns` and both purpose and result kind `diagnostic`,
resolve every member of its nonempty scenario list in the same package.
Each member must meet the scenario conditions above. Use the exact union of
their transport sets. Order does not matter. Duplicate, missing or additional
bindings fail the transport check.

The [classic DNS pack](../../fixtures/public-contracts/packages/classic-dns-pack/protocol-lab-package.json)
lists its suite first. Its YAML preserves the original diagnostic labels.
The retry scenario needs both transports. The
[agreement cases](../../fixtures/public-contracts/packages/classic-dns-protocol-cases.json)
exercise [the shared rule](../../specs/requirements/SPEC-PL-LAB-PACKAGE-V3.json).
A match alone cannot establish that a retry occurred.

## Declarative Fixtures

Neutral examples live under [`fixtures/public-contracts/packages/`](../../fixtures/public-contracts/packages/). They show
manifest shape and compatibility metadata. They do not contain source code,
scripts, binaries, or runnable package payloads.

The fixture set also includes HTTP/1, HTTP/2, HTTP/3, and QUIC package examples
for scenario packs, implementation metadata, and test-executor metadata. These
examples prove selector compatibility for public contracts; they are not
implementation packages.

Invalid package fixtures live under [`fixtures/public-contracts/packages/invalid`](../../fixtures/public-contracts/packages/invalid/).
They exist to show metadata that must not be admitted by an implementation.

## Relationship To Run Plans

Package v2 defines component inventory. Run Plan v1 references exact package
identities and SHA-256 values, then selects implementation IDs, test-executor
IDs, suite or scenario IDs, protocols, load profiles, and execution policy.

Do not encode run-plan semantics inside a package manifest. Do not encode
package implementation details inside a public run plan.
