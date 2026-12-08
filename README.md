# Northstar Technologies: IT Support Operations

## Overview

**Northstar Technologies: IT Support Operations** is a collection of hands-on IT support and troubleshooting simulations designed to help students develop the diagnostic habits, technical skills, and professional communication expected of an entry-level IT support technician.

Students take the role of Northstar Technologies support technicians. Each mission begins with a service ticket describing a user or system problem. Students investigate the symptoms, examine evidence, identify the root cause, apply an appropriate repair, verify the result, and document their work in a professional technician report.

The missions are designed to build on one another. Early scenarios focus on individual workstation problems and foundational troubleshooting. Later scenarios expand into network services and connectivity. The series culminates in a multi-problem environment where students must prioritize, investigate, repair, and document several interconnected issues.

**The central rule of Northstar support: diagnose before you repair.** A successful technician does not simply try commands until something works. They gather evidence, form a theory, test it, make a controlled change, and verify the outcome.

---

## The Northstar Environment

Northstar Technologies is a fictional organization with a small but growing business network. Its environment includes:

- An **Accounting department** and a **Sales department**
- Windows and Linux workstations
- Shared folders and user accounts
- Network printers
- A file server and other shared network resources
- A server room containing essential network and infrastructure services
- A history of incomplete troubleshooting notes and unresolved issues left by previous technicians

The environment is intended to feel like a real small-business support operation. Missions may revisit familiar devices, users, departments, and services. A problem discovered in one mission may provide context for a later scenario or the final capstone.

All simulations should be designed so students can safely investigate and repair the intended problem without accidentally changing the host computer or the VM's real network configuration. Where practical, configuration and evidence are represented by mission files rather than changes to live system services.

---

## Getting Started

Each mission is intended to follow a consistent workflow:

1. Download the mission setup script.
2. Make the script executable.
3. Run the setup script.
4. Read the service ticket and scenario information.
5. Inspect the available evidence, configuration files, logs, and clues.
6. Troubleshoot the reported problem using appropriate tools and commands.
7. Make the required repair.
8. Run the mission's verification script.
9. Complete the Universal Technician Report in Google Docs.
10. Submit the report and any additional items specified by the instructor.

Each mission's own instruction page will explain its setup process, workspace, objectives, and completion requirements. Missions may include progressive hints for students who need help getting started.

### Standard Mission Files

A typical mission release may contain:

| File | Purpose |
|---|---|
| `setup_missionXX.sh` | Installs the mission workspace and creates its scenario files on the VM |
| `check_missionXX.sh` | Verifies whether the mission's required repair has been completed |
| `MissionXX.md` | Detailed mission instructions and setup guide |
| `STUDENT_HANDOUT.txt` | Student-facing scenario, objectives, and submission expectations |
| `UNIVERSAL_TECHNICIAN_REPORT_TEMPLATE.txt` | Reusable report template for the student's Google Doc |

The setup script is responsible for creating the mission workspace, evidence, clues, progressive hints, reset utility, and the mission-specific checker on the VM. The checker is intended to verify the required outcome, not to replace the student's investigation or report.

Students complete their report in **Google Docs** using the universal technician report template. They do not submit a Markdown report file.

---

## Available Missions

The series is organized into two broad groups: workstation and hardware support, followed by network troubleshooting. The mission order is designed to build skills progressively.

### Workstation and Hardware Support

#### 🖥️ Mission 01: The Misconfigured Workstation

A workstation in the Accounting department cannot access company resources. Students investigate a simulated network configuration, compare the workstation's settings with the documented network, identify the incorrect address, and restore the intended configuration.

**Primary skills:** IPv4 configuration, subnet masks, default gateways, DNS settings, network comparison, and methodical troubleshooting.

