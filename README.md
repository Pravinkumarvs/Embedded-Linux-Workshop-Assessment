# Embedded Linux Workshop Assessment

**Student:** Pravinkumar
**Linux username:** pravinkumar
**Hostname:** pravins-laptop
**Operating system:** Ubuntu Linux
**Terminal:** Ptyxis (GNOME-compatible), Bash shell
**Project:** Five-Day Embedded Linux Workshop practical assessment

## Project description
This repository holds the practical work for the five-day embedded Linux workshop: user and group automation, package management, service management, process management and file permission auditing. Each day has its own folder with experiments, scripts, the Word record, and screenshots from the student's own machine.

## Workshop objectives
- Automate user and group creation with Bash.
- Manage packages with APT and DPKG.
- Control systemd services and check listening ports.
- Investigate and manage processes safely.
- Audit and correct file permissions, ownership and ACLs.

## Five-day overview
| Day | Topic | Folder |
|---|---|---|
| 1 | User and group management | Day-1-User-Group-Management |
| 2 | APT package management | Day-2-APT-Package-Management |
| 3 | Service management (systemctl) | Day-3-Service-Management |
| 4 | Process management | Day-4-Process-Management |
| 5 | File permissions and security auditing | Day-5-File-Permissions-Security |

## Technologies and commands
Bash, useradd/groupadd/chage/chpasswd, OpenSSL, apt/dpkg, systemctl, ss, ps/top, renice/kill, find/stat/chmod/chown/chgrp, getfacl/setfacl, umask.

## Learning outcomes
- Write and run a Bash script that creates users and groups safely and can be re-run.
- Read package metadata and file ownership with APT and DPKG.
- Separate user-level and system-level services and check their dependencies.
- Use ps, top and renice to investigate CPU and memory use.
- Find and correct insecure permissions, owners and ACLs.

## Repository navigation
- `docs/` - command reference, troubleshooting and viva notes.
- `Day-N-.../Experiments/` - experiment write-ups.
- `Day-N-.../Scripts/` - Bash scripts (for a VM or lab system only).
- `Day-N-.../Reports/` - Word practical records.
- `Day-N-.../Experiments/Experiment-X.Y/Screenshots/` - one folder per experiment; genuine terminal screenshots only.

## Safety note
Scripts that create users, install packages or change services must only be run on a VM or designated lab system.

## Screenshot structure
Every experiment has its own folder, for example `Day-1-User-Group-Management/Experiments/Experiment-1.1/Screenshots/`. Each experiment folder has a README with the commands to run and the file name to use. Screenshot folders are kept empty until the genuine screenshot is added.

## Assessment progress tracker
| Day | Experiments done | Experiments pending |
|---|---|---|
| 1 | 1.1 (groups) | 1.2 to 1.6 |
| 2 | none | 2.1 to 2.6 |
| 3 | none | 3.1 to 3.5 |
| 4 | none | 4.1 to 4.4 |
| 5 | none | 5.1 to 5.6 |

Items are marked done only when the screenshot and output are in the repository.
