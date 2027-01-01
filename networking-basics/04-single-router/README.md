# Connecting Two Networks with a Router

## Goal
Connect two IP networks through one router and see how ARP tables fill up.

## Tools
Cisco Packet Tracer, Cisco 1941 router, 2 PCs

## Setup
| Device | IP address | Subnet mask | Default gateway |
|---|---|---|---|
| PC-P | 192.168.1.2 | 255.255.255.0 | 192.168.1.1 |
| PC-R | 15.2.2.2 | 255.0.0.0 | 15.2.2.1 |
| Router-V G0/0 | 192.168.1.1 | | |
| Router-V G0/1 | 15.2.2.1 | | |

![Topology](01-topology.png)

## Steps and observations
1. Set a static IP address and gateway on each PC.

![PC-P settings](02-pc-p-config.png)
![PC-R settings](03-pc-r-config.png)

2. Ran `show ip arp` on the router. It listed only the router's own two interfaces.

![Router ARP before](04-router-arp-before.png)

3. Ran `arp -a` on both PCs. Each had learned the MAC address of its own gateway.

![PC-P ARP](05-pc-p-arp.png)
![PC-R ARP](06-pc-r-arp.png)

4. Ran `show ip arp` again. The router now also listed both PCs.

![Router ARP after](07-router-arp-after.png)

## What I learned
ARP maps an IP address to a MAC address on the local network. A PC sending to another network asks for its gateway's MAC address, not the remote PC's.
