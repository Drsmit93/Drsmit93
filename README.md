# Darrell Smith | Infrastructure & Home Lab

**Computer science graduate · Enterprise IT support · Hardware troubleshooting · Linux and infrastructure operations**

I’ve been building and working on computers for about 20 years. I use my home lab to build and troubleshoot real systems, automate repeatable workflows and document the evidence. My background includes enterprise hardware testing, OS provisioning and support for critical IT environments; the projects below are personal infrastructure and independent technical work.

## Selected technical work

| Case study | Evidence and data center-relevant skills |
|:--|:--|
| [NVMe drive-processing station](projects/04-drive-processing.md) | Thousands of NVMe drives processed for my business in batches of four; Ubuntu/Bash, device discovery, target selection, NVMe/SMART health checks and per-device reporting. [Read-only script](scripts/wipe-station-preview.sh) |
| [GPU compute & local AI inference](projects/02-local-ai.md) | Ryzen AI Max+ 395 (128 GB), NVIDIA CMP 170HX (64 GB configuration), Minisforum DEG1, local model serving, GPU/driver fault isolation, cooling and archived inference test logs. |
| [NUCbox cooling & CAD engineering](projects/06-hardware-diagnostics-and-cooling.md) | Physical cooling prototype, CAD render from saved STEP geometry, mechanical fit, ventilation and Linux hardware diagnostics. |
| [Virtualization & NAS](projects/01-virtualization-storage.md) | Proxmox VE on Intel N150, OpenMediaVault, NVMe storage, SMB and Docker services; separate system and data storage. |
| [Network services](projects/03-network-services.md) | Raspberry Pi, Pi-hole DNS filtering, Tailscale and WSL2/OpenSSH connectivity troubleshooting with actual diagnostic screenshots. |
| [Azure infrastructure fundamentals](projects/07-azure-infrastructure-practice.md) | Personal Azure subscription practice: virtual machines, SSH, users/groups and RBAC; AZ-900 certified. |

## Home lab architecture

![Sanitized home lab architecture](assets/lab-topology.svg)

[Hardware & service inventory](inventory/services.md) · [Troubleshooting and operational practices](docs/operations-notes.md)

## Storage hardware & automation

![NVMe drive-processing workflow](assets/drive-workflow.svg)

I developed and used an Ubuntu/Bash workflow on a dedicated NUCbox to process thousands of drives in a four-drive batch workflow. The documentation explains storage detection, selecting the correct devices, reporting individual outcomes and protecting the system drive. The public code sample is read-only; it demonstrates target selection without erasing data.

[Read the storage case study](projects/04-drive-processing.md) · [View Bash source](scripts/wipe-station-preview.sh)

## GPU compute & troubleshooting

![Historical Ryzen AI and external GPU architecture](assets/inference.svg)

My historical AI lab included Open WebUI, Lemonade Server and llama.cpp with Qwen 3.8 Flash-Next as the primary model and OpenCode linked to local endpoints. I investigated NVML initialization failure caused by a kernel-driver/userspace library mismatch, along with device selection and the cooling requirements of a passively cooled accelerator.

[Read the AI lab case study with hardware photos and actual inference test logs →](projects/02-local-ai.md)

## Mechanical design & cooling

<p align="center"><img src="assets/nucbox-cooling-front.jpg" width="560" alt="NUCbox cooling mount prototype"></p>

I designed and prototyped a compact NUCbox cooling mount and worked on a standardized CAD fan interface. The project includes prototype photographs, renders of actual STEP geometry, mechanical fit considerations and a Linux diagnostic checklist.

[View NUCbox cooling case study →](projects/06-hardware-diagnostics-and-cooling.md)

## Operational documentation

- [Hardware and service inventory](inventory/services.md)
- [Incident triage and troubleshooting notes](docs/operations-notes.md)
- [Next lab experiments](docs/roadmap.md)

## Independent software

[**Get Off-Grid Kit**](https://www.getoffgridkit.com) is my public-facing offline-first software product centered on practical knowledge and portable information. [Project overview](projects/05-off-grid-kit.md)

*Historical configurations are labeled. The inventory summarizes documented services rather than exposing live configuration, credentials, addresses or hardware serial numbers.*
