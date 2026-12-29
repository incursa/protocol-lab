---
title: "Public Report Bundle Contract"
---

# Public Report Bundle Contract

Public report bundles are contract-defined derivatives of completed
measurement work. The public repository defines the expected shape and safety
rules; implementations decide how bundles are produced and where they are
stored.

The bundle contract is anchored by the schemas under
[`schemas/public-report/v1/`](../../schemas/public-report/v1/).

## Report Vocabulary

- An evidence report is the schema-versioned payload that preserves claim
  level, provenance, selected contract metadata, and evidence references.
- A public report is the publication-safe report surface derived from evidence
  that is allowed to be shared.
- A publication bundle is the collection of evidence reports, report indexes,
  publication manifests, and public-safe artifact indexes prepared for a
  consumer.
- A publication handoff is the consumer-facing transfer boundary for a
  publication bundle. It is not a separate payload family.
- Public report safety is the rule set that prevents private paths, secrets,
  internal hostnames, non-public artifacts, and inflated claims from entering
  a public report or bundle.

## Report Schema Surfaces

- `evidence-report-v1.schema.json` defines the shareable run evidence payload.
- `publication-manifest.schema.json` defines publication bundle identity,
  report inventory, and handoff metadata.
- `report-index.schema.json` defines an index of public report entries.
- `report-index-entry.schema.json` defines one report index entry.
- `artifacts-index.schema.json` defines the public-safe artifact index for
  report consumers.

## Required Semantics

A public report bundle must:

- preserve the run identity used by the source evidence
- preserve claim-level and publishability fields without upgrading them
- identify the scenarios, suites, implementations, test executors, and load
  profiles involved
- include artifact references only when the referenced artifacts are safe for
  public consumption
- keep diagnostic-only reports labeled as diagnostic-only
- avoid private paths, secrets, internal hostnames, and private service state

## Non-Canonical Status

Publication bundles are not the source of truth for ProtocolLab contracts.
They are consumer-facing report artifacts that must conform to public schemas
and preserve provenance supplied by an implementation.

## Evidence Report v1 verification

Validate the [report schema](../../schemas/public-report/v1/evidence-report-v1.schema.json)
first. Then verify the referenced inputs before consuming a sample. The
[repository health workflow](../../.github/workflows/validate.yml) applies
both steps to the [public examples](../../fixtures/public-contracts/public-reports/).
These synthetic records make no claim of execution or publication.

- Resolve implementation, scenario and executor packages by ID and version.
  Check that each provides the selected component and protocol. Verify SHA-256
  over the selected package bytes. For unpacked public fixtures the package
  representation is a canonical JSON object mapping every package-relative
  file name (forward slashes) to its lowercase SHA-256 over exact file bytes.
  Hash that object. Archive digests and unpacked fixture digests are distinct.
- Match the scenario ID, version, protocol, role and independent client pin.
  The packaged and root documents must agree. Compute `scenarioSha256` over
  the parsed scenario using the run-plan snapshot convention. Canonical JSON
  here uses sorted object keys, preserved array order, compact separators and
  UTF-8 without ASCII escaping or a trailing newline.
- Resolve only direct files under `artifacts/<cellKey>/<name>`. Reject links,
  absolute paths, private directories, encoded separators and traversal.
  Reconcile the index and proof references with the cell. Hash each present
  file as stored. A missing file has `exists: false` and no digest.
- Match the run and cell identities, package pins and load settings in the
  fixture proof and result to the report. A pass requires a distinct passing
  observation for every declared check and matching protocol proof.
  Recompute counts and detail membership from cells. Comparison entries
  reference eligible cell keys in the same scenario and protocol.
- Only an accepted benchmark can carry `measurements`. Require a comparable
  load purpose, complete non-diagnostic validation, parsed metrics and
  verified validation and result files. A measured zero needs the same proof
  as any other value. Keep unavailable telemetry at zero samples and omit
  its readings. Preserve reasons for all non-sample states.

The [negative cases](../../fixtures/public-contracts/public-reports/negative-cases.json)
select a positive report and a dotted field path. A supplied value replaces
that field. An omitted value removes it. Each case names the expected schema
or semantic rejection.

## Independent client examples

Both version 1.0 scenarios pin the
[aioquic 1.2.0 source distribution](https://pypi.org/project/aioquic/1.2.0/#files)
as the independent client, with SHA-256
`f91263bb3f71948c5c8915b4d50ee370004f20a416f67fab3dcc90556c7e7199`.
Verify the source archive before use. The pin identifies the example peer
and does not require any particular runner. Offline checks compare the
recorded pin with the hashed scenario.

- [Raw QUIC cold handshake](../../scenarios/quic/transport/handshake-cold.yaml)
  requires a fresh connection, no resumption or early data, no application
  streams, successful handshake and the expected connection count.
  The [smoke report](../../fixtures/public-contracts/public-reports/valid/minimal-evidence-report.json)
  demonstrates validation without a benchmark sample.
- [HTTP/3 status](../../scenarios/http3/core/status.yaml) requires negotiated
  `h3`, `GET /status`, HTTP 200 and a JSON response containing `protocol`,
  `server`, `implementation`, `utc` and `processId`.
  The [comparison example](../../fixtures/public-contracts/public-reports/valid/http3-status-evidence-report.json)
  illustrates an accepted sample under a non-publishable comparison profile.
  Transport success alone cannot satisfy these application checks.
