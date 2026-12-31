![Home Lab Engineering Portfolio](assets/banner.svg)

# Darrell Smith | Infrastructure & Home Lab

Computer science graduate with enterprise IT support and hardware troubleshooting experience. I build, operate and troubleshoot personal infrastructure across Linux, virtualization, storage, networking and GPU compute.

## Infrastructure projects

![Sanitized home lab architecture](assets/lab-topology.svg)

| Project | Infrastructure and operational skills |
|:--|:--|
| [Virtualization & NAS](projects/01-virtualization-storage.md) | Proxmox VE on NUCbox N150, OpenMediaVault, NVMe storage, SMB and Docker services |
| [NVMe drive-processing station](projects/04-drive-processing.md) | Ubuntu, Bash automation, target identification, error reporting and four-drive batches |
| [Local AI inference](projects/02-local-ai.md) | Ryzen AI Max+ 395 (128 GB), CMP 170HX (64 GB configuration), Minisforum DEG1, GPU drivers and local inference |
| [Network services](projects/03-network-services.md) | Raspberry Pi, Pi-hole DNS filtering and Tailscale private connectivity |
| [Hardware diagnostics & cooling](projects/06-hardware-diagnostics-and-cooling.md) | CAD-based NUCbox cooling prototype, GPU airflow, PCIe and NVMe diagnostics guide |
| [Get Off-Grid Kit](projects/05-off-grid-kit.md) | Independent offline-first software product · [Visit website](https://www.getoffgridkit.com) |

## Hardware & systems operations

![NVMe drive-processing workflow](assets/drive-workflow.svg)

I used a dedicated Ubuntu NUCbox to develop and run a repeatable drive-processing workflow in batches of four, processing thousands of drives in my own business. The documented workflow covers storage detection, target selection and per-device reporting.

[Read the case study](projects/04-drive-processing.md) · [View read-only Bash example](scripts/wipe-station-preview.sh)

## Cooling prototype & hardware diagnostics

<p align="center"><img src="assets/nucbox-cooling-front.jpg" width="560" alt="NUCbox cooling mount prototype"></p>

I designed and prototyped a compact NUCbox cooling mount and investigated airflow for a passively cooled GPU. The case study includes prototype photographs and a Linux hardware diagnostics checklist covering NVMe health, PCIe enumeration, memory, GPU telemetry and kernel logs.

[View hardware case study →](projects/06-hardware-diagnostics-and-cooling.md)

## GPU compute & troubleshooting

![Historical Ryzen AI and external GPU architecture](assets/inference.svg)

My historical AI lab included Open WebUI, Lemonade Server and llama.cpp. Qwen 3.8 Flash-Next was my primary model; I linked OpenCode to local endpoints, tested other models and serving engines, and investigated GPU driver compatibility, device selection, cooling and performance.

[Read the AI lab case study →](projects/02-local-ai.md)

## Engineering notebook

- [Hardware and service inventory](inventory/services.md)
- [Operational troubleshooting notes](docs/operations-notes.md)
- [Next lab experiments](docs/roadmap.md)

## Independent software

[**Get Off-Grid Kit**](https://www.getoffgridkit.com) is my public-facing project centered on offline access to practical knowledge and portable information.

*Personal infrastructure and independent projects. Historical builds are labeled; current inventory is a service-level overview rather than a live configuration export. Diagrams omit private network details and credentials.*
