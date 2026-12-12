# Backup and Disaster Recovery Specification

> Defines how the platform protects critical data, restores services, and validates recovery capability after data loss or infrastructure failure.

**Version:** 1.0  
**Status:** Draft  
**Approval Status:** Not Approved  
**Owner:** Platform / Infrastructure  
**Last Updated:** 2026-12-12

## 1. Purpose and Scope

This specification establishes the backup, restore, and disaster recovery requirements for the platform. It covers persistent application data, financial records, user-uploaded objects, configuration, deployment assets, and the operational procedures needed to recover them.

The design must be proportionate to the current project phase. It should begin with a dependable, testable backup process and evolve as measured availability, data-volume, and recovery requirements justify additional infrastructure.

This document defines requirements and operating principles. It does not approve a cloud provider, purchase, retention period, backup frequency, Recovery Point Objective (RPO), or Recovery Time Objective (RTO).

## 2. Core Principles

1. **Recoverability over backup appearance:** A successful backup job is not proof that the system can be restored. Recovery must be tested.
2. **Protect independent failure domains:** Where justified, keep recovery copies separate from the production account, credentials, and failure domain.
3. **Encrypt and restrict:** Protect backup data in transit and at rest; grant access only to authorized recovery identities.
4. **Prioritize critical data:** Identity, financial ledger, transaction records, and irreplaceable user data require explicit protection.
5. **Preserve consistency:** Database backups and dependent objects must be recoverable to a mutually usable state.
6. **Automate and observe:** Backup jobs, retention, integrity checks, and alerts should be automated where practical.
7. **Document recovery:** Keep runbooks actionable, version-controlled, and accessible during an outage.
8. **Avoid premature complexity:** Do not introduce multi-region replication, a second cloud provider, or specialized backup infrastructure without a documented risk, requirement, and cost justification.

## 3. Protected Assets and Recovery Priorities

| Asset | Protection requirement | Recovery considerations |
|---|---|---|
| PostgreSQL application data | Managed backups and a tested restore path | Restore consistency, schema compatibility, and point-in-time recovery where supported |
| Financial ledger and transaction records | Highest integrity priority; protected backups and independent reconciliation | Verify balanced entries, transaction references, and audit history |
| User identity and access data | Protected database backups and secure recovery credentials | Prevent account takeover and preserve authorization integrity |
| Uploaded files and media in object storage | Provider-supported versioning/retention where available; independent backup for critical objects where justified | Verify object availability, metadata, ownership, and database references |
| Application configuration | Version-controlled, reviewed configuration without secrets | Restore compatible configuration and environment settings |
| Infrastructure definitions and deployment assets | Version-controlled infrastructure and deployment configuration | Recreate environments without relying on a failed machine |
| Search indexes and caches | Rebuild from authoritative sources where feasible | These are generally derived data, not the primary source of truth |
| Logs, audit trails, and operational evidence | Retention based on security, legal, and operational needs | Preserve evidence required for investigation and reconciliation |

The owning domain must classify data by criticality, sensitivity, retention obligations, and acceptable recovery loss. The classification must inform backup frequency and retention decisions.

## 4. PostgreSQL Backup Strategy

PostgreSQL is the authoritative transactional data store in the target architecture. Its backup design must support consistent recovery.

Requirements:

- Use the selected database provider's managed backup capability when available and suitable.
- Evaluate point-in-time recovery (PITR) based on the selected provider, workload, cost, and approved RPO. Do not assume it is available until provider capability is verified.
- Maintain documented restore procedures for full database recovery and, where supported, recovery to a selected point in time.
- Encrypt backup data and restrict access to backup and restore operations.
- Monitor backup completion, failures, retention expiry, and storage capacity.
- Validate database integrity after restoration, including schema/migration state and critical constraints.
- Verify financial data with ledger-specific reconciliation checks; a database restore must not be considered successful solely because the database starts.
- Keep database credentials and backup encryption keys outside the repository and separate from ordinary application credentials.

A backup schedule must be selected only after RPO, database change volume, provider limits, and cost have been evaluated. The schedule and retention values remain open decisions.

## 5. Object Storage Backup Strategy

Cloudflare R2 is proposed as the primary object-storage service in the Infrastructure specification. This is a proposal, not an approved provider commitment.

Requirements:

- Confirm the selected provider's actual versioning, retention, deletion protection, lifecycle, and recovery capabilities before relying on them.
- Do not assume that S3-compatible APIs imply identical backup or object-versioning behaviour across providers.
- Treat object versioning or provider durability features as useful protection, not automatically as an independent backup.
- Identify critical objects that cannot be regenerated, such as user originals, purchased digital assets, and legally or financially relevant evidence.
- For critical objects, evaluate an independent copy or export strategy when the risk reduction justifies the operational and storage cost.
- Preserve object identifiers, metadata, ownership, access policy, and references needed to reconnect restored objects to application records.
- Test retrieval of sampled objects and complete recovery of selected object sets.
- Define deletion and retention behaviour so that accidental or malicious deletion does not immediately remove every recoverable copy.

