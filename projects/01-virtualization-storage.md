[← Portfolio](../README.md)

# 01 / NUCbox virtualization & NAS

**Status:** Operational · **Domains:** Linux, KVM, LXC, NVMe storage, networking

I built this small-form-factor server to host personal files, media and applications while keeping the hypervisor separate from guest workloads. It gives me a hands-on environment for virtualization, storage troubleshooting, resource allocation, and service administration.

![Logical architecture](../assets/lab-topology.svg)

## Live infrastructure inventory

Read-only inspection of the Proxmox administration interface on January 2, 2027 confirmed the following configuration.

| Layer | Configuration |
|:--|:--|
| Physical host | GMKtec NUCbox G9, Intel N150 (4 cores), 11.42 GiB RAM visible to the host |
| Hypervisor | Proxmox VE 9.2.3, EFI boot, one standalone node |
| Host storage | Three 1 TB-class NVMe SSDs: one Micron 3500 and two Samsung PM9A1 |
| Host storage management | Local directory storage and LVM-thin for guest disks |
| NAS virtual machine | Running KVM/QEMU VM; 4 vCPU, 4 GiB RAM, 32 GiB boot disk |
| NAS data disks | Two physical NVMe drives exposed to the VM as SCSI disks; additional 880 GiB LVM-backed virtual disk |
| Guest I/O | VirtIO SCSI controller, virtio network adapter on Linux bridge |
| Linux container | Running unprivileged Debian LXC; 2 vCPU, 2 GiB RAM, 512 MiB swap, 32 GiB-class root disk |

## Operating evidence

| Check | Observation on January 2, 2027 |
|:--|:--|
| Host and guest runtime | Over 53 days of uptime at inspection |
| Physical disk health | Three NVMe drives reported SMART PASSED; observed wear indicators 2–4% |
| Host resource allocation | Virtual machine and container configured separately; host CPU, memory, network and I/O charts available |
| Maintenance history | Successful daily package database refresh tasks visible in the recent task history |

These are point-in-time observations, not a measured availability guarantee or proof of backups. The drives total approximately 3 TB of raw physical capacity; host allocations, formatting and guest storage layers mean usable NAS capacity is not the same figure. Pooling alone is not redundancy.

## Implementation and services

- Installed Proxmox and configured local LVM-backed storage for the hypervisor and guests.
- Used physical NVMe disk mapping for the OpenMediaVault VM, rather than treating every disk as a single virtual image.
- Set up SMB for file access and used Docker Compose through OpenMediaVault to deploy and manage self-hosted applications.
- Kept a separate Debian LXC for an independent background service, using an unprivileged container and its own resource allocation.
- Configured Homarr as a single entry point for service discovery and availability checks.

Homarr was inspected January 1, 2027; seven configured entries were visible. A dashboard availability signal does not establish container-level health.

| Service | Purpose |
|:--|:--|
| OpenMediaVault | NAS administration |
| File Browser | Browser-based file access |
| Immich | Photo and video organization |
| Plex | Media streaming |
| Kavita | Reading library |
| Calibre | E-book management |
| qBittorrent | File transfer client |
| Homarr | Service dashboard |
| SMB | Network file sharing |

## Docker Compose and NAS verification

A second read-only check on January 2 confirmed six running containers across three Compose projects in OpenMediaVault. The Immich stack shows how a multi-container application depends on more than a single frontend process.

| Compose project | Containers observed running |
|:--|:--|
| Homarr | Dashboard |
| Immich | Application server, machine-learning worker, PostgreSQL 14 database, Redis 6.2 |
| Plex | Media server |

The Immich server, machine-learning worker and database also reported healthy status at inspection. The other services in the preceding table are documented configurations, not claims that they were all running in Compose. The mergerfs storage plugin and a Compose project deployed on a mergerfs-backed path were visible; pool membership, filesystem-level usable capacity and redundancy have not been independently established.

## How I approach troubleshooting

When a service is unavailable, I start at the guest and host level: verify guest status, resource pressure, storage capacity and disk health; then check network reachability, the service runtime and logs before restarting anything. This helps distinguish a service issue from a storage, network or hypervisor problem.

The key lessons from this system have been understanding which layer owns a disk, keeping guest and host storage distinct, isolating workloads, and not confusing logical storage pooling with a backup or redundancy strategy.

NAS filesystem capacity and pool membership, backup scheduling and recovery testing remain separate verification items. Credentials, network addresses, hostnames, device serials and service endpoints are intentionally omitted.

[Service inventory](../inventory/services.md) · [Operations notes](../docs/operations-notes.md) · [NUCbox cooling project](06-hardware-diagnostics-and-cooling.md)
