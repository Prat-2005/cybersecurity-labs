#!/bin/bash

choose=0
count=1
while [ "$choose" -ne 3 ]
do
  echo -e "====== Security Monitor ======\n"
  echo "1. Check system status"
  echo "2. Display monitoring count"
  echo "3. Exit"
  echo
  echo

  read -p "Choose an option: " choose

  if [ "$choose" -eq 1 ]; then
    echo -e "Checking security components...\n\n"

    for i in {1..5}
    do
      echo "Checking component ${i}..."
    done

    echo -e "\n"
    echo "Security checks completed."
  elif [ "$choose" -eq 2 ]; then
    echo "Menu accessed: ${count} times"
  elif [ "$choose" -eq 3 ]; then
    echo "Exiting security monitor..."
  else
    echo "Invalid option! Try Again."
  fi

  ((count++))

done