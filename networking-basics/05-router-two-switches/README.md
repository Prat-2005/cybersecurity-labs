# Router with Two Switches

## Goal
Build two networks, each with its own switch, joined by a router.

## Tools
Cisco Packet Tracer, Cisco 1941 router, 2960 switches

## Steps and observations
1. Built Network 1 (3 PCs, 192.168.1.x) and Network 2 (3 laptops, 10.0.0.x).

![topology](01-topology.png)

2. Ran `arp -a` on PC-A (empty, then one entry) and Laptop-C.

![pc a arp](02-pc-a-arp.png)

![laptop c arp](03-laptop-c-arp.png)

3. Pinged 192.168.1.10 and 10.0.0.10. All replies were received.

![ping network 1](04-ping-network-1.png)

![ping network 2](05-ping-network-2.png)

## What I learned
A switch connects devices within a network, and a router has an interface in each network it joins.
