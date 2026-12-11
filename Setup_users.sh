#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

USERS="it_admin it_dev hr_lead finance_mgr mkt_specialist"

echo "Starting User and Group Setup..."

echo "Creating department groups..."
groupadd -f IT
groupadd -f HR
groupadd -f Finance
groupadd -f Marketing

create_user() {
    local username=$1
    local group=$2
    local fullname=$3

    if id "$username" > /dev/null 2>&1; then
        echo "User $username already exists."
        usermod -g "$group" "$username"
    else
        useradd -m -s /bin/bash -g "$group" -c "$fullname" "$username"
        echo "$username:technova123" | chpasswd
        echo "User $username created."
    fi
}

create_user "it_admin" "IT" "IT Administrator"
create_user "it_dev" "IT" "IT Developer"
create_user "hr_lead" "HR" "HR Team Lead"
create_user "finance_mgr" "Finance" "Finance Manager"
create_user "mkt_specialist" "Marketing" "Marketing Specialist"

echo "Setting password expiry..."
for username in $USERS; do
    chage -M 90 "$username"
done

echo ""
echo "Users Information:"
for username in $USERS; do
    id "$username"
done

echo ""
echo "Department Groups:"
getent group IT
getent group HR
getent group Finance
getent group Marketing

echo "User and Group Setup Completed Successfully."
