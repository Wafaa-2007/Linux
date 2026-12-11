#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

for u in it_admin it_dev hr_lead finance_mgr mkt_specialist new_employee; do
    id "$u" > /dev/null 2>&1 && userdel -r "$u" 2>/dev/null && echo "Removed user $u"
done
for g in IT HR Finance Marketing; do
    getent group "$g" > /dev/null && groupdel "$g" 2>/dev/null && echo "Removed group $g"
done
rm -rf /opt/TechNova /opt/TechNova_backups
echo "Cleanup done."
