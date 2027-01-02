[← Portfolio](../README.md)

# Hardware & service inventory

My lab is organized around small-form-factor infrastructure, self-hosted applications and network services. The inventory combines historical projects with current, read-only Proxmox observations from January 2, 2027.

## Infrastructure & networking

| System | Platform / hardware | Function |
|:--|:--|:--|
| Virtualization host | NUCbox G9 · Intel N150 · Proxmox VE 9.2.3 | KVM, LXC and lab administration |
| Host storage | 3 × 1 TB-class NVMe SSDs | Proxmox boot, LVM-thin and guest data disks |
| NAS virtual machine | KVM/QEMU · 4 vCPU · 4 GiB RAM | OpenMediaVault and mapped data storage |
| Linux container | Unprivileged Debian LXC · 2 vCPU · 2 GiB RAM | Separate background service |
| Network-attached storage | OpenMediaVault · NVMe storage · SMB | Shared storage and file access |
| Application environment | Docker | Self-hosted applications |
| Network services | Raspberry Pi · Pi-hole | DNS filtering |
| Private connectivity | Tailscale | Remote access across devices |

## Self-hosted services

Homarr board inspected January 1, 2027; its seven configured entries are reflected below. The dashboard does not establish the runtime or health of every container.

| Service | Function |
|:--|:--|
| Homarr | Central home lab service dashboard |
| Immich | Photo and video management |
| Plex | Media streaming |
| Calibre | E-book management |
| Kavita | Self-hosted reading library |
| File Browser | Web-based file access |
| qBittorrent | BitTorrent client |
| OpenMediaVault | NAS administration |
| SMB | File sharing |

## Previous hardware and compute projects

| System | Configuration | Function |
|:--|:--|:--|
| Local AI workstation | Ryzen AI Max+ 395 · 128 GB unified memory | Model serving with Open WebUI, Lemonade Server and OpenCode |
| External GPU lab | NVIDIA CMP 170HX (64 GB configuration) · Minisforum DEG1 | GPU inference using llama.cpp; driver and cooling troubleshooting |
| Drive-processing station | NUCbox · Ubuntu · NVMe drives | Batch processing, SMART/NVMe health checks and Bash automation |
| Remote Linux worker experiment | Windows · WSL2 Ubuntu · OpenSSH · Tailscale | Layered connectivity and service troubleshooting |
| Cloud practice environment | Personal Azure subscription | VMs, SSH, users/groups and RBAC fundamentals |
| Cooling engineering | GMKtec NucBox G9 · r014 one-piece fan housing | CAD iteration, fit checks and installed prototype |

See [virtualization and storage](../projects/01-virtualization-storage.md), [local inference](../projects/02-local-ai.md), [network services](../projects/03-network-services.md), and [drive processing](../projects/04-drive-processing.md) for case studies.

*The physical host and guest allocations were verified in Proxmox; service-level runtime and NAS usable capacity are not implied. Private network and device identifiers are omitted.*
