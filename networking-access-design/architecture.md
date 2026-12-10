# Network Architecture

## Logical diagram

```mermaid
flowchart TB
    U[Internet users] -->|HTTPS 443| IGW[Internet Gateway]
    IGW --> ALB[Public Application Load Balancer]
    subgraph VPC["VPC 10.0.0.0/16"]
      subgraph PUB["Public subnets"]
        ALB
        NAT[NAT Gateway or controlled egress]
      end
      subgraph APP["Private application subnets"]
        WEB[Application instances]
      end
      subgraph DB["Isolated private database subnets"]
        DATA[(Managed database)]
      end
      ALB -->|TCP 8080 only| WEB
      WEB -->|TCP 5432 only| DATA
      WEB -->|Approved outbound updates| NAT
    end
    OPS[Administrators with MFA] --> SSM[Managed session service]
    SSM --> WEB
```

## Route table intent

| Subnet group | Routes |
|---|---|
| Public | VPC-local route; default route to Internet Gateway |
| Private application | VPC-local route; default route to NAT or controlled egress |
| Private database | VPC-local route only; no Internet Gateway or NAT default route |

## Security group matrix

| Security group | Inbound source | Protocol / port | Decision |
|---|---|---|---|
| ALB-SG | Internet | TCP 443 | Allow |
| ALB-SG | Internet | TCP 80 | Optional HTTPS redirect only |
| APP-SG | ALB-SG | TCP 8080 | Allow |
| DB-SG | APP-SG | TCP 5432 | Allow |
| APP-SG | Internet | TCP 22 / 3389 | Deny |
| DB-SG | Internet or ALB-SG | Any | Deny |

Use the actual application and database ports in production. Do not copy example ports blindly.
