---
title: "ProtocolLab Documentation"
---

# ProtocolLab Documentation

This documentation supports the public ProtocolLab contract repository and is
the source content mirrored into the central Incursa documentation repository.
The canonical normative artifacts remain in the ProtocolLab source repository:
SpecTrace JSON under [`specs/`](../specs/), JSON Schemas under
[`schemas/`](../schemas/), OpenAPI/YAML control-plane contracts where present,
and declarative fixtures under
[`fixtures/public-contracts/`](../fixtures/public-contracts/).

`docs.site.json` and `.github/workflows/sync-docs.yml` define the mirror
target and pull-request flow. Do not edit the generated `incursa-docs` copy
directly.

## Start Here

- [`overview.md`](overview.md) - what ProtocolLab is, what problem it solves,
  and what work it supports
- [`getting-started.md`](getting-started.md) - reading path, repository layout,
  validation expectations, and documentation mirroring
- [`terminology-and-policies.md`](terminology-and-policies.md) - shared
  vocabulary and public contract policies
- [`architecture/overview.md`](architecture/overview.md) - major components and
  public/implementation data flow
- [`benchmark-workflow.md`](benchmark-workflow.md) - configuring, executing,
  collecting, interpreting, and publishing experiment evidence
- [`contributing.md`](contributing.md) - practical contributor path for docs,
  specifications, validation, and contract changes

## Source And Validation

- [`../README.md`](../README.md) - repository boundary, contract surfaces, and release expectations
- [`../specs/traceability/README.md`](../specs/traceability/README.md) - traceability model and trace links index
- [`../docs/getting-started.md`](../docs/getting-started.md) - reader path, validation expectations, and docs mirroring notes
- [`../.github/workflows/validate.yml`](../.github/workflows/validate.yml) - repository-health definition

## Project Direction

- [`branding/README.md`](branding/README.md) - approved identity, production
  assets, usage guidance, and historical design records
- [`protocol-lab/product-boundaries.md`](protocol-lab/product-boundaries.md) -
  public contract layer versus implementation layer
- [`protocol-lab/vision.md`](protocol-lab/vision.md) - project purpose and
  principles
- [`protocol-lab/roadmap.md`](protocol-lab/roadmap.md) - contract-surface
  roadmap
- [`terminology-and-policies.md`](terminology-and-policies.md) - shared
  terminology, versioning, compatibility, schema, fixture, SpecTrace, and
  neutrality policies

## New Reader Map

- What ProtocolLab is: [`overview.md`](overview.md) and
  [`protocol-lab/vision.md`](protocol-lab/vision.md)
- What this public repository contains: [`../README.md`](../README.md)
- What this public repository intentionally excludes:
  [`protocol-lab/product-boundaries.md`](protocol-lab/product-boundaries.md)
- Implementation and test-executor participation:
  [`architecture/adapter-contract-v1.md`](architecture/adapter-contract-v1.md)
  and
  [`architecture/test-executor-contract-v1.md`](architecture/test-executor-contract-v1.md),
  with the snapshot-bound preparation handoff in
  [`architecture/test-executor-contract-v2.md`](architecture/test-executor-contract-v2.md)
- Packages and run plans: [Package v2](lab/package-v2.md), [Package v3](lab/package-v3.md) and
  [`lab/run-plan-v1.md`](lab/run-plan-v1.md)
- Scenarios, suites, and load profiles:
  [`architecture/scenario-model.md`](architecture/scenario-model.md),
  [`architecture/test-case-run-plan-model.md`](architecture/test-case-run-plan-model.md),
  [`architecture/load-model.md`](architecture/load-model.md),
  [`scenarios/catalog.md`](scenarios/catalog.md),
  [`scenarios/suite-catalog.md`](scenarios/suite-catalog.md), and
  [`scenarios/load-profile-catalog.md`](scenarios/load-profile-catalog.md)
- Specification requirements, workload mappings, and named coverage profiles:
  [`specifications/model.md`](specifications/model.md),
  [`specifications/mapping-methodology.md`](specifications/mapping-methodology.md),
  [`specifications/claim-language.md`](specifications/claim-language.md), and
  [`specifications/catalog.md`](specifications/catalog.md)
- Measurement profiles, telemetry bundles, artifact bundles, and redaction:
  [`architecture/measurement-model.md`](architecture/measurement-model.md) and
  [`architecture/artifact-model.md`](architecture/artifact-model.md)
- Evidence and public reports:
  [`architecture/report-model.md`](architecture/report-model.md) and
  [`reports/`](reports/)
- Versioning, compatibility, schemas, fixtures, and SpecTrace:
  [`terminology-and-policies.md`](terminology-and-policies.md),
  [`../schemas/README.md`](../schemas/README.md), and
  [`../specs/README.md`](../specs/README.md)
- Current stable surfaces and open questions:
  [`contracts/coverage-matrix.md`](contracts/coverage-matrix.md)
- How benchmark and experiment evidence flows:
  [`benchmark-workflow.md`](benchmark-workflow.md)
- How to contribute documentation, specifications, tests, and contract
  changes: [`contributing.md`](contributing.md)

## Architecture And Contracts

