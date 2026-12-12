# Deployment and CI/CD Specification

**Document ID:** INF-04\
**Version:** 1.0\
**Status:** Draft\
**Approval Status:** Not Approved\
**Owner:** Platform / DevOps\
**Last Updated:** 2026-12-12

**Related Documents:** Project Overview · System Architecture · Technology Stack · Infrastructure · Server and Runtime · Caching and Queues · Networking and CDN · Security Architecture · Backup and Disaster Recovery

---

## 1. Purpose

This document defines the continuous integration, continuous delivery, build, testing, release, deployment, rollback, and infrastructure-change management strategy for the Unified Digital Ecosystem.

Its purpose is to ensure that application changes are reproducible, tested, reviewed, secure, traceable, and deployable through controlled workflows.

The CI/CD system must support the project's Nx and pnpm monorepo, modular-monolith architecture, and future specialized services without requiring premature microservice infrastructure.

This document defines a target engineering and deployment process. It does not claim that a CI/CD pipeline, hosting environment, deployment workflow, or production release process has already been implemented.

## 2. Core Principles

1. **Automate Verification:** Every relevant code change must pass its required automated checks.
2. **Reproducible Builds:** The same source revision and controlled build inputs should produce traceable, reproducible build outputs.
3. **Quality Gates:** Required checks must block merging or releasing when they fail.
4. **Environment Separation:** Development, testing, staging, and production must use appropriately separated configuration, credentials, and resources.
5. **Controlled Production Access:** Production deployments require restricted permissions and auditable authorization.
6. **Immutable Artifacts:** Promote verified build artifacts instead of rebuilding different application versions for each environment.
7. **Monorepo Awareness:** Run relevant checks for affected projects while preserving dependency-aware validation.
8. **Security by Default:** Protect CI/CD identities, secrets, dependencies, artifacts, and deployment permissions.
9. **Safe Database Changes:** Database migrations must account for compatibility, existing data, and rollback limitations.
10. **Evidence-Based Releases:** Deployment success must be supported by health checks, monitoring, and acceptance evidence.
11. **Small Operational Surface:** Do not introduce complex deployment platforms without a documented need.
12. **No Unverified Claims:** A successful pipeline run does not independently prove production readiness or long-term capacity.

## 3. CI/CD Platform and Tooling

### 3.1 Proposed CI Platform

GitHub Actions is the proposed CI/CD platform because the project uses GitHub for repository management.

An equivalent CI platform may be selected if it provides the required security, reliability, integration, and operational capabilities.

The final CI provider remains an open decision until reviewed and approved.

### 3.2 Target Tooling

| Area | Proposed technology | Responsibility |
|---|---|---|
| Repository | GitHub | Source control and code review |
| CI/CD | GitHub Actions or equivalent | Automated validation and controlled releases |
| Workspace | Nx + pnpm | Monorepo dependency graph and task orchestration |
| JavaScript runtime | Supported Node.js LTS | Build and test execution |
| Frontend | Next.js + React + TypeScript | Web application build |
| Backend | NestJS + Fastify | Core API build and validation |
| Database migrations | Prisma Migrate, subject to stack approval | Versioned database schema changes |
| Browser testing | Playwright | Critical user-journey validation |
| TypeScript testing | Jest or Vitest | Unit and integration tests |
| Go testing | Go standard testing package | Go service validation when introduced |
| Python testing | pytest | Python service validation when introduced |
| Static analysis | Language-native tools | Code quality and defect detection |
| Dependency scanning | Approved security scanner | Vulnerability detection |
| Artifact storage | Approved registry or artifact store | Versioned build outputs |
| Infrastructure as Code | Terraform is a candidate | Repeatable infrastructure changes |

Tools listed above are proposed directions, not a claim that all are installed or required in the first release.

### 3.3 Technology Adoption Policy

- Begin with the smallest CI/CD setup that validates the actual repository.
- Do not require Docker, Kubernetes, Terraform, or a container registry solely because they are common DevOps tools.
- Add container builds when the selected hosting environment or deployment model requires them.
- Add Infrastructure as Code when infrastructure provisioning needs repeatability, review, and controlled lifecycle management.
- Introduce deployment orchestration only when the hosting model requires it.
- Keep provider-specific deployment logic isolated from application build and test logic where practical.

