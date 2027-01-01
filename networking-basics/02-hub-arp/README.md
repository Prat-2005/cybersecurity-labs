# Hub and ARP

## Goal
See how ARP tables change for devices connected through a hub.

## Tools
Cisco Packet Tracer

## Steps and observations
1. Connected a PC, a laptop and a server to a hub.

![topology](01-topology.png)

2. Ran `arp -a` on all three: every table was empty.

![pc arp empty](02-pc-arp-empty.png)

![laptop arp empty](03-laptop-arp-empty.png)

![server arp empty](04-server-arp-empty.png)

3. After communication between the PC and server, each had the other's entry (13.4.5.x).

![pc arp](05-pc-arp.png)

![server arp](06-server-arp.png)

4. The laptop's table stayed empty.

![laptop arp](07-laptop-arp.png)

## What I learned
A hub repeats traffic to every port, but a device that is not the target of an ARP request does not need to add an entry.
