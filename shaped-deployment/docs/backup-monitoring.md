# Backup, Recovery, Monitoring and Alerts

## Backup policy
| Component | Protection | Baseline | Validation |
|---|---|---|---|
| RDS PostgreSQL | Automated backups and point-in-time recovery | 7-day retention in sample; extend to business RPO | Perform restore to a separate instance and verify application queries |
| RDS final snapshot | Snapshot on deletion | Deletion protection enabled; final snapshot required | Confirm snapshot status and restore procedure |
| Application artifacts | Versioned source and immutable build artifacts | Store in approved artifact registry | Re-deploy a prior known-good release |
| Terraform state | Encrypted remote backend with versioning and restricted access | Enable bucket versioning, encryption, locking, and audit | Test state recovery and access controls |

Set formal Recovery Point Objective (RPO) and Recovery Time Objective (RTO) with the service owner. The values above are configuration examples, not guaranteed recovery times. Add cross-region backup copies if required by business continuity policy.

## Restore procedure
1. Declare an incident and identify the last known-good backup or point-in-time.
2. Obtain approval for the restore and select a separate recovery instance.
3. Restore the database without overwriting the live database.
4. Validate database integrity, schema version, and representative application queries.
5. Point a test application environment to the restored database and run smoke tests.
6. Obtain service-owner approval before cutover.
7. Record recovery time, recovery point, issues, and follow-up actions.

## Monitoring and alert coverage
| Signal | Example condition | Action |
|---|---|---|
| ALB 5xx errors | 10 or more in 5 minutes for 2 periods | Notify operations; inspect target health and app logs |
| RDS CPU | 80% or higher for 3 x 5-minute periods | Check slow queries, connections, and capacity |
| EC2/ASG health | Unhealthy targets or insufficient in-service capacity | Check instance status, bootstrap, and deployment |
| Disk / memory | Agent-based metric breaches agreed threshold | Investigate host pressure and scale/fix |
| Backup jobs | Failed or missed backup | Page database owner and retry under runbook |
| Secrets and IAM | Unusual secret access or privileged change | Security incident review |

The Terraform sample creates SNS email notifications for ALB 5xx and RDS CPU alarms. Add CloudWatch Agent configuration for memory/disk, log groups and retention, ALB target-health alarms, backup-job alarms, dashboards, and escalation routing before production.

## Alert handling
- Confirm SNS subscription email after deployment.
- Every alert must have an owner, severity, response target, and runbook link.
- Avoid alert fatigue: tune thresholds using baseline traffic and service objectives.
- Test notification delivery at least quarterly.
