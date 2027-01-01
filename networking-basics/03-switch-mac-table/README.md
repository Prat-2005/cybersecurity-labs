# Switch MAC Address Table

## Goal
See which MAC addresses a switch has learned.

## Tools
Cisco Packet Tracer, Cisco 2960 switch

## Steps and observations
1. Connected a PC, a laptop and a server to the switch.

![topology](01-topology.png)

2. Ran `show mac address-table`. It listed dynamic entries on Fa0/2 and Fa0/3.

![mac table](02-mac-table.png)

## What I learned
A switch learns a MAC address from the source of incoming frames and records the port it arrived on.
