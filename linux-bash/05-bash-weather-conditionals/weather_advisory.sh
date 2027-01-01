#!/bin/bash

read -p "Enter current temperature(degree/fahrenheit): " temp
read -p "Enter weather condition(sunny/rainy/stormy): " status

echo -e "\n\n------WEATHER REPORT------\n\n"

echo "Temperature: $temp"
echo "Condition: $status"

echo -e "\n"

if [ "$status" = "stormy" ]; then
  echo -e "SEVERE WEATHER ALERT!\nStay indoors and avoid unnecessary travel."
elif [ "$status" = "rainy" ]; then
  echo -e "RAIN ADVISORY!\nCarry an umbrella when going outside."
elif [ "$status" = "sunny" ]; then
  if [ "$temp" -ge 35 ]; then
    echo -e "EXTREME HEAT WARNING!\nStay hydrated and avoid prolonged sun exposure."
  elif [ "$temp" -ge 11 ] && [ "$temp" -le 34 ]; then
    echo -e "PLEASANT WEATHER!\nEnjoy the weather!"
  elif [ "$temp" -le 10 ]; then
    echo -e "COLD WEATHER WARNING!\nWear warm clothes when going outside."
  fi
else
  echo -e "ERROR: Unkown weather condition.\nPlease enter sunny, rainy, or stormy."
fi 