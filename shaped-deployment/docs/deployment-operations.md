# Deployment and Operations Handoff

## Before deployment
- Confirm AWS account, region, budget, quotas, and approved AMI.
- Confirm CIDR ranges do not overlap existing networks.
- Configure encrypted remote Terraform state with access control, versioning, and locking.
- Configure DNS and request/validate an ACM certificate for the real domain.
- Review Terraform plan with a second engineer.
- Set alert email and confirm SNS subscription.
- Replace demo web bootstrap with the actual application artifact and configure the target port and health check.

## Deploy
Run from the terraform directory:
```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Review outputs and verify the ALB, healthy targets, EC2 instances, RDS status, and SNS subscription.

## Handoff checklist
- [ ] Terraform state backend is remote, encrypted, versioned, and access controlled.
- [ ] Real TLS certificate and DNS are configured.
- [ ] Application is deployed and health check passes.
- [ ] RDS encryption, private access, automated backups, and deletion protection are confirmed.
- [ ] Monitoring and alert subscriptions are tested.
- [ ] Database restore drill has succeeded.
- [ ] On-call owners and escalation contacts are documented.
- [ ] Runbook reviewed by the operations team.
- [ ] Cost estimate and cleanup/retention policy approved.

## Rollback and cleanup
Prefer application release rollback over destroying infrastructure. Production database deletion protection is enabled. Any infrastructure destroy or database replacement requires explicit change approval, verified backups, and a documented recovery plan.
