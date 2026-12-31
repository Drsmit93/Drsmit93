[← Portfolio](../README.md)

# 06 / NUCbox cooling & CAD engineering

**Project focus:** Compact hardware cooling · Mechanical design · 3D-printable prototyping · Linux hardware diagnostics

## The problem

A small-form-factor lab server has limited space for airflow and fans. I explored an external cooling solution that could fit beneath the NUCbox while retaining the compact footprint, avoiding unnecessary obstruction of the factory vents and making the fan accessible for servicing.

<p align="center"><img src="../assets/nucbox-cooling-front.jpg" width="720" alt="NUCbox fitted with low-profile cooling base"></p>

## Prototype: physical design

- CAD-based enclosure with a low-profile fan housing and mounting points.
- Vented grille over the fan, with clearance from the original enclosure.
- Cable exit designed to keep the fan wiring away from the blades and installation area.
- Detachable cooling assembly so the original computer remains serviceable.

| Underside: installed grille | Fan inside the housing |
|:--:|:--:|
| <img src="../assets/nucbox-cooling-grille.jpg" width="360" alt="Underside view of vented grille"> | <img src="../assets/nucbox-cooling-fan.jpg" width="360" alt="Axial fan mounted inside the prototype"> |

## CAD design workflow: reusable fan interface

Beyond the physical prototype, I worked on a reusable FAN-8010 mechanical interface for compact PC cooling accessories. Instead of rebuilding the mounting geometry for every mini-PC, the design standardizes the fan interface. The device-specific shell, retention features and cable path can then be developed around that common module.

![Isometric and top views rendered from the saved FAN-8010 core STEP file](../assets/fan-8010-cad-render.png)

The image is a render of the actual archived FAN-8010 v001 common ring, not a reconstruction of the complete NUCbox housing pictured above.

| CAD parameter | Design value |
|:--|:--|
| Target axial fan | 80 × 80 × 10 mm, 5 V USB |
| Mounting core | 84 × 84 × 3 mm |
| Airflow opening | Ø76 mm |
| Mounting-hole centers | 71.5 mm square pattern |
| Printed through holes | Ø4.8 mm |
| Reference envelope | 80.6 × 80.6 × 10.4 mm |

The archived module uses one consistent origin, a reference fan envelope for clearance and an airflow keep-out body. The design package includes STEP geometry, a printable STL, CadQuery source, a FreeCAD macro and machine-readable dimensions. The mechanism and prototype photographs are shown here; production CAD source files are kept private.

## Validation and troubleshooting approach

A useful thermal comparison should hold workload, ambient temperature and measurement duration constant, record baseline values with the original setup, repeat with the cooling mount fitted, then compare temperatures, fan behavior and any performance change. Mechanical validation includes alignment, clearance, secure mounting and cable routing. The photos establish that a physical prototype exists; no measured thermal improvement is asserted without a controlled comparison.

## Linux hardware diagnostic reference

| Area | Inspection | Evidence to look for |
|:--|:--|:--|
| CPU and RAM | lscpu; free -h; uptime | Installed resources and memory pressure |
| Storage | lsblk -o NAME,SIZE,TYPE,FSTYPE | Device inventory and boot/data separation |
| NVMe health | smartctl -H -A /dev/nvme0 or nvme smart-log /dev/nvme0 | Health warnings, temperature, media errors and endurance |
| PCIe | lspci -nnk; lspci -vv | Device enumeration, driver and link characteristics |
| Kernel | journalctl -k -b | PCIe, NVMe, device-reset and hardware errors |
| Virtualization | qm list; pct list; pvesm status | Guest status and storage availability |
| Network | ip -br link; getent hosts HOSTNAME | Link status and DNS resolution |

This is a read-only diagnostic reference, not a report of live test results. Inspect actual device paths before running commands; disruptive memory tests or firmware updates require planned maintenance. Keep raw logs, serial numbers and network identifiers private.

**Related:** [Local AI GPU lab and its separate cooling investigation](02-local-ai.md)
