#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo:  sudo ./setup_all.sh"
    exit 1
fi

cd "$(dirname "$(readlink -f "$0")")" || exit 1

run_step() {
    echo ""
    echo "$1"
    bash "$2" || { echo "ERROR: $2 failed. Stopping."; exit 1; }
}

run_step "Step 1/6: Directories and files" Setup_company.sh
run_step "Step 2/6: Users and groups"      Setup_users.sh
run_step "Step 3/6: Permissions"           permissions_setup.sh
run_step "Step 4/6: Search and backup"     search_and_backup.sh
run_step "Step 5/6: System monitoring"     system_monitoring.sh
run_step "Step 6/6: Practical challenges"  practical_challenges.sh

echo ""
echo "TechNova environment is fully set up."
