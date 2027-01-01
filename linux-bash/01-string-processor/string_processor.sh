# Basic String Operations

#!/bin/bash

read -p "Enter your username: " user

echo "Original Username: $user"
echo "Username Length: ${#user}" 
echo "First Three Characters: ${user::3}"
echo "Modified Username: ${user//_/-}"
echo "The Longest Prefix trimmed result: ${user##*_}"
echo "The Longest Suffix trimmed result: ${user%%_*}"