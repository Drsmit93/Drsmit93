# Darrell Smith

**Infrastructure support · Hardware diagnostics · Linux · Virtualization**

I've been building computers for about 20 years. Professionally, I've worked in enterprise IT support and hardware testing, including healthcare and warehouse automation environments. Outside of work, I build and maintain a home lab because I enjoy understanding how systems fit together and figuring out why they fail.

## Featured projects

- **[NVMe drive-processing station](projects/04-drive-processing.md)** — I built and used a Bash workflow on an Ubuntu NUCbox to process thousands of drives in batches of four. It records drive health and individual outcomes. [Read-only code sample](scripts/wipe-station-preview.sh)
- **[GPU compute and local AI lab](projects/02-local-ai.md)** — A Ryzen AI Max+ 395 workstation with 128 GB of memory and a CMP 170HX configured with 64 GB of GPU memory. Includes actual inference logs, hardware photos, and a documented NVIDIA driver mismatch.
- **[Virtualization and network storage](projects/01-virtualization-storage.md)** — Proxmox on an Intel N150: KVM, unprivileged Debian LXC, NVMe disk mapping, OpenMediaVault and Docker Compose. Live inventory and operational checks included.
- **[Network services and troubleshooting](projects/03-network-services.md)** — Pi-hole, Raspberry Pi, Tailscale and a real SSH connectivity investigation across Windows and WSL2.
- **[NUCbox cooling and CAD](projects/06-hardware-diagnostics-and-cooling.md)** — A physical cooling mount, original CAD geometry and a Linux hardware diagnostics checklist.
- **[Azure infrastructure practice](projects/07-azure-infrastructure-practice.md)** — Virtual machines, SSH, users and groups, Azure RBAC. Microsoft Certified: Azure Fundamentals (AZ-900).

## Home lab architecture

![Logical architecture of Proxmox, network storage, and self-hosted services](assets/lab-topology.svg)

[Hardware and service inventory](inventory/services.md) · [Incident and troubleshooting notes](docs/operations-notes.md)

## From the lab

### Storage operations

![Flowchart of target selection and per-device reporting](assets/drive-workflow.svg)

One of the most useful lessons from processing drives at scale was that a completed batch does not mean every drive succeeded. I checked individual outcomes and collected NVMe/SMART health data before and after processing. The linked code is a safe, read-only example of the decision-making logic.

[Storage workflow and health checks →](projects/04-drive-processing.md)

### GPU infrastructure

<p align="center"><img src="assets/external-gpu-dock-installed.jpg" width="380" alt="CMP 170HX on the Minisforum DEG1 dock with external power supply"></p>

I experimented with local inference using Open WebUI, Lemonade Server, llama.cpp and Qwen 3.8 Flash-Next. When NVML failed to initialize, I isolated a mismatch between the loaded NVIDIA driver and its userspace library instead of assuming the GPU itself had failed.

[Hardware, inference logs and troubleshooting →](projects/02-local-ai.md)

### Mechanical design

<p align="center"><img src="assets/nucbox-cooling-front.jpg" width="520" alt="NUCbox with low-profile cooling base"></p>

The NUCbox cooling project began with a practical problem: fitting an external fan underneath a small enclosure without sacrificing access or ventilation. The write-up includes the prototype, the reusable FAN-8010 CAD interface, and the checks I would use to validate the design.

[Prototype photos and CAD render →](projects/06-hardware-diagnostics-and-cooling.md)

## Independent software

I also built [Get Off-Grid Kit](https://www.getoffgridkit.com), an offline-first project focused on portable knowledge and practical information. [Project overview](projects/05-off-grid-kit.md)

---

[Lab roadmap](docs/roadmap.md)

*The projects on this profile are personal and independent work. Historical builds are identified in their respective case studies. Private network information and device identifiers are omitted.*
