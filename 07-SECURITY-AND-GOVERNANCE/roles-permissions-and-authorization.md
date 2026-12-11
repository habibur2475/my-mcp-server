# Roles, Permissions and Authorization

## Proposed model
Keep broad system roles minimal (GUEST, USER, ADMIN), then use explicit permissions, attributes, resource scope and configurable workflows. These role labels are a starting proposal, not a complete authorization system.

## Rules
- Deny by default; enforce on the server.
- Check ownership and scope on every protected resource.
- Separate platform administration from organization-level administration.
- Use least privilege and time-bounded elevated access.
- Re-evaluate access when membership, verification or status changes.
- Audit privileged actions.
- Prevent IDOR and privilege escalation.

Create stable permission IDs (e.g. job.application.review). Define who grants/revokes access, approval thresholds and periodic access reviews. Test allowed/denied, cross-tenant, revoked, expired and escalation scenarios.