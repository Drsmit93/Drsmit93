[← Portfolio](../README.md)

# Infrastructure operations notebook

A repeatable approach to fault isolation, evidence collection and change validation. These notes use documented independent lab examples and distinguish observations from verification steps I would use during future troubleshooting.

## Incident-style case 01: GPU management interface failure

**Environment:** Linux (CachyOS), NVIDIA CMP 170HX via Minisforum DEG1, llama.cpp local inference.

| Field | Evidence |
|:--|:--|
| Symptom | Model-serving slowdown and failure to initialize NVML. |
| Observed error | Failed to initialize NVML: Driver/library version mismatch |
| Loaded NVIDIA driver | 615.71.09 |
| NVML userspace library | 615.78 |
| Fault domain | Driver/library compatibility, distinct from a physical GPU failure. |
| Prior known-good state | The accelerator had previously been detected with 65,536 MiB of reported memory and a local inference endpoint had been tested. |

**Triage:** Establish device detection, loaded kernel-module version and installed userspace library version before replacing drivers or treating the card as defective. Compare inference workloads and telemetry separately; a slowdown alone is not evidence of thermal throttling.

**Verification checklist:** Matching driver and library; successful GPU management query; correct serving-engine device selection; and reproducible inference under a consistent workload. The mismatch was identified in the historical investigation; a fully verified recovery is not claimed here.

[GPU hardware, cooling and inference case study](../projects/02-local-ai.md)

## Incident-style case 02: storage processing controls

**Environment:** Dedicated Ubuntu NUCbox used for independent NVMe drive processing.

- **Operational challenge:** Processing thousands of drives without repeating manual target identification for every device.
- **Approach:** Bash automation, four-drive batches, explicit attention to boot-device protection, target identification and reporting individual outcomes.
- **Outcome:** A repeatable workflow used for thousands of drives. The public adaptation focuses on read-only inspection and refuses unsafe target selections; it deliberately omits destructive erasure commands.
- **Verification:** Confirm intended target devices, review individual results and report failures rather than assuming all drives succeeded because the batch completed.

[Storage case study](../projects/04-drive-processing.md) · [Read-only Bash example](../scripts/wipe-station-preview.sh)

## Troubleshooting sequence

| Layer | Establish before changes | Example evidence |
|:--|:--|:--|
| Physical | Power, cables, cooling, component seating | Visible device and airflow condition |
| Storage | Expected disks, boot/data separation, mounts and health | lsblk; SMART/NVMe health; storage status |
| Compute | CPU, memory and PCIe enumeration | lscpu; free; lspci |
| Virtualization | Guest state and host dependencies | qm list; pct list; pvesm status |
| Runtime | Container or service state and logs | Docker status; service logs |
| Network | Link, DNS, connectivity and intended access path | ip link; getent hosts; service reachability |
| Validation | Verify restoration and document results | Known-good workload, reproducible checks |

[Full hardware diagnostics checklist](../projects/06-hardware-diagnostics-and-cooling.md)

## Change discipline

Before any disruptive work, identify affected services, confirm backups and recovery options, and plan the validation criteria. Preserve the original state and avoid unnecessary changes. After a fix, verify each impacted dependency and capture a sanitized result. Record unresolved symptoms rather than declaring success prematurely.

No live IP addresses, credentials, network keys, hardware serial numbers, employer/customer data or raw logs are included in this portfolio.
