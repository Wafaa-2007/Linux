# Project Report - TechNova Solutions Linux Environment

**Team Members:** Seif Ayman Ahmed - Abdelrahman Samir Abdelrahman - Suhaila Muhammed Hassan - Wafaa Farahat Elshiekh - Nada Khaled Abdelhay

## Summary
We acted as the IT department of TechNova Solutions and configured an Ubuntu environment with
users, groups, department directories, permissions, search/backup tools and monitoring.
All tasks are automated by Bash scripts, and `setup_all.sh` runs the complete setup. The scripts
were tested on Ubuntu and can be re-run without errors.

## Completed Tasks and Results

**A. Users and groups.** Groups IT, HR, Finance, Marketing and five users were created, each
assigned to its department, with a 90-day password policy. Verified with `id` and `getent group`.

**B. Files and directories.** `/opt/TechNova` contains the four department folders with
departmental files. Copy, move, rename and delete were demonstrated.

**C. Permissions.** Department folders are `750`, files `640`, backups `440` and
`Finance/salaries.txt` is `600`. Ownership was set with `chown`/`chgrp`. Six access tests with
different accounts all passed (e.g. HR cannot read IT files; IT cannot read salaries).

**D. Search and backup.** `find` and `grep` located files and text. A full compressed backup and a
separate Finance backup were created in `/opt/TechNova_backups` and verified with `tar -tzf`.

**E. Monitoring.** System info, logged-in users, top processes, memory, disk space and
per-department directory usage are displayed by `system_monitoring.sh`.

## Practical Challenges
1. **New employee:** `new_employee` created in Marketing; can read Marketing, cannot read Finance.
2. **Unauthorized access:** Marketing/HR users get `Permission denied` on Finance files.
3. **Misplaced file:** `leave_policy.txt` found with `find` in Marketing and restored to HR.
4. **Finance backup:** compressed archive created and verified.
5. **Disk usage:** `du -h --max-depth=1 | sort -rh` shows the largest directories.

## Bonus
`setup_all.sh` automates the whole environment (users, groups, directories, permissions,
backups, monitoring, challenges) and stops on the first error.

## Notes
Sample output of a full run is in `screenshots/full_run_output.txt`. Add your own terminal
screenshots of each step to the `screenshots/` folder before submission.
