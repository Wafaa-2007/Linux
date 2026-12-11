#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

BASE_DIR="/opt/TechNova"

if [ ! -d "$BASE_DIR" ]; then
    echo "Company directory not found. Run Setup_company.sh first."
    exit 1
fi
if ! id it_admin > /dev/null 2>&1; then
    echo "Users not found. Run Setup_users.sh first."
    exit 1
fi

as_user() {
    local user=$1
    shift
    runuser -u "$user" -- "$@"
}

echo "Setting department ownership..."

chown -R it_admin:IT "$BASE_DIR/IT"
chown -R hr_lead:HR "$BASE_DIR/HR"
chown -R finance_mgr:Finance "$BASE_DIR/Finance"
chown -R mkt_specialist:Marketing "$BASE_DIR/Marketing"

echo "Setting directory permissions..."
chmod 755 "$BASE_DIR"
chmod 750 "$BASE_DIR"/IT
chmod 750 "$BASE_DIR"/HR
chmod 750 "$BASE_DIR"/Finance
chmod 750 "$BASE_DIR"/Marketing

echo "Setting file permissions..."
find "$BASE_DIR" -type f -exec chmod 640 {} \;

find "$BASE_DIR" -type f -name "*backup*" -exec chmod 440 {} \;

echo "Protecting Finance salary file..."
chgrp Finance "$BASE_DIR/Finance/salaries.txt"
chown finance_mgr:Finance "$BASE_DIR/Finance/salaries.txt"
chmod 600 "$BASE_DIR/Finance/salaries.txt"

echo "Demonstrating symbolic permissions..."
chmod o+r "$BASE_DIR/Marketing/marketing_plan.txt"
ls -l "$BASE_DIR/Marketing/marketing_plan.txt"
chmod o-r "$BASE_DIR/Marketing/marketing_plan.txt"
ls -l "$BASE_DIR/Marketing/marketing_plan.txt"

echo "Checking directory permissions..."
ls -ld "$BASE_DIR"/IT "$BASE_DIR"/HR "$BASE_DIR"/Finance "$BASE_DIR"/Marketing

echo "Checking file permissions..."
ls -l "$BASE_DIR/Finance"
ls -l "$BASE_DIR/Marketing"

echo "Testing user access..."
FAILED=0

check() {
    local expected=$1 user=$2 file=$3 desc=$4
    if as_user "$user" test -r "$file"; then actual=allow; else actual=deny; fi
    if [ "$actual" = "$expected" ]; then
        echo "PASS: $desc"
    else
        echo "FAIL: $desc"
        FAILED=1
    fi
}

check allow it_dev         "$BASE_DIR/IT/it_notes.txt"            "IT user can read IT files."
check deny  hr_lead        "$BASE_DIR/IT/it_notes.txt"            "HR user cannot access IT files."
check allow finance_mgr    "$BASE_DIR/Finance/salaries.txt"       "Finance Manager can read salaries."
check deny  it_admin       "$BASE_DIR/Finance/salaries.txt"       "IT user cannot access salary file."
check deny  mkt_specialist "$BASE_DIR/Finance/finance_records.txt" "Marketing user cannot access Finance files."
check allow hr_lead        "$BASE_DIR/HR/leave_policy.txt"        "HR user can read HR files."

if [ "$FAILED" -ne 0 ]; then
    echo "Permissions Setup finished WITH FAILED TESTS."
    exit 1
fi
echo "Permissions Setup Completed Successfully."
