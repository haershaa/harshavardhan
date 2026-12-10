# IAM and Least-Privilege Access Policy

**Owner:** Application / Cloud Security Team  
**Principle:** Deny by default; grant only the minimum permissions required.

## Roles and permissions

| Identity / role | Allowed actions | Prohibited |
|---|---|---|
| End user | Use application features for their account | Infrastructure, database, or secret administration |
| App workload identity | Read only named runtime secrets; connect to required database; write app logs | Create users/roles, change network rules, read unrelated secrets |
| Developer | Read source and non-production logs; deploy through approved CI/CD | Read production secret values; directly change production database/network |
| CI/CD identity | Deploy approved artifacts to the target service | Broad administrator access; retrieve unrelated secrets |
| Database operator | Approved database maintenance and backup/restore | Change public network exposure or app IAM roles |
| Security auditor | Read audit/configuration logs and security findings | Change infrastructure or read app secrets |
| Cloud administrator | Time-limited, approved break-glass administration | Routine application operations |

## Mandatory controls
- Use individual human identities; never share accounts.
- Require MFA for administrators and privileged actions.
- Prefer short-lived role/session credentials over long-lived access keys.
- Separate development, test, and production environments.
- Use resource-level permissions and role-based access control.
- Production access must be approved, time-bound, logged, and reviewed.
- CI/CD permissions must be limited to required repositories, environments, and deployment resources.
- Revoke access immediately when no longer needed.
- Review human and workload permissions at least quarterly.

## Example policy intent
- ALLOW workload identity app-runtime to read only secret prod/app/database-credentials.
- ALLOW app-runtime to connect to the production database from the application network only.
- ALLOW deployment identity app-deployer to update only the application service after approved deployment.
- DENY all other secret reads and privileged infrastructure changes by default.

This is provider-neutral policy intent, not copy-paste cloud IAM JSON. Translate it into the selected provider's IAM syntax and test it before production use.
