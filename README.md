# TechNova Solutions - Linux Administration Project

## Team Members
- Seif Ayman Ahmed
- Abdelrahman Samir Abdelrahman
- Suhaila Muhammed Hassan
- Wafaa Farahat Elshiekh
- Nada Khaled Abdelhay

Borg El Arab Technological University - Information Technology Department - Second Level
Course: Linux - Instructor: Dr. Eman Shawky

This project configures and manages the Ubuntu working environment of the fictional company
**TechNova Solutions** (users, groups, directories, permissions, search, backup and monitoring)
using Linux commands and Bash scripts.

## Project Structure

| File | Purpose | Requirement |
|------|---------|-------------|
| `Setup_users.sh` | Creates department groups and employee accounts | A |
| `Setup_company.sh` | Creates department directories and files, copy/move/rename/delete | B |
| `permissions_setup.sh` | chmod / chown / chgrp and permission tests per account | C |
| `search_and_backup.sh` | find, grep, compressed backups (full + Finance) | D |
| `system_monitoring.sh` | System info, users, processes, memory, disk usage | E |
| `practical_challenges.sh` | The 5 practical scenarios of the project | Section 3 |
| `setup_all.sh` | **Bonus** - runs everything in the correct order | Bonus |
| `cleanup.sh` | Removes users, groups and folders to start again | - |
| `COMMANDS.md` | Every command used with its purpose | Deliverable |
| `REPORT.md` | Short report of the completed tasks and results | Deliverable |
| `screenshots/` | Screenshots of implementation and testing | Deliverable |
| `permissions_access_control/` | Notes on the permissions model | C |

## Environment

- Ubuntu Linux (VirtualBox / physical / Codespaces), Bash, `tar`, root or `sudo` access.

## How to Run

    git clone https://github.com/Wafaa-2007/Linux.git
    cd Linux
    chmod +x *.sh

Everything at once (bonus automation script):

    sudo ./setup_all.sh

Or step by step (order matters):

    sudo ./Setup_users.sh
    sudo ./Setup_company.sh
    sudo ./permissions_setup.sh
    sudo ./search_and_backup.sh
    ./system_monitoring.sh
    sudo ./practical_challenges.sh

To reset and run again from scratch: `sudo ./cleanup.sh`

## Employees and Groups

| User | Group | Role |
|------|-------|------|
| it_admin | IT | IT Administrator |
| it_dev | IT | IT Developer |
| hr_lead | HR | HR Team Lead |
| finance_mgr | Finance | Finance Manager |
| mkt_specialist | Marketing | Marketing Specialist |
| new_employee | Marketing | Created in the practical challenges |

Default password: `technova123` (training environment only; expires every 90 days, and
`new_employee` must change it at first login).

## Access Model

- Each department folder `/opt/TechNova/<Dept>` is owned by its lead with group = the department, mode `750`.
- Files are `640`; backup copies are `440`; `Finance/salaries.txt` is `600` (Finance Manager only).
- Backups are stored in `/opt/TechNova_backups` (mode `700`, root only).