## 4. Repository and Branch Workflow

### 4.1 Source Control

GitHub is the source-control platform.

The repository must maintain:

- Reviewed source changes.
- Versioned configuration.
- Reproducible dependency definitions.
- Documented release history.
- Traceable changes to production-facing code.
- Clear ownership of protected branches and deployment permissions.

### 4.2 Branch Protection

Production-bound changes must use a controlled review process.

Recommended controls:

- Protect the primary production branch.
- Require pull requests for normal code changes.
- Require successful mandatory CI checks.
- Require review from authorized maintainers.
- Prevent unauthorized force-pushes and branch deletion.
- Restrict changes to critical workflow and deployment configuration.
- Apply stricter approval requirements to sensitive infrastructure and security changes.

The exact branch naming convention, reviewer count, and merge strategy remain open decisions.

### 4.3 Pull Request Validation

Every pull request must trigger the relevant automated validation.

Depending on the affected projects, checks may include:

- Formatting.
- Linting.
- Type checking.
- Unit tests.
- Integration tests.
- API contract validation.
- Dependency and security checks.
- Build verification.
- Database migration validation.
- Relevant end-to-end tests.

A pull request must not be considered validated merely because a subset of unrelated checks passed.

### 4.4 Merge Policy

- Merge only after required checks pass.
- Require explicit review for changes to authentication, authorization, financial operations, database migrations, and production infrastructure.
- Prevent unresolved merge conflicts from bypassing validation.
- Re-run relevant checks when source changes invalidate previous results.
- Preserve the relationship between merged source revisions and generated artifacts.

## 5. Monorepo CI Strategy

### 5.1 Nx and pnpm

The monorepo uses Nx and pnpm as the proposed workspace foundation.

CI must respect the workspace dependency graph.

Requirements:

- Use the committed pnpm lockfile.
- Install dependencies through a reproducible frozen-lockfile workflow.
- Use Nx project targets for build, test, lint, and type checking where defined.
- Run affected-project validation when the base revision and dependency graph are reliable.
- Include transitive dependencies when a shared package changes.
- Validate shared libraries against their dependent applications.
- Avoid running unrelated expensive jobs when a safe affected-project strategy is available.

### 5.2 Affected Project Validation

Nx affected commands may be used to identify projects influenced by a change.

However:

- The correct base and head revisions must be available.
- CI must correctly identify changes to shared libraries and configuration.
- Global configuration changes must trigger all relevant checks.
- Lockfile changes must trigger appropriate dependency validation.
- Changes to build tooling must trigger broader validation.
- Scheduled full validation should detect issues missed by affected-only execution.

Affected-project optimization must never reduce the required verification coverage.

### 5.3 Polyglot Workspace

Go and Python are not mandatory first-release services.

If they are introduced:

- Use native Go modules and toolchains for Go projects.
- Use a controlled Python environment and dependency-locking strategy.
- Execute native test, lint, and build commands.
- Integrate those commands into Nx through maintained plugins or explicit task executors where appropriate.
- Verify task inputs and outputs before enabling remote or local caching.
- Keep language-specific dependency management independent where necessary.

Do not force Go or Python dependency management into pnpm.

## 6. Continuous Integration Pipeline

### 6.1 Pipeline Stages

The CI pipeline should follow a dependency-aware sequence:

1. Source checkout and revision verification.
2. Runtime and toolchain setup.
3. Dependency installation.
4. Formatting and lint validation.
5. Static analysis and type checking.
6. Unit testing.
7. Integration and contract testing where relevant.
8. Database migration validation where relevant.
9. Application and package builds.
10. Security and dependency scanning.
11. Artifact generation and metadata recording.
12. CI result publication.

Stages may run in parallel when their dependencies permit.

### 6.2 Required Quality Gates

The relevant required checks must pass before a protected change can be merged.