**Mission instructions:** [The Misconfigured Workstation](https://github.com/dahays/IT-Support-Operations/blob/main/setup_mission01.sh)

**Status:** Initial mission developed.

---

#### 📁 Mission 02: The Missing Files

An employee can no longer access a shared company folder. The folder and its contents are present, but access is denied. Students investigate user accounts, groups, ownership, and file or directory permissions to determine why the employee cannot reach the required files.

**Primary skills:** User and group accounts, file ownership, permissions, shared-folder access, and access-control troubleshooting.

**Mission instructions:** Planned.

---

#### 🐢 Mission 03: The Computer That Won't Cooperate

A workstation has become slow and intermittently freezes during normal work. Students investigate running processes and system resource usage to identify what is consuming system resources and determine the cause of the poor performance.

**Primary skills:** Process inspection, CPU and memory utilization, resource management, and performance troubleshooting.

**Mission instructions:** Planned.

---

#### 🖨️ Mission 04: The Disappearing Printer

Employees report that a network printer is online but nobody can successfully print to it. Students investigate the printer's availability, related services, logs, and connectivity to determine where the print process is failing.

**Primary skills:** Printer troubleshooting, print services, service status, logs, and connectivity checks.

**Mission instructions:** Planned.

---

#### 💾 Mission 05: No Room for One More File

A user receives disk-full errors and cannot save additional work. Students inspect storage utilization and filesystem information to locate the space problem and determine what is consuming the available capacity.

**Primary skills:** Filesystem inspection, disk usage, storage utilization, and safe storage troubleshooting.

**Mission instructions:** Planned.

---

#### 🔄 Mission 06: The Mystery Reboot

A workstation unexpectedly restarts during the night. Students examine system logs, scheduled tasks, and startup or configuration settings to determine what is triggering the restart.

**Primary skills:** Log analysis, scheduled tasks, startup configuration, and event investigation.

**Mission instructions:** Planned.

---

#### 🧠 Mission 07: The Missing Memory

A workstation appears to have less usable memory than expected. Students investigate the installed hardware and compare what the system detects with what is available to the operating system. They must determine whether the discrepancy is related to hardware inventory, firmware settings, or operating-system detection.

**Primary skills:** RAM inventory, hardware identification, `lshw`, `dmidecode`, BIOS/UEFI settings, and hardware-versus-OS diagnosis.

**Mission instructions:** Planned.

---

#### 🗄️ Mission 08: The Failing Drive

Users report corrupted files and unusually slow access to data. Students investigate storage devices, filesystems, mount points, and system messages to determine whether the problem is related to the drive or the filesystem.

**Primary skills:** Drive and filesystem inspection, mount points, `dmesg`, storage diagnostics, and evidence-based hardware troubleshooting.

**Mission instructions:** Planned.

---

#### 🌡️ Mission 09: The Overheated Workstation

A workstation shuts down or becomes unstable under heavy workloads. Students investigate system temperatures, cooling-related symptoms, CPU activity, and logs to determine why the machine cannot remain stable under load.

**Primary skills:** Thermal management, cooling systems, CPU monitoring, temperature investigation, and log analysis.

**Mission instructions:** Planned.

---

#### ⚙️ Mission 10: The Forgotten Settings

A workstation repeatedly loses its clock or firmware settings, and its boot configuration may no longer be reliable. Students investigate the relationship between firmware settings, the CMOS battery, BIOS/UEFI configuration, and the boot process.

**Primary skills:** CMOS battery symptoms, BIOS/UEFI settings, system clock, boot configuration, and firmware troubleshooting.

**Mission instructions:** Planned.

---

### Network Troubleshooting

The networking missions move beyond a single workstation's configuration and introduce the services and physical infrastructure that allow devices to communicate. Students should build on the diagnostic process established in Mission 01: identify what works, isolate what fails, and avoid confusing a symptom with its root cause.

#### 🌐 Mission 11: The Wrong Address

A device has an incorrect IPv4 address or subnet configuration and cannot communicate properly with the intended network. Students inspect the addressing information and determine how the incorrect settings affect local network communication.

**Primary skills:** IPv4 addressing, subnetting, subnet masks, and identifying incorrect network configuration.

**Mission instructions:** Planned.

---

#### 🚪 Mission 12: The Silent Gateway

A workstation can communicate locally but cannot reach networks beyond its own subnet. Students investigate the default gateway and routing path to determine why traffic cannot leave the local network.

**Primary skills:** Default gateways, routing fundamentals, route inspection, and connectivity troubleshooting.

**Mission instructions:** Planned.

---

#### 📛 Mission 13: The DNS Blackout

Users can reach a resource by IP address but cannot access it by its hostname. Students investigate name resolution and distinguish a DNS problem from a broader network connectivity failure.

**Primary skills:** DNS, hostname resolution, IP-versus-name testing, and isolating name-resolution failures.

**Mission instructions:** Planned.

---

#### 📡 Mission 14: The Forgotten DHCP

Workstations are failing to obtain usable network configuration automatically. Students investigate DHCP behavior and determine why devices are not receiving the expected addressing information.

**Primary skills:** DHCP, address assignment, leases, scope concepts, and automatic network configuration.

**Mission instructions:** Planned.

---

#### 🔌 Mission 15: The Cable Mystery

A device cannot establish a physical network connection. Students investigate link status and physical connectivity clues to determine whether the failure is caused by the cable, port, or another part of the connection path.

**Primary skills:** Physical-layer troubleshooting, link status, cables, ports, and systematic connectivity checks.

**Mission instructions:** Planned.

---

#### 🚦 Mission 16: The Network Bottleneck

Users report that network access is unusually slow or unreliable. Students investigate latency, packet loss, and throughput to determine whether the issue is related to congestion or another network performance problem.

**Primary skills:** Latency, packet loss, throughput, performance testing, and network bottleneck investigation.

**Mission instructions:** Planned.

---

## 🏢 Unit 10: Northstar IT Disaster

The final capstone brings the Northstar environment together. Multiple problems affect different users, workstations, and shared resources. Some symptoms may be connected, while others may be unrelated. Students must work as an IT support team rather than simply solve one isolated ticket at a time.

The capstone is designed to require students to:

- Review multiple service requests and determine business impact.
- Prioritize problems based on urgency and operational importance.
- Gather evidence before making changes.
- Distinguish root causes from downstream symptoms.
- Troubleshoot interconnected workstation, hardware, and network issues.
- Apply repairs carefully and verify each result.
- Maintain clear documentation and communicate the status of each issue.
- Complete a professional technician closeout.

**Capstone instructions:** Planned.

---

## 🧰 Universal Technician Report

Every mission uses the same reusable technician report structure. Students create and submit a **Google Doc** based on `UNIVERSAL_TECHNICIAN_REPORT_TEMPLATE.txt`.

The report provides a consistent format for documenting:

1. Mission Information
2. Customer / User Issue
3. Investigation and Evidence
4. Root Cause Analysis
5. Actions Taken / Repair
6. Verification and Results
7. Prevention / Recommendations
8. Reflection and Professional Practice
9. Technician Closeout

The report should explain not only what the student changed, but why the change was appropriate and how the student verified that the issue was resolved.

---

## 🛠️ General Troubleshooting Expectations

Northstar technicians are expected to follow a professional troubleshooting process:

1. **Identify the problem.** Understand the reported symptoms and the affected user or system.
2. **Gather information.** Review tickets, notes, logs, configuration files, and other available evidence.
3. **Establish a theory.** Identify a likely cause based on the evidence.
4. **Test the theory.** Use appropriate diagnostic commands or tools.
5. **Plan and perform the repair.** Make only the changes needed to address the identified cause.
6. **Verify functionality.** Confirm that the original problem is resolved and that the repair did not create another issue.
7. **Document the work.** Record the evidence, root cause, repair, and verification results.

Students should not make random changes, skip directly to a hint, or treat a successful checker result as a substitute for understanding the problem. The checker confirms the required end state; the technician report demonstrates the troubleshooting process.

---

## 📚 Development Roadmap

This document is the working series reference for planning and developing the Northstar missions. Mission descriptions establish the intended scenarios and learning objectives; they do not necessarily indicate that every mission is already built or ready for student use.

Current development status:

- **Mission 01:** Initial mission developed.
- **Missions 02–16:** Planned.
- **Northstar IT Disaster capstone:** Planned.

As missions are developed, their detailed instruction pages, student handouts, setup scripts, verification scripts, and supporting files will be added to the series. Mission names and learning objectives should remain consistent across those materials unless the series plan is deliberately revised.

---

*Northstar Technologies: Every ticket has a story. Every repair needs evidence.*
