# enterprise-db-identity-platform

Central identity, secrets and governance for MongoDB, PostgreSQL and Neo4j.

A fictional banking environment where employees, servers and application service accounts are in Active Directory from day one, but the databases still use local users. This project brings the database layer under central identity (LDAP and Kerberos), moves secrets to Vault, and adds observability, discovery, data masking, upgrades, DR drills, a platform UI, an AI assistant and CI/CD on top.

Sample application: **Mini Payments Service** (fictional).

## Phases

| Phase | Stages | Module | Status |
|---|---|---|---|
| 1. Foundation | 1, 2, 3 | `foundation/` | Not started |
| 2. Application | 4 | `apps/` | Not started |
| 3. Observability | 5 | `observability/` | Not started |
| 4. Discovery | 6 | `discovery/` | Not started |
| 5. Identity and access | 7, 8, 10 | `identity/` | Not started |
| 6. Data protection | 9 | `data-protection/` | Not started |
| 7. Lifecycle | 11, 12 | `lifecycle/` | Not started |
| 8. Platform and AI | 13, 14, 17 | `platform/` | Not started |
| 9. Delivery and governance | 15, 16 | `delivery/` | Not started |
| Ongoing | 18 | `docs/` | Not started |

## Versions

| Database | Start | Upgrade to |
|---|---|---|
| MongoDB Enterprise | 7.0 | 8.0 (optional 9.0) |
| PostgreSQL | 16 | 18 |
| Neo4j Enterprise | 5.26 LTS | Version supported by the Kerberos add-on |

## Lab infrastructure

- Personal laptop: development, Terraform, Git
- 1 Windows VM: AD, DNS, jump host
- 3 RHEL VMs: MongoDB, PostgreSQL and Neo4j on separate ports
- 1 RHEL VM: application server
- Temporary RHEL VMs: dev and restore target

The full stage plan is in `docs/stage-plan.docx`.

## Note

This is a personal lab project. All data is generated and all names are fictional.
