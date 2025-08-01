#!/bin/bash

os_version=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2 | tr -d '"')
echo "OS version: $os_version"
echo

bash_users=$(grep '/bash$' /etc/passwd | cut -d: -f1)
echo "Users with bash shell:"
for user in $bash_users; do
    echo "- $user"
done
echo

echo "Open ports:"
if command -v ss > /dev/null 2>&1; then
  ss -tuln | awk 'NR>1 {print "- " $1 ": " $5}'
elif command -v netstat > /dev/null 2>&1; then
  netstat -tuln | awk 'NR>2 {print "- " $1 ": " $4}'
else
  echo "No available command to show open ports. Please install 'ss' or 'net-tools'."
fi
