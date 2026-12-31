# Cross-Repository Compatibility Baseline

This non-normative guide describes how to compare a component package with the
public ProtocolLab contracts. It covers the declarations a reader can check
from the two public repositories.

- [incursa/protocol-lab](https://github.com/incursa/protocol-lab) defines the
  contracts in [SpecTrace](../../specs/), [schemas](../../schemas/), and
  [declarative fixtures](../../fixtures/public-contracts/).
- [incursa/protocol-lab-components](https://github.com/incursa/protocol-lab-components)
  supplies versioned packages. Its
  [consumer guide](https://github.com/incursa/protocol-lab-components/blob/main/docs/third-party-package-consumption.md)
  describes how to select and verify a package.

## Comparing public declarations

Start with the package manifest and follow the identifiers it declares.
Use the schema version selected by each document. The
[fixture catalog](../../fixtures/public-contracts/README.md) includes examples
of accepted and rejected declarations.

| Surface | What to compare |
| --- | --- |
| [Package v2](../lab/package-v2.md) | Check the package identity, version, kind, and provided entries against the manifest schema and package contents. |
| [Package v3](../lab/package-v3.md) | Match the root domain and component declarations. Keep native package pins separate from envelope digests. |
| [Adapter](../../schemas/adapter/) and [test executor](../../schemas/test-executor/) | Compare declared capabilities and telemetry with the matching contract version. Check prepare requests against their scenario and test documents. |
| [Scenarios](../../scenarios/), [suites](../../suites/), and [load profiles](../../load-profiles/) | Resolve each selected identifier and compare protocol bindings and versions. Similar names alone do not establish compatibility. |
| [Run plans](../../schemas/run-plan/) | Resolve selections against the pinned packages. For plans with snapshots, check the selected documents and their digests. |
| [Evidence reports](../../schemas/public-report/) and [measurement](../../schemas/measurement/) | Check the reported identities, provenance, and measurement fields against the declared contracts. |

The [Repository Health workflow](../../.github/workflows/validate.yml) checks
the public examples in this repository. Its results apply to the files it
validates. A compatibility claim for a component requires checking that
component's own declarations. Schema validation alone cannot establish runtime
support or the quality of a measurement.
