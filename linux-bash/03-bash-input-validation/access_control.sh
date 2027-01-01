#!/bin/bash

read -p "Enter username: " username

if [ -z "$username" ]; then
   echo "Error: Username cannot be empty"
   exit 1
fi

read -sp "Enter password: " password

if [ "$username" = "admin" ] && [ "$password" = "linux123" ]; then
   echo -e "Authentication successful!\nWelcome, Administrator"
elif [ "$username" = "guest" ]; then
   echo "Guest access is restricted"
else
   echo "Incorrect username or password"
fi

