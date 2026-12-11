#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

BASE_DIR="/opt/TechNova"
BACKUP_DIR="/opt/TechNova_backups"

if [ ! -d "$BASE_DIR/Finance" ] || ! id finance_mgr > /dev/null 2>&1; then
    echo "Run Setup_company.sh, Setup_users.sh and permissions_setup.sh first."
    exit 1
fi

as_user() { local u=$1; shift; runuser -u "$u" -- "$@"; }

echo "Challenge 1: New employee (Marketing)"
if id new_employee > /dev/null 2>&1; then
    echo "User new_employee already exists."
else
    useradd -m -s /bin/bash -g Marketing -c "New Marketing Employee" new_employee
    echo "new_employee:technova123" | chpasswd
    chage -M 90 new_employee
    chage -d 0 new_employee
fi
id new_employee
if as_user new_employee test -r "$BASE_DIR/Marketing/marketing_plan.txt"; then
    echo "PASS: new employee can read Marketing files."
else
    echo "FAIL: new employee cannot read Marketing files."
fi
if as_user new_employee test -r "$BASE_DIR/Finance/salaries.txt"; then
    echo "FAIL: new employee can read Finance files."
else
    echo "PASS: new employee cannot read Finance files."
fi

echo ""
echo "Challenge 2: Prevent unauthorized access"
echo "Trying to read salaries.txt as mkt_specialist:"
as_user mkt_specialist cat "$BASE_DIR/Finance/salaries.txt" 2>&1 \
    || echo "-> Access denied (expected)."
echo "Trying to list the Finance directory as hr_lead:"
as_user hr_lead ls "$BASE_DIR/Finance" 2>&1 \
    || echo "-> Access denied (expected)."

echo ""
echo "Challenge 3: Locate a misplaced file and restore it"
mv "$BASE_DIR/HR/leave_policy.txt" "$BASE_DIR/Marketing/leave_policy.txt"
echo "Searching for the missing file:"
FOUND=$(find "$BASE_DIR" -type f -name "leave_policy.txt" | head -n 1)
echo "Found at: $FOUND"
mv "$FOUND" "$BASE_DIR/HR/leave_policy.txt"
chown hr_lead:HR "$BASE_DIR/HR/leave_policy.txt"
chmod 640 "$BASE_DIR/HR/leave_policy.txt"
ls -l "$BASE_DIR/HR/leave_policy.txt"
echo "File restored to HR."

echo ""
echo "Challenge 4: Backup of the Finance Department"
mkdir -p "$BACKUP_DIR"
chmod 700 "$BACKUP_DIR"
FIN="$BACKUP_DIR/finance_challenge_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$FIN" -C "$BASE_DIR" Finance && echo "Created: $FIN"
tar -tzf "$FIN"

echo ""
echo "Challenge 5: Directories using the most disk space"
du -h --max-depth=1 "$BASE_DIR" | sort -rh
echo "-- Largest directories under /var (top 5) --"
du -h --max-depth=1 /var 2>/dev/null | sort -rh | head -n 5

echo ""
echo "All practical challenges completed."
