# Network Security Policy

**Owner:** Application / Cloud Security Team  
**Applies to:** All network resources for this application

## Policy statements
1. Only the public load balancer may receive unsolicited inbound traffic from the internet.
2. Public application access must use HTTPS (TCP 443). HTTP (TCP 80), if enabled, may only redirect to HTTPS.
3. Application instances must reside in private subnets and accept inbound application traffic only from the load balancer security group.
4. Database instances must reside in isolated private subnets, have no public IP, and accept inbound database traffic only from the application security group.
5. Direct internet access to SSH (22), RDP (3389), database ports, and management ports is prohibited.
6. Administrative access must use an approved managed session service or controlled VPN, require MFA, and be logged.
7. Private workload egress must be limited to documented destinations. Database subnets must not have internet egress.
8. Broad inbound rules such as all ports from 0.0.0.0/0 are prohibited.
9. Network flow logs and load-balancer logs must be enabled and monitored.

## Enforcement and review
- Infrastructure changes require peer review and change approval.
- Review network rules at least quarterly and after major architecture changes.
- Remove unused rules promptly.
- Exceptions require an owner, reason, expiry date, and compensating controls.
