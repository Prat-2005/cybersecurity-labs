# Direct PC-to-PC Connection

## Goal
Connect two PCs directly and observe ping and ARP.

## Tools
Cisco Packet Tracer

## Steps and observations
1. Connected PC-X (11.1.1.2) to PC-Y (11.1.1.3), mask 255.0.0.0.

![topology](01-topology.png)

![pc x ipconfig](02-pc-x-ipconfig.png)

![pc y ipconfig](03-pc-y-ipconfig.png)

2. Checked the ARP table with `arp -a` before communication: it was empty.

![arp empty](04-arp-empty.png)

3. Pinged each PC from the other. All replies were received.

![ping from x](05-ping-from-x.png)

![ping from y](06-ping-from-y.png)

4. Checked ARP again: each PC had learned the other's MAC address.

![pc x arp](07-pc-x-arp.png)

![pc y arp](08-pc-y-arp.png)

## What I learned
Two devices on the same network can communicate without a router. ARP finds the MAC address behind an IP address.
