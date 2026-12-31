[← Portfolio](../README.md)

# 07 / Azure infrastructure fundamentals

**Status:** Personal learning lab · **Certification:** Microsoft Certified: Azure Fundamentals (AZ-900)

I used a personal Azure subscription to practice cloud infrastructure fundamentals while learning from Microsoft documentation and technical courses. This complements my on-premises virtualization and Linux work: physical infrastructure supports the same compute, access, storage and network dependencies encountered by cloud workloads.

## Hands-on areas

| Area | Practice |
|:--|:--|
| Compute | Azure virtual machines; basic deployment and management |
| Linux connectivity | SSH access to virtual machines |
| Identity | Users and groups |
| Authorization | Role-based access control (RBAC) and least-privilege concepts |
| Storage | Storage types and redundancy concepts |

I also have professional experience with Entra ID sign-in logs, Intune and device enrollment, separate from this personal lab. These are not presented as evidence of building a production Azure environment.

## Operational relevance

- Understand the distinction between a running VM, its network path, its identity configuration and the applications it supports.
- Troubleshoot authentication separately from authorization and transport connectivity.
- Recognize how appropriate resource allocation and redundancy affect service availability.
- Keep lab subscription IDs, resource names, live endpoints and access permissions private.

## Next practice

Build a small temporary Linux VM with a constrained access policy, validate SSH and role assignment, document the topology and teardown, and capture sanitized screenshots. This is a future documentation exercise rather than a claimed completed deployment.

[Local virtualization and storage lab](01-virtualization-storage.md) · [Network services and remote-access troubleshooting](03-network-services.md)