| Quality gate | Expected outcome |
|---|---|
| Formatting | No prohibited formatting violations |
| Linting | No blocking lint errors |
| Type checking | No blocking type errors |
| Unit tests | Required unit tests pass |
| Integration tests | Required integration checks pass |
| API contracts | Relevant contracts remain valid |
| Build | Affected production builds succeed |
| Dependency security | Blocking vulnerabilities are handled according to policy |
| Secret detection | No confirmed committed secrets |
| Migration validation | Relevant migration checks succeed |
| Review | Required human approvals are complete |

Warnings and non-blocking findings must be distinguishable from mandatory failures.

The project must define severity and exception rules before enforcing specific scanner thresholds.

### 6.3 Test Scope

Tests must cover the affected application boundaries.

Examples:

- Platform Core changes require relevant identity, permission, and shared-service tests.
- Business-module changes require module-owned domain and integration tests.
- Financial changes require ledger invariants, transaction, idempotency, and reconciliation tests.
- API changes require contract and compatibility validation.
- Frontend changes require relevant rendering and user-interaction tests.
- Infrastructure changes require configuration validation and appropriate operational checks.

Do not treat successful compilation as a substitute for behavioural testing.

## 7. Build and Artifact Management

### 7.1 Build Requirements

Production artifacts must be created from reviewed source revisions.

Requirements:

- Use pinned and supported runtime versions.
- Use the committed dependency lockfile.
- Avoid uncontrolled dependency downloads during deployment.
- Keep build inputs and configuration explicit.
- Separate build-time configuration from runtime secrets.
- Produce identifiable build outputs.
- Record source revision and build metadata.
- Fail builds when required checks fail.

### 7.2 Artifact Immutability

A verified release artifact should be promoted between environments rather than rebuilt independently for each environment.

Where applicable, record:

- Source commit identifier.
- Build identifier.
- Artifact version.
- Build timestamp.
- Toolchain versions.
- Dependency lockfile reference.
- Security scan result.
- Relevant provenance or integrity metadata.

Artifact integrity must be verifiable before deployment.

### 7.3 Artifact Storage

The selected artifact storage or container registry remains an open decision.

If a registry is required:

- Restrict publishing and retrieval permissions.
- Avoid public access to private application images.
- Use immutable version references where supported.
- Scan relevant artifacts before release.
- Retain artifacts according to an approved retention policy.
- Prevent untrusted pull requests from publishing production artifacts.

Do not assume that Cloudflare R2 is the container registry or deployment artifact store.

## 8. Environment Management

### 8.1 Environment Definitions

| Environment | Purpose |
|---|---|
| Local Development | Individual development and debugging |
| Development | Shared feature integration |
| Testing / CI | Automated and isolated validation |
| Staging | Production-like release verification |
| Production | Real users and business operations |

The exact number and hosting model of environments may be adjusted according to project needs.

### 8.2 Environment Separation

- Keep production credentials separate from non-production credentials.
- Use separate database and service identities.
- Restrict production access to authorized people and automation identities.
- Avoid copying real personal or financial data into development and testing environments.
- Use synthetic or appropriately sanitized test data.
- Keep environment-specific configuration outside source code.
- Make the deployment target explicit and verifiable.
- Ensure staging does not accidentally use production credentials or production-facing endpoints.

### 8.3 Configuration Management

Application configuration must be injected through controlled environment-specific mechanisms.

Requirements:

- Validate required configuration before application startup.
- Keep secret values out of source code and frontend bundles.
- Document configuration ownership and purpose.
- Avoid embedding production endpoints in build scripts.
- Detect missing or invalid configuration before deployment where practical.
- Keep configuration changes auditable.

## 9. Secrets and CI/CD Identity Security

### 9.1 Secret Management

CI/CD secrets may include:

- Deployment credentials.
- Database migration credentials.
- Registry credentials.
- Cloud provider credentials.
- API keys.
- Signing and encryption material.
- Infrastructure management credentials.

Requirements:

- Never commit secrets to source control.
- Never print secrets in build or deployment logs.
- Do not embed secrets in application artifacts.
- Separate credentials by environment and purpose.
- Apply least-privilege permissions.
- Rotate exposed or compromised credentials.
- Restrict access to production secrets.
- Audit sensitive secret access.