- [`architecture/overview.md`](architecture/overview.md)
- [`architecture/lab-roles.md`](architecture/lab-roles.md)
- [`architecture/test-case-run-plan-model.md`](architecture/test-case-run-plan-model.md)
- [`architecture/scenario-model.md`](architecture/scenario-model.md)
- [`architecture/adapter-contract-v1.md`](architecture/adapter-contract-v1.md)
- [`architecture/test-executor-contract-v1.md`](architecture/test-executor-contract-v1.md)
- [`architecture/test-executor-contract-v2.md`](architecture/test-executor-contract-v2.md)
- [`architecture/validation-check-outcomes.md`](architecture/validation-check-outcomes.md)
- [`architecture/load-model.md`](architecture/load-model.md)
- [`architecture/artifact-model.md`](architecture/artifact-model.md)
- [`architecture/measurement-model.md`](architecture/measurement-model.md)
- [`architecture/report-model.md`](architecture/report-model.md)
- [`lab/package-v2.md`](lab/package-v2.md)
- [`lab/package-v3.md`](lab/package-v3.md)
- [`lab/run-plan-v1.md`](lab/run-plan-v1.md)
- [`../specs/requirements/measurement-requirements.md`](../specs/requirements/measurement-requirements.md)
- [`../specs/requirements/artifact-requirements.md`](../specs/requirements/artifact-requirements.md)
- [`../specs/architecture/measurement-and-telemetry-model.md`](../specs/architecture/measurement-and-telemetry-model.md)
- [`../specs/verification/measurement-contract-verification.md`](../specs/verification/measurement-contract-verification.md)
- [`../schemas/README.md`](../schemas/README.md)
- [`../specs/README.md`](../specs/README.md)

## Scenarios And Fixtures

- [`scenarios/authoring-guide.md`](scenarios/authoring-guide.md)
- [`scenarios/catalog.md`](scenarios/catalog.md)
- [`scenarios/suite-catalog.md`](scenarios/suite-catalog.md)
- [`scenarios/load-profile-catalog.md`](scenarios/load-profile-catalog.md)
- [`scenarios/scenario-model.md`](scenarios/scenario-model.md)
- [`../fixtures/public-contracts/README.md`](../fixtures/public-contracts/README.md)
- [`../fixtures/public-contracts/measurement/valid/`](../fixtures/public-contracts/measurement/valid/)
- [`../fixtures/public-contracts/measurement/invalid/`](../fixtures/public-contracts/measurement/invalid/)
- [`../fixtures/public-contracts/artifacts/valid/`](../fixtures/public-contracts/artifacts/valid/)
- [`../fixtures/public-contracts/artifacts/invalid/`](../fixtures/public-contracts/artifacts/invalid/)

## Specification Coverage

- [`specifications/model.md`](specifications/model.md)
- [`specifications/mapping-methodology.md`](specifications/mapping-methodology.md)
- [`specifications/claim-language.md`](specifications/claim-language.md)
- [`specifications/catalog.md`](specifications/catalog.md)
- [`../schemas/specification/v1/`](../schemas/specification/v1/)
- [`../specifications/`](../specifications/)
- [`../fixtures/public-contracts/specification/`](../fixtures/public-contracts/specification/)

## Reports

- [`reports/publication-bundle.md`](reports/publication-bundle.md)
- [`reports/publication-handoff.md`](reports/publication-handoff.md)
- [`reports/public-report-safety.md`](reports/public-report-safety.md)

## Stability And Open Work

- [`contracts/coverage-matrix.md`](contracts/coverage-matrix.md)
- [`protocol-lab/roadmap.md`](protocol-lab/roadmap.md)
- [`protocol-lab/cross-repository-compatibility-baseline.md`](protocol-lab/cross-repository-compatibility-baseline.md) - how to compare public component packages with the contracts
- [`protocol-lab/webtransport-masque-component-surface-audit.md`](protocol-lab/webtransport-masque-component-surface-audit.md) - dated, non-normative audit of public WebTransport and MASQUE contracts against current component surfaces
- [`overview.md`](overview.md)

## Traceability

- [`../specs/README.md`](../specs/README.md)
- [`../specs/traceability/README.md`](../specs/traceability/README.md)
- [`../specs/traceability/trace-links.json`](../specs/traceability/trace-links.json)

## Governance

- [`../BRAND-ASSET-LICENSE.md`](../BRAND-ASSET-LICENSE.md)
- [`../TRADEMARKS.md`](../TRADEMARKS.md)
- [`../CONTRIBUTING.md`](../CONTRIBUTING.md)
- [`../CONTRIBUTOR-AGREEMENT.md`](../CONTRIBUTOR-AGREEMENT.md)
- [`contributor-agreement-automation.md`](contributor-agreement-automation.md)
- [`governance-decisions.md`](governance-decisions.md)
- [`../CODE_OF_CONDUCT.md`](../CODE_OF_CONDUCT.md)
- [`../SUPPORT.md`](../SUPPORT.md)
- [`../AGENTS.md`](../AGENTS.md)
- [`../SECURITY.md`](../SECURITY.md)

## Contract Coverage

- [`contracts/coverage-matrix.md`](contracts/coverage-matrix.md)

Implementation code, executable validation commands, local benchmark workflows,
and hosted lab operations belong outside this public repository.
