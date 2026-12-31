[← Portfolio](../README.md)

# 06 / Hardware diagnostics & cooling engineering

**Domains:** Physical hardware · CAD and prototyping · GPU compute · Linux diagnostics

## NUCbox cooling prototype

I designed a CAD-based external cooling mount for a compact NUCbox system. The prototype brings an axial fan to the underside of the enclosure, with a low-profile housing, ventilation grille, mounting points and cable exit. The project explores how mechanical fit, airflow and serviceability interact in space-constrained hardware.

<p align="center"><img src="../assets/nucbox-cooling-front.jpg" width="720" alt="NUCbox with low-profile cooling base"></p>

| Installed grille | Fan and housing |
|:--:|:--:|
| <img src="../assets/nucbox-cooling-grille.jpg" width="360" alt="Underside view of vented grille"> | <img src="../assets/nucbox-cooling-fan.jpg" width="360" alt="Axial fan mounted inside the prototype"> |

**Design considerations:** clearance from existing vents, fan mounting alignment, airflow opening, protection of fan blades, cable routing, and access to the original device. The photos document the prototype; measured temperature improvements are not claimed.

## External GPU cooling and fault investigation

In the historical CMP 170HX inference lab, I used an external GPU dock and explored cooling for the card's passive heatsink. A separate axial fan, airflow duct and fan controller were part of the hardware investigation.

| Passive GPU heatsink | Fan and controller assembly |
|:--:|:--:|
| <img src="../assets/gpu-passive-heatsink.jpg" width="270" alt="GPU passive heatsink"> | <img src="../assets/gpu-cooling-fan-controller.jpg" width="360" alt="External cooling fan and controller"> |

During local inference testing I encountered NVML initialization difficulty and investigated runtime performance, driver/library compatibility, GPU device selection and cooling. I treat thermal throttling as a hypothesis until temperature, clock speed and utilization are measured together under a comparable workload.

[More on the local inference environment](02-local-ai.md)

## Diagnostic checklist

This is a documented read-only triage workflow for Linux systems. These commands illustrate what to inspect; live diagnostic results from the NUCbox are not included.

| Area | Inspection | What to look for |
|:--|:--|:--|
| CPU and RAM | lscpu; free -h; uptime | Resource pressure; expected installed memory |
| Storage discovery | lsblk -o NAME,SIZE,TYPE,FSTYPE | Expected devices and boot/data separation |
| Drive health | smartctl -H -A /dev/nvme0 or nvme smart-log /dev/nvme0 | Controller warnings, temperature, media errors and endurance |
| PCIe enumeration | lspci -nnk; lspci -vv | Device visibility, kernel driver, negotiated link speed/width |
| GPU status | nvidia-smi | Driver visibility, memory, temperature, clocks and power |
| Kernel logs | journalctl -k -b | PCIe, NVMe, device reset and hardware errors |
| Virtualization | qm list; pct list; pvesm status | Guest state and storage availability |
| Network | ip -br link; getent hosts HOSTNAME | Link status and DNS resolution |

Run checks only on authorized equipment. Inspect actual device paths first; do not run erase commands, load tests, firmware changes or disruptive memory tests on active storage. A complete RAM test requires a maintenance window. Keep raw logs private and publish only sanitized summaries.

**Evidence standard:** prototype photographs, explicit observations, and reproducible diagnostics; no fabricated benchmarks or unverified health readings.