### 9.2 Workload Identity

Where supported, prefer short-lived workload identity or federated authentication over long-lived static cloud credentials.

For GitHub Actions, OIDC-based authentication is a candidate approach when the selected deployment provider supports it.

The trust relationship must restrict:

- Authorized repository.
- Authorized workflow.
- Expected branch or release reference.
- Target environment.
- Permitted deployment actions.

Do not grant every CI workflow unrestricted production credentials.

### 9.3 Workflow Security

- Pin third-party workflow actions to reviewed immutable references where practical.
- Restrict workflow permissions to the minimum required.
- Treat pull-request code as untrusted.
- Do not expose production secrets to untrusted fork workflows.
- Review changes to workflow files and deployment scripts.
- Avoid executing untrusted generated scripts with privileged credentials.
- Separate validation workflows from privileged deployment workflows.

## 10. Database Migration and Release Compatibility

Database migrations are high-impact deployment operations and require independent safety controls.

### 10.1 Migration Principles

- Use version-controlled migrations.
- Review schema changes before production execution.
- Test migrations against representative non-production data.
- Protect migration credentials.
- Avoid destructive schema changes during the same release that first introduces a replacement.
- Account for existing application instances and background workers.
- Define a recovery plan before high-risk migrations.

### 10.2 Expand-and-Contract Strategy

For potentially breaking schema changes, prefer a staged migration process:

1. **Expand:** Add backward-compatible schema elements.
2. **Deploy Compatible Code:** Deploy code that supports the old and new schema where necessary.
3. **Migrate Data:** Backfill or transform existing records through controlled operations.
4. **Switch Usage:** Move application reads and writes to the new representation.
5. **Verify:** Confirm that old paths are no longer required.
6. **Contract:** Remove obsolete schema elements in a later controlled release.

Not every small migration requires every stage, but destructive changes must not bypass compatibility review.

### 10.3 Migration Execution

- Define whether migrations run as a separate release job or controlled deployment step.
- Prevent concurrent migration execution.
- Ensure migrations are safe against partial failure.
- Use appropriate transaction behaviour where supported.
- Monitor long-running migrations and database load.
- Verify schema state before starting dependent application code.

The exact migration execution mechanism depends on the selected hosting and release model.

### 10.4 Database Rollback Limitations

Rolling back application code does not automatically reverse database changes.

Requirements:

- Prefer backward-compatible migrations.
- Preserve data required by the previous application version during the rollback window.
- Define compensating migrations where reversal is safe.
- Use backup restoration only under an approved recovery procedure.
- Do not automatically drop or overwrite production data during rollback.

Financial and other critical records must never be discarded merely to restore an earlier application version.

## 11. Deployment Strategy

### 11.1 General Requirements

The deployment process must:

- Deploy verified artifacts.
- Identify the target environment.
- Validate configuration and required dependencies.
- Apply approved migrations in a controlled order.
- Start or update the application.
- Verify readiness and critical health indicators.
- Support safe failure handling.
- Record the deployed revision and outcome.

### 11.2 Deployment Models

The deployment model depends on the selected hosting provider.

Possible models include:

- Managed application deployment.
- Container-based deployment.
- Platform-managed rolling deployment.
- Blue-green deployment where supported and justified.

No deployment model is mandated before the hosting environment is selected.

### 11.3 Rolling Deployment

Where supported, rolling deployment may replace application instances gradually.

Requirements:

- Maintain compatibility between overlapping application versions.
- Use readiness checks.
- Drain active connections appropriately.
- Allow graceful shutdown.
- Avoid interrupting critical background jobs.
- Preserve compatible database and API contracts during the transition.

### 11.4 Blue-Green Deployment

Blue-green deployment may be considered when the hosting platform and operational requirements justify maintaining two deployment environments.

It requires:

- Verified deployment of the inactive environment.
- Health and acceptance checks.
- Controlled traffic switching.
- A documented rollback path.
- Database compatibility across both versions.
- Consideration of background jobs and scheduled work.

