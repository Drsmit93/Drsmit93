![Home Lab Engineering Portfolio](assets/banner.svg)

# Darrell Smith | Infrastructure & Home Lab

Computer science graduate with enterprise IT support and hardware troubleshooting experience. My home lab is where I build, operate, troubleshoot, and document the infrastructure behind the services I use, from virtualization and storage to local AI inference.

**Linux · Proxmox VE · OpenMediaVault · Docker · Networking · GPU compute · Bash automation**

## Home lab architecture

![Sanitized home lab architecture](assets/lab-topology.svg)

| Project | Highlights |
|:--|:--|
| [01 · Virtualization & NAS](projects/01-virtualization-storage.md) | NUCbox N150, Proxmox, OpenMediaVault, NVMe storage, SMB, Docker, Immich, Plex and Calibre |
| [02 · Local AI inference](projects/02-local-ai.md) | Ryzen AI Max+ 395 (128 GB), CMP 170HX (64 GB configuration), Minisforum DEG1, Qwen 3.8 Flash-Next, OpenCode, Open WebUI, Lemonade Server and llama.cpp |
| [03 · Network services](projects/03-network-services.md) | Raspberry Pi, Pi-hole DNS filtering and Tailscale private connectivity |
| [04 · Ubuntu drive-processing station](projects/04-drive-processing.md) | Dedicated NUCbox, Bash automation, four-drive workflow, target selection and per-device reporting |
| [05 · Get Off-Grid Kit](projects/05-off-grid-kit.md) | Independent offline-first software project for portable knowledge access |

## Local AI engineering

![Historical Ryzen AI and external GPU architecture](assets/inference.svg)

Qwen 3.8 Flash-Next was the primary model in my historical local inference environment. I connected OpenCode to local model endpoints, experimented with other models and serving engines, and investigated GPU driver compatibility, device selection, cooling and performance.

[Read the AI lab case study →](projects/02-local-ai.md)

## Storage hardware & automation

![NVMe drive-processing workflow](assets/drive-workflow.svg)

I used a dedicated Ubuntu NUCbox to test and run a repeatable drive-processing workflow in batches of four, processing thousands of drives in my own business. I documented the historical workflow and prepared a **read-only Bash example** that demonstrates explicit target selection and classification without performing destructive operations.

[Read the case study](projects/04-drive-processing.md) · [View Bash source](scripts/wipe-station-preview.sh)

## Engineering notebook

- [Service inventory](inventory/services.md)
- [Operational troubleshooting notes](docs/operations-notes.md)
- [Next lab experiments](docs/roadmap.md)

*Personal infrastructure and independent projects. Historical configurations are identified as such; current service placement remains subject to inventory verification. Diagrams are sanitized and do not expose credentials, live network addresses, serial numbers or employer/customer data.*
