# Cross-Repository Compatibility Baseline

Date: 2026-11-28

This is a dated, non-normative audit of the public ProtocolLab contracts and
their current consumers. It does not change a schema, authorize publication,
or claim that a deployment is healthy.

## Revisions

| Repository | Revision | Role |
| --- | --- | --- |
| `incursa/protocol-lab` | `3c488aec269272f6fd9d03dd6a67160698cb3dc0` | Canonical public schemas, fixtures, scenarios, suites, profiles, and contract documentation |
| `incursa/protocol-lab-internal` | `86b8f1f87bd0667bce265134e00a67893ee9cea1` | Private runner and controller consumer |
| `incursa/protocol-lab-components` | `f62494bbb33baaaa1539cc002110a14f42fcbaa6` | Versioned component and executor packages |
| `incursa/protocol-lab-site` | `8e243f0bc2ca576c383c96f789793a209d44440d` | Downstream report, provenance, and specification-coverage presentation |

## Compatibility Evidence

| Surface | Consumer evidence | Outcome |
| --- | --- | --- |
| Package v2 | The internal schema suite validated current public package fixtures and every discovered component `protocol-lab-package.json`. The component repository also validated 117 public manifests and their 117 paired private execution overlays. | Compatible for the pinned revisions. Public package metadata remains separate from private launch metadata. |
| Adapter v1 | Internal valid and invalid adapter fixtures produced their intended schema outcomes. The internal adapter client and generated public bundle checks passed. | Compatible for exercised fixtures. Direct repository-health coverage for adapter manifest fixtures remains separately queued. |
| Test Executor v1 and prepare v2 | The internal schema suite validated public executor fixtures and current component executor manifests, including telemetry capability declarations. | Compatible for the pinned revisions. |
| Scenario, suite, and load profile | Current internal declarative assets validated against the corresponding public schemas. | Compatible at the schema boundary. Similar names across repositories do not make private assets canonical. |
| Run Plan v1 | Public valid and invalid fixtures produced their intended outcomes, and the internal controller accepted the valid package-backed run-plan fixtures. Legacy private execution enum values remained rejected by the public schema. | Compatible for the pinned revisions. |
| Evidence report, measurement, and artifacts | Internal valid and invalid public fixtures produced their intended outcomes, and generated runner bundles validated against the public schemas. Site ingestion and presentation tests accepted exercised report, run-plan provenance, R2, and specification-coverage fixtures. | Compatible for exercised fixtures. Direct repository-health coverage for Evidence Report v1 fixtures remains separately queued. |
| Site-local registry and queue payloads | The site test suite passed its R2 registry, derived-index, queue, fallback, and provenance cases. | Operationally exercised, but intentionally outside the canonical public contract surface. |

No missing declarative compatibility case was added in this audit. Existing
valid, invalid, and incompatible public fixtures exercised the reviewed
boundaries, while the two missing repository-health checks are already tracked
as focused work rather than duplicated here.

## Verification

- `protocol-lab-internal`: `PublicContractSchemaValidationTests` passed 39 of
  39 tests with the public and component roots pinned to the revisions above.
- `protocol-lab-internal`: `Test-PublicContractFixtures.ps1` passed its
  controller package and run-plan compatibility test.
- `protocol-lab-components`:
  `Validate-ProtocolLabComponentManifests.ps1` validated 117 public package
  manifests and 117 internal execution manifests.
- `protocol-lab-site`: `npm test` passed 120 of 120 tests.
- `protocol-lab`: the committed Repository Health workflow is the authoritative
  validation for the public repository. The local Windows host did not have a
  runnable Python environment, so that workflow must pass on this audit's pull
  request before the baseline is accepted.
- `git diff --check` must pass before delivery.

## Routed Work

The audit confirmed two existing public-repository coverage gaps without
creating duplicates:

- adapter manifest valid and invalid fixtures are not yet exercised by the
  committed Repository Health workflow;
- Evidence Report v1 valid and invalid fixtures are not yet exercised by the
  committed Repository Health workflow.

Those checks remain implementation-neutral public CI work. Cloudflare report
discovery, queue identity, D1 indexing, retry policy, dependency advisories,
component admission, production restoration, and release decisions remain in
their owning repositories and work queues. None is authorized by this audit.

## Conclusion

The reviewed revisions are compatible across the exercised package, adapter,
executor, scenario, suite, load-profile, run-plan, report, measurement,
artifact, and specification-coverage boundaries. The result is a pinned
compatibility baseline, not evidence of deployment availability, cost bounds,
production restoration, or release readiness.
