# Operations Runbook — Two Likely Failures

## Failure 1: Application unavailable / ALB targets unhealthy

**Symptoms**
- Users receive 5xx errors or timeouts.
- ALB target group reports unhealthy targets.
- CloudWatch ALB 5xx alarm fires.

**Response**
1. Acknowledge the alert and record incident start time.
2. Check ALB target health and Auto Scaling Group instance status.
3. Check EC2 system status and application/service logs in CloudWatch.
4. Verify the application is listening on the configured target port and responds successfully at `/health`.
5. Check recent deployments, bootstrap logs, security-group changes, and capacity limits.
6. If a recent release caused the issue, roll back to the last known-good immutable artifact using the approved deployment pipeline.
7. If instances are unhealthy, replace them through the Auto Scaling Group after confirming the launch template and AMI are healthy.
8. Confirm targets return healthy and run an end-to-end smoke test.
9. Update incident notes and create a follow-up action to prevent recurrence.

**Do not** open SSH/RDP to the internet as a workaround. Use Systems Manager with approved identity and MFA.

## Failure 2: Database unavailable or application cannot connect

**Symptoms**
- Application reports database connection errors.
- RDS availability or CPU alarms fire.
- Database connections time out or fail authentication.

**Response**
1. Acknowledge the alert and record incident start time.
2. Check RDS instance status, events, CPU, storage, connections, and maintenance activity.
3. Confirm app-to-database network path: DB security group must allow PostgreSQL only from the app security group; database subnets must remain private.
4. Check application connection pool saturation and recent schema or configuration changes.
5. Verify the workload is retrieving the current database secret through its authorized secret reference; never paste credentials into chat, tickets, or logs.
6. If a failover is in progress, wait for RDS recovery and confirm the application reconnects using the database endpoint.
7. If data corruption or accidental deletion is suspected, stop risky writes and follow the approved point-in-time restore procedure into a separate recovery instance.
8. Validate restored data with the database owner before any cutover.
9. Confirm application health, document recovery point/time, and close the incident only after service-owner approval.

**Escalate** suspected credential exposure or unauthorized database access to the security incident process immediately.

## After every incident
- Preserve relevant logs and timestamps.
- Record impact, root cause, actions, RTO/RPO achieved, and customer communication.
- Assign corrective actions with owners and due dates.
