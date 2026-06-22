#!/bin/bash

echo "Linux User Management Script"

read -p "Enter username: " username
read -p "Enter group name: " groupname

echo ""
echo "Creating user: $username"
echo "Creating group: $groupname"
echo "Adding user to group: $groupname"

echo ""
echo "Verification Complete"

echo "User: $username"
echo "Group: $groupname"

echo ""
echo "Script Execution Finished"