The final strategy must account for object volume, egress cost, retention requirements, provider capabilities, and data residency obligations.

## 6. Backup Security

Backup systems are part of the platform's security boundary.

Mandatory controls:

- Encrypt backup data in transit and at rest using supported, appropriately managed mechanisms.
- Keep encryption keys and recovery credentials out of source control, logs, and ordinary application configuration.
- Use dedicated identities for backup and restore tasks where supported.
- Apply least privilege; routine application identities must not be able to delete or alter protected backup sets.
- Separate backup administration from ordinary production administration where practical.
- Enable deletion protection, retention lock, immutability, or equivalent controls when supported and justified by the threat model.
- Record privileged backup and restore actions in an audit trail.
- Protect backup copies against unauthorized access because they may contain complete user and financial records.
- Periodically review access grants and revoke obsolete credentials.

Emergency access must be documented and controlled. Recovery credentials must remain available to authorized responders without being exposed in the repository.

## 7. Retention and Lifecycle

Retention periods are not yet approved. They must be defined after reviewing:

- Applicable legal, regulatory, contractual, and privacy requirements in launch markets.
- Data classification and business criticality.
- Approved RPO/RTO and recovery scenarios.
- Storage, request, retrieval, and egress costs.
- Operational ability to test and manage retained copies.

The retention policy must distinguish database backups, point-in-time recovery logs, object versions, independent object copies, audit records, and temporary recovery artifacts.

Automated lifecycle rules must not delete the only usable recovery copy. Expiration and deletion policies must be tested before production use. Personal-data deletion and retention requirements must be reconciled with backup retention, including documented handling of data that remains in retained backups until expiry.

## 8. Recovery Objectives: RPO and RTO

- **RPO (Recovery Point Objective):** The maximum acceptable amount of data loss measured in time.
- **RTO (Recovery Time Objective):** The target maximum time to restore a service or capability after disruption.

No numerical RPO or RTO is approved by this document.

The project owner and technical owners must set objectives per service or data class, based on business impact, user expectations, technical feasibility, and cost. A single platform-wide value must not conceal different requirements for financial records, identity, media, and non-critical derived data.

After objectives are approved:

- Configure backup frequency and recovery mechanisms to support the RPO.
- Design and test the recovery process against the RTO.
- Measure actual recovery time and data loss during exercises.
- Record any gap between target and measured results, with an owner and remediation plan.

## 9. Disaster Recovery Scenarios

The recovery plan must address, at minimum:

1. Accidental deletion or corruption of application data.
2. Failed or invalid database migration.
3. Compromised production credentials or destructive administrative action.
4. Object-storage deletion, corruption, or provider-side service disruption.
5. Loss of an application runtime or deployment environment.
6. Cloud region, availability-zone, or provider outage, according to the selected provider's architecture and available recovery options.
7. Ransomware or malicious alteration affecting production and accessible backups.
8. Incorrect application release or configuration that makes a service unavailable.
9. Loss of access to the primary cloud account or recovery credentials.

Each scenario must identify affected assets, detection signals, decision authority, recovery source, runbook, validation steps, and communications owner.

## 10. Recovery Architecture

The intended logical recovery flow is:

```text
Production Services
      |
      +---- PostgreSQL ----> Managed Backup / PITR (if supported)
      |
      +---- Object Storage -> Versioning / Retention
      |                         |
      |                         +-> Independent Critical-Object Copy (if justified)
      |
      +---- Configuration --> Version-Controlled Infrastructure and Deployment Files

Authorized Recovery Operators
      |
      +---- Isolated Recovery Environment
                |
                +---- Restore Database and Required Objects
                +---- Validate Integrity and References
                +---- Verify Application and Critical Workflows
                +---- Approve Controlled Return to Service
```

This is a logical model, not a commitment to a specific provider topology or multi-region deployment. Recovery copies should be isolated from production failure modes to the extent justified by risk and cost.

## 11. Recovery Procedure

A production recovery runbook must include the following sequence, adapted to the incident:

1. **Declare and classify:** Confirm the incident, affected services/data, severity, and whether recovery is required.
2. **Assign authority:** Name the incident lead, technical recovery owner, security contact, and communications owner.
3. **Contain:** Prevent ongoing corruption, deletion, unauthorized access, or propagation of the failure.
4. **Select recovery point:** Choose a verified backup or recovery point that meets the approved objectives as closely as possible.
5. **Prepare isolated environment:** Restore into a controlled environment before reconnecting it to production traffic.
6. **Restore dependencies:** Restore database, required objects, configuration, and compatible application versions in a documented order.
7. **Validate integrity:** Check database constraints, object references, authentication, permissions, and financial ledger consistency.
8. **Validate workflows:** Test critical journeys such as sign-in, reading/writing essential records, and financially sensitive operations using safe test procedures.
9. **Approve cutover:** The designated authority approves controlled traffic restoration after validation.
10. **Monitor:** Observe errors, latency, queues, data consistency, and security signals after recovery.
11. **Communicate:** Provide accurate incident status to affected stakeholders through the approved communication process.
12. **Review:** Record timeline, actual RPO/RTO, data loss, root cause, and corrective actions.

