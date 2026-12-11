# Commands Used and Their Purposes

## A. User and Group Management (`Setup_users.sh`)
| Command | Purpose |
|---------|---------|
| `groupadd -f IT` (HR, Finance, Marketing) | Create a department group (`-f` = no error if it exists) |
| `useradd -m -s /bin/bash -g IT -c "IT Administrator" it_admin` | Create user with home dir (`-m`), shell, primary group (`-g`) and comment (`-c`) |
| `echo "user:technova123" \| chpasswd` | Set the user's password non-interactively |
| `usermod -g IT user` | Change the primary group of an existing user |
| `chage -M 90 user` | Password expires after 90 days |
| `chage -d 0 user` | Force a password change at first login |
| `id user` | Show UID, GID and groups of a user |
| `getent group IT` | Show a group and its members |
| `userdel -r user` / `groupdel IT` | Delete a user (with home) / a group (used in `cleanup.sh`) |

## B. File and Directory Management (`Setup_company.sh`)
| Command | Purpose |
|---------|---------|
| `mkdir -p /opt/TechNova` , `mkdir -p IT HR Finance Marketing` | Create the directory structure |
| `cat > file <<EOF ... EOF` | Create a file with content |
| `cp -f IT/it_notes.txt IT/it_notes_backup.txt` | Copy a file |
| `mv temp_file.txt Marketing/` | Move a file |
| `mv Marketing/temp_file.txt Marketing/demo_file.txt` | Rename a file |
| `rm Marketing/demo_file.txt` | Delete a file |
| `tree` / `ls -R` / `ls -lR` | Display the structure and file details |

## C. Permissions and Access Control (`permissions_setup.sh`)
| Command | Purpose |
|---------|---------|
| `chown -R it_admin:IT /opt/TechNova/IT` | Change owner and group recursively |
| `chgrp Finance Finance/salaries.txt` | Change group only |
| `chmod 750 dir` | Dir: owner rwx, group r-x, others none |
| `find ... -type f -exec chmod 640 {} \;` | Set all files to rw-r----- |
| `find ... -name "*backup*" -exec chmod 440 {} \;` | Make backup files read-only |
| `chmod 600 Finance/salaries.txt` | Only the owner can read/write |
| `chmod o+r file` / `chmod o-r file` | Symbolic mode: add/remove read for others |
| `ls -l` / `ls -ld` | Display permissions |
| `runuser -u user -- test -r file` | Test as another employee whether a file is readable |
| `runuser -u user -- cat file` | Show the real "Permission denied" message |

## D. File Searching and Backup (`search_and_backup.sh`)
| Command | Purpose |
|---------|---------|
| `find /opt/TechNova -type f -name "*.txt"` | Search files by name |
| `find ... -type f -mtime -7` | Files modified in the last 7 days |
| `grep -rn "CONFIDENTIAL" /opt/TechNova` | Search text inside files (recursive, with line numbers) |
| `grep -rni "profit" Finance` | Case-insensitive text search |
| `tar -czf backup.tar.gz -C /opt TechNova` | Create a compressed backup (c=create, z=gzip, f=file) |
| `tar -czf finance_backup.tar.gz -C /opt/TechNova Finance` | Backup of the Finance department only |
| `tar -tzf backup.tar.gz` | List the content of a backup to verify it |
| `date +%Y%m%d_%H%M%S` | Timestamp used in backup names |

## E. System Monitoring (`system_monitoring.sh`)
| Command | Purpose |
|---------|---------|
| `hostname`, `uname -a`, `uptime` | System information |
| `date` | Date and time |
| `who` | Logged-in users |
| `ps aux --sort=-%cpu \| head -n 6` | Top processes by CPU |
| `free -h` | Memory usage |
| `df -h` | Disk space per file system |
| `du -sh /opt/TechNova` | Size of the company directory |
| `du -sh /opt/TechNova/* \| sort -rh` | Size per department, largest first |

## Practical Challenges (`practical_challenges.sh`)
| Challenge | Commands |
|-----------|----------|
| New employee | `useradd`, `chpasswd`, `chage`, then permission tests with `runuser` |
| Prevent unauthorized access | `chmod 750/600`, `cat`/`ls` as another user -> Permission denied |
| Misplaced file | `find /opt/TechNova -name leave_policy.txt`, `mv`, `chown`, `chmod` |
| Finance backup | `tar -czf`, `tar -tzf` |
| Disk space | `du -h --max-depth=1 dir \| sort -rh` |

## Automation (Bonus) - `setup_all.sh`
Runs the six scripts in order with `bash script || exit`, stops at the first error.
Uses `readlink -f "$0"` + `cd` so it works from any folder, and `[ "$EUID" -ne 0 ]` to require root.