It is not a mandatory first-release requirement.

### 11.5 Deployment Approval

Production deployment must be restricted to an authorized release workflow.

Possible controls include:

- Protected GitHub environments.
- Required reviewer approval.
- Restricted deployment branches or tags.
- Environment-specific workload identity.
- Audit records of release initiation and completion.

The exact approval process remains an open governance decision.

## 12. Rollback and Release Recovery

### 12.1 Rollback Triggers

A release may require rollback or corrective action when:

- Critical health checks fail.
- Application error rates materially increase.
- Core user journeys become unavailable.
- Authentication or authorization behaves incorrectly.
- Financial or transactional integrity checks fail.
- A security vulnerability is introduced.
- A release causes severe operational degradation.

Thresholds must be established in Monitoring and Observability based on actual service objectives.

### 12.2 Rollback Requirements

- Identify the last known-good release artifact.
- Restrict rollback to authorized operators or approved automation.
- Restore a compatible application version.
- Verify database and API compatibility.
- Confirm background worker compatibility.
- Validate critical user journeys.
- Record the incident and corrective action.

### 12.3 Data and Migration Recovery

Application rollback and data recovery are separate operations.

If a release has modified persistent data:

- Determine whether the data remains valid.
- Use a reviewed compensating operation where appropriate.
- Follow the Backup and Disaster Recovery procedure when restoration is necessary.
- Preserve audit records and financial integrity.
- Do not perform destructive recovery actions automatically without authorization.

### 12.4 Release Evidence

Each production release must retain enough evidence to identify:

- Source revision.
- Artifact identity.
- Deployment environment.
- Deployment initiator and approval.
- Migration version or execution record.
- Health-check outcome.
- Rollback or recovery activity, if any.

## 13. Infrastructure as Code and Configuration Delivery

Infrastructure as Code may be introduced when infrastructure provisioning and configuration need repeatability, review, and controlled change management.

Terraform is a candidate, not a mandatory selection.

Requirements:

- Keep infrastructure definitions version-controlled.
- Review changes before applying them.
- Separate environment-specific configuration and state.
- Protect state files and sensitive outputs.
- Restrict infrastructure credentials.
- Avoid committing secrets or sensitive state artifacts.
- Validate infrastructure plans before applying changes.
- Require appropriate approval for production-impacting changes.
- Maintain a documented recovery process for failed infrastructure changes.

Do not use application CI workflows as an unrestricted mechanism for changing production infrastructure.

The exact IaC tool, state backend, and execution model remain open decisions.

## 14. Supply Chain and Artifact Security

The CI/CD pipeline is part of the platform's security boundary.

Requirements:

- Use trusted and maintained build dependencies.
- Scan dependencies for known vulnerabilities.
- Review dependency updates.
- Detect accidentally committed secrets.
- Protect release artifacts against unauthorized modification.
- Restrict artifact publishing permissions.
- Preserve build and release traceability.
- Review third-party build actions and plugins.
- Use software bill of materials (SBOM) generation where required by the approved security policy or release risk.
- Define vulnerability remediation and exception procedures.

Do not treat a scanner's successful exit status as proof that software is completely secure.

Security exceptions must have an owner, justification, scope, expiry or review date, and compensating controls where appropriate.

## 15. Monitoring and Deployment Observability

The deployment workflow must integrate with the approved monitoring and observability system.

Monitor:

- CI workflow success and failure.
- Build and test duration.
- Deployment success and failure.
- Release frequency and deployment duration.
- Application startup and readiness.
- Error rates after release.
- Database migration outcomes.
- Worker and queue health after deployment.
- Infrastructure change failures.
- Rollback events.

Requirements:

- Associate deployment events with the source revision.
- Record environment and artifact identifiers.
- Notify responsible operators of critical failures.
- Avoid exposing secrets in workflow logs.
- Keep deployment audit records.
- Define post-deployment verification responsibilities.

Detailed telemetry pipelines, dashboards, SLOs, and alert thresholds belong in Monitoring and Observability.

## 16. Testing and Release Validation

Before production deployment, the release must pass the required validation for its scope.

Validation may include:

- Unit and integration tests.
- API contract checks.
- Critical browser journeys.
- Authentication and authorization tests.
- Database migration checks.
- Security and dependency checks.
- Configuration validation.
- Startup and readiness verification.
- Smoke tests against the deployed application.
- Relevant background-processing checks.
- Relevant storage and media-delivery checks.

High-risk changes may require additional manual review or targeted testing.

Production acceptance must be based on evidence, not merely a green CI indicator.

## 17. Operational Governance

The project must define ownership for:

- CI workflow maintenance.
- Build tooling and dependency updates.
- Production release authorization.
- Deployment credentials.
- Infrastructure configuration.
- Database migration review.
- Security scanning and vulnerability remediation.
- Release monitoring.
- Rollback decisions.
- Incident communication.

Emergency deployment procedures must be documented and auditable.

Emergency access must not become a permanent bypass of normal review and security controls.

## 18. Acceptance Criteria

The deployment and CI/CD design is ready for implementation review when:

- The CI platform and repository workflow are documented.
- Protected branch and review requirements are defined.
- Required quality gates are identified.
- Nx and pnpm validation covers affected projects and shared dependencies.
- Polyglot project validation is defined if Go or Python services are introduced.
- Production artifacts are traceable to source revisions.
- Environment separation is enforced.
- Secrets are not exposed through source code, logs, or artifacts.
- CI/CD identities use least-privilege access.
- Production deployment permissions are restricted.
- Database migration compatibility and recovery procedures are documented.
- Deployment health verification is defined.
- Rollback limitations and recovery responsibilities are understood.
- Infrastructure changes follow review and approval controls.
- Release events are observable and auditable.
- Critical release and recovery scenarios are tested before production acceptance.

Passing this checklist does not establish that the pipeline is implemented, production-ready, or capable of supporting a specific traffic volume.

## 19. Open Decisions

| Decision | Current position | Required evaluation |
|---|---|---|
| CI/CD provider | GitHub Actions proposed | Security, maintainability, integration, and cost |
| Branching strategy | Controlled protected-branch workflow proposed | Team workflow and release cadence |
| Merge strategy | Not selected | Traceability, history, and release requirements |
| Deployment hosting | Not selected | Hosting provider capabilities and release integration |
| Container strategy | Conditional | Hosting requirements and runtime packaging |
| Artifact registry | Not selected | Access control, retention, integrity, and cost |
| Production approval | Restricted approval required | Authorized roles and emergency policy |
| Deployment strategy | Hosting-dependent | Downtime, compatibility, rollback, and complexity |
| Infrastructure as Code | Terraform candidate | Provider support, state security, and operational ownership |
| Secret management | Approved secure mechanism required | Hosting integration and identity model |
| Migration execution | Controlled release step required | Hosting model, concurrency, and recovery |
| Release versioning | Not selected | Artifact identification and traceability |
| Quality thresholds | Required gates defined conceptually | Test coverage, scanner severity, and exception policy |

All material decisions must be recorded through the project's architecture and governance process.

## 20. Related Specifications and Scope Boundaries

| Related specification | Owns |
|---|---|
| Technology Stack | Languages, frameworks, workspace, and development tooling |
| Infrastructure | Hosting provider, environments, infrastructure topology, and governance |
| Server and Runtime | Application processes, compute, runtime, and graceful shutdown |
| Caching and Queues | Background jobs, retries, queue lifecycle, and asynchronous processing |
| Networking and CDN | DNS, edge delivery, origin access, and network security |
| Security Architecture | Threat model, access control, secrets, security verification, and incident response |
| Backup and Disaster Recovery | Backup, restore, recovery objectives, and recovery exercises |
| Monitoring and Observability | Telemetry, dashboards, SLOs, alerts, and operational visibility |
| Engineering Standards | Coding standards, testing strategy, and quality gates |

This document defines deployment and delivery responsibilities. It does not select a hosting provider, define application business rules, prescribe database schemas, or claim any production deployment has occurred.

---

**Document state:** Draft — pending technical review and explicit approval.\
**Implementation state:** Not assessed by this document.