Do not overwrite the only known-good recovery copy during an incident. Preserve relevant evidence and logs when security or data-integrity investigation may be required.

## 12. Monitoring and Alerting

Monitoring must cover:

- Backup job success, failure, duration, and missed schedule.
- Backup age compared with the approved RPO.
- Backup storage growth, capacity, and unexpected cost changes.
- Retention and lifecycle execution failures.
- Integrity-check and restore-test results.
- Object-copy or replication failures, where configured.
- Unauthorized access, deletion, or policy changes affecting backups.
- Availability of recovery credentials and required operational documentation.

Alerts must reach an actively monitored operational channel and identify the affected asset, failure, and required response. A green status must reflect verified job completion, not merely job initiation.

## 13. Backup and Recovery Testing

Testing is mandatory. Backup success alone is insufficient evidence of recoverability.

The test programme must include:

- Scheduled restore tests in an isolated environment.
- Database restoration and application compatibility checks.
- Object retrieval and restoration tests.
- Verification of ownership, metadata, and database-to-object references.
- Financial ledger integrity and reconciliation checks after restoration.
- Access-control and encryption-key recovery checks.
- End-to-end validation of critical application workflows.
- Measurement of actual recovery time and recoverable data point.
- Documentation of failures, corrective actions, and retest results.

Test frequency must be established according to approved RPO/RTO, system criticality, change rate, and risk. It must not be invented as a fixed value before those inputs are decided.

A test is successful only when the restored data is usable, integrity checks pass, required services operate, and measured recovery results are recorded.

## 14. Cost and Complexity Controls

- Start with provider-managed backup features where they satisfy documented requirements.
- Prefer automation and repeatable runbooks over manual backup handling.
- Avoid duplicate copies that provide no meaningful additional recovery protection.
- Evaluate independent backup storage for critical assets based on impact and cost.
- Do not implement active-active multi-region infrastructure solely to imply high availability.
- Review storage, retention, retrieval, and egress costs as data volume grows.
- Revisit the architecture when workload, contractual requirements, or risk changes materially.

Cost optimization must never silently weaken an approved recovery objective or remove the only usable backup.

## 15. Operational Responsibilities

| Responsibility | Accountable function |
|---|---|
| Define data criticality and retention needs | Product/domain owner with security and legal input |
| Configure and monitor backup jobs | Infrastructure/operations owner |
| Protect credentials and encryption keys | Security and infrastructure owners |
| Maintain database restore procedure | Database/platform owner |
| Maintain object recovery procedure | Storage/platform owner |
| Run recovery exercises | Infrastructure and relevant domain owners |
| Validate financial integrity | Finance domain owner |
| Approve production recovery and cutover | Designated incident authority |
| Track corrective actions | Incident lead and responsible owners |

Named individuals and escalation contacts must be added in the operational runbooks before production launch.

## 16. Open Decisions

The following items require explicit review and approval:

1. Selected database hosting provider and its backup/PITR capabilities.
2. Final object-storage provider and available versioning/retention controls.
3. Whether critical objects require an independent backup provider or account.
4. RPO and RTO for each critical service and data class.
5. Backup frequency and retention periods.
6. Encryption and key-management approach.
7. Backup account separation and immutability controls.
8. Recovery environment and infrastructure provisioning method.
9. Recovery-test schedule, evidence format, and responsible owners.
10. Applicable legal, privacy, data residency, and contractual retention requirements.

Until these decisions are approved, implementation must not treat proposed values or providers as final.

## 17. Acceptance Criteria

This specification can move toward approval when:

- Protected data assets and their owners are identified.
- Data criticality and recovery priorities are documented.
- Provider capabilities are verified rather than assumed.
- RPO/RTO and retention requirements are approved.
- Backup security and access controls are defined.
- Restore runbooks cover the critical recovery scenarios.
- Database and object recovery have been tested in an isolated environment.
- Financial integrity checks are included in recovery validation.
- Monitoring, alert routing, ownership, and escalation are defined.
- Recovery exercises demonstrate measured results against approved objectives.
- Open decisions are resolved or explicitly accepted as documented risks.

Production readiness requires evidence that the implemented backup and recovery process meets the approved objectives. This draft alone does not establish that readiness.

## 18. Related Specifications

- [Infrastructure](../../02-PROJECT-ARCHITECTURE/03-infrastructure.md)
- [System Architecture](../../02-PROJECT-ARCHITECTURE/01-system-architecture.md)
- [Technology Stack](../../02-PROJECT-ARCHITECTURE/02-technology-stack.md)
- [Privacy and Compliance](../../07-SECURITY-AND-ADMIN/02-privacy-and-compliance.md)
- [Financial Architecture](../../06-FINANCE-AND-ECONOMY/01-financial-architecture.md)
- [Ledger and Wallet](../../06-FINANCE-AND-ECONOMY/02-ledger-and-wallet.md)
- [Monitoring and Observability](05-monitoring-and-observability.md)

---

**Approval note:** This document is a planning specification. Numerical recovery objectives, retention periods, provider selections, and production procedures remain subject to explicit review and approval.
