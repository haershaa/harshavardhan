# Deployment Architecture

```mermaid
flowchart TB
  USER[Internet users] -->|HTTPS 443| ALB[Public Application Load Balancer]
  subgraph AWS["AWS VPC — 10.20.0.0/16"]
    subgraph PUB["Public subnets across two AZs"]
      ALB
      NAT[NAT Gateway]
    end
    subgraph APP["Private application subnets"]
      ASG[Auto Scaling Group - EC2 app nodes]
    end
    subgraph DB["Isolated database subnets"]
      RDS[(Multi-AZ RDS PostgreSQL)]
    end
    ALB -->|App traffic| ASG
    ASG -->|PostgreSQL 5432| RDS
    ASG -->|Controlled outbound| NAT
  end
  ASG --> CW[CloudWatch metrics and logs]
  CW --> SNS[SNS email alerts]
  RDS --> BK[AWS automated backups]
  OPS[Operations team with MFA] --> SSM[AWS Systems Manager]
  SSM --> ASG
```

## Trust boundaries and traffic
- Internet clients reach the ALB only over HTTPS 443.
- ALB forwards traffic only to healthy application targets.
- App nodes run in private subnets without public IP addresses.
- Database is private, encrypted, Multi-AZ, and accepts PostgreSQL only from the app security group.
- EC2 administration uses Systems Manager; no public SSH ingress is provisioned.
- App subnet egress uses NAT; database subnets have no default internet route.

## Production readiness notes
Before production, attach a real ACM certificate and DNS name, configure the app to listen on the target group port and health path, add WAF if required, use VPC endpoints where appropriate, review NAT availability/cost, and configure centralized logs and state backend.
