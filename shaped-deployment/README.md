# Shaped Deployment — Two-Tier Web Application (AWS)

## Purpose
A handoff-ready reference deployment package for a two-tier web application. It includes Terraform infrastructure templates, backup/recovery guidance, monitoring and alerting, an operations runbook, and an architecture diagram.

## Cloud and assumptions
- Cloud: AWS
- IaC: Terraform (AWS provider)
- Region, AMI, SSH-free access, email subscription, and application bootstrap are supplied/configured by the operator.
- The sample provisions a VPC, public/private subnet tiers, an Application Load Balancer, an Auto Scaling Group of private EC2 instances, a private RDS PostgreSQL database, managed database credentials, CloudWatch alarms, and an SNS alert topic.
- The sample is a starting template, not a production certification. Review quotas, costs, compliance, CIDR overlap, application health endpoint, and provider versions before deployment.

## Repository layout
- `terraform/` — Terraform configuration and example variables
- `docs/architecture.md` — architecture and traffic flow
- `docs/backup-monitoring.md` — backup, restore, monitoring, and alert plan
- `runbooks/failure-runbook.md` — response to two likely failures
- `docs/deployment-operations.md` — deployment and handoff procedure

## Quick start
1. Install Terraform and configure AWS credentials with a least-privilege deployment identity.
2. Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars` and set the region, valid AMI ID, validated ACM certificate ARN, alert email, and unique name prefix.
3. Configure an encrypted, access-controlled remote Terraform state backend before using this beyond a disposable test environment. Do not commit state files or real tfvars.
4. From the `terraform` directory run:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

5. Confirm the SNS email subscription and test the application health endpoint.
6. Record outputs and hand over monitoring, backup, and runbook ownership.

## Important
- Never commit AWS access keys, passwords, Terraform state, or populated `terraform.tfvars`.
- The database uses AWS-managed master password handling; retrieve credentials only through authorized Secrets Manager access.
- The EC2 instances have no public IP and are intended for Systems Manager access. No inbound SSH rule is created.
- Replace the sample web bootstrap with the approved application deployment process before production.
- Review and test restore procedures regularly. A configured backup is not proven until a restore has succeeded.
