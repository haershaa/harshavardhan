# Networking and Access Design — Two-Tier Web Application

**Project:** Secure two-tier web application network and permission model  
**Status:** Proposed design

## 1. Objective
Design a secure network where public users reach only the web entry point, while application servers and the database remain on private networks. Access is granted only when required, and secrets are stored outside application code.

## 2. Architecture
- **Public tier:** Internet-facing Application Load Balancer (ALB) in two public subnets.
- **Application tier:** Application servers in private subnets. They accept traffic only from the ALB.
- **Database tier:** Managed database in isolated private subnets. It accepts database traffic only from the application security group.
- **Administration:** Managed session service or controlled VPN with MFA; no direct public SSH/RDP.
- **Outbound access:** Private workloads use NAT or controlled egress for approved updates. Database subnets have no internet route.

## 3. Example IPv4 plan

| Network | CIDR | Purpose |
|---|---|---|
| VPC | 10.0.0.0/16 | Overall cloud network |
| Public subnet A | 10.0.1.0/24 | Load balancer, AZ A |
| Public subnet B | 10.0.2.0/24 | Load balancer, AZ B |
| Private app subnet A | 10.0.11.0/24 | App instances, AZ A |
| Private app subnet B | 10.0.12.0/24 | App instances, AZ B |
| Private DB subnet A | 10.0.21.0/24 | Database, AZ A |
| Private DB subnet B | 10.0.22.0/24 | Database, AZ B |

CIDRs are illustrative; check for overlap before deployment.

## 4. Traffic flow
1. User connects to public ALB over HTTPS (TCP 443).
2. ALB forwards approved requests to app instances over TCP 8080.
3. App instances connect to the database over PostgreSQL TCP 5432 (example).
4. Database has no public IP and no internet route.
5. Administrators use an authenticated, MFA-protected session service.

## 5. Security controls
- TLS 1.2+ for public traffic and TLS for internal/database connections where supported.
- Security groups reference other security groups instead of broad CIDRs where possible.
- Network ACLs provide an additional boundary, not a replacement for security groups.
- Enable flow logs, load-balancer logs, database audit logs, and alerts.
- Encrypt database storage and backups.
- Patch systems through a controlled deployment process.
- Use at least two availability zones.

## 6. Policy documents
- [Network security policy](policies/network-security-policy.md)
- [IAM and least-privilege policy](policies/iam-access-policy.md)
- [Secrets management policy](policies/secrets-management-policy.md)
- [Network architecture diagram](architecture.md)

## 7. Validation checklist
- [ ] ALB is the only internet-facing application component.
- [ ] App and database resources have no public IP addresses.
- [ ] App inbound traffic is allowed only from the ALB security group.
- [ ] Database inbound traffic is allowed only from the app security group.
- [ ] No public SSH/RDP rule exists.
- [ ] Database subnets have no internet route.
- [ ] Workloads retrieve secrets at runtime using scoped identities.
- [ ] Secret values are absent from Git history, logs, and build artifacts.
- [ ] Logs and alerts are enabled.

## 8. Assumptions
This is a cloud-neutral reference design. Ports and services must be adapted to the selected provider and application. It describes a design; it does not claim that infrastructure has been deployed or penetration-tested.
