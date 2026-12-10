# Secrets Management Policy

**Owner:** Application / Cloud Security Team

## 1. Approved storage
Credentials and sensitive configuration (database passwords, API tokens, private keys, signing keys, and certificates) must be stored in an approved managed secrets manager or key-management service.

Secrets must never be stored in:
- Source code or Git repositories
- Committed environment files
- Container images or build artifacts
- Front-end JavaScript, mobile app bundles, or browser storage
- Plain-text logs, tickets, chat messages, or documentation

## 2. Runtime access
- Applications retrieve secrets at runtime using a workload identity.
- Grant access only to the exact secret required.
- Do not bake credentials into deployment manifests or startup scripts.
- Prefer short-lived tokens and managed identity over static access keys.
- Never expose secret values in errors, telemetry, or debug output.

## 3. Rotation and incident response
- Rotate credentials on a defined schedule and immediately after suspected exposure.
- Support overlapping credentials during rotation where required.
- Revoke compromised credentials and investigate access logs.
- Record secret owner, purpose, environment, and rotation responsibility, never the secret value.

## 4. Developer workflow
- Provide local development secrets through an approved local secret store or secure environment injection.
- Keep local secret files out of Git using ignore rules.
- Commit placeholder names such as DATABASE_URL, never real values.
- If a secret is committed, treat it as compromised: revoke/rotate it, remove it from active code and history where appropriate, and notify the security owner.

## 5. Monitoring
Audit secret reads and permission changes. Alert on unusual access, unexpected identities, and repeated failures. Restrict audit-log access and retain records according to organizational policy.
