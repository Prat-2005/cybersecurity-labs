# Hub and ARP

## Objective

Observe how a hub forwards traffic and how ARP tables change on devices connected to the same network segment.

## Setup and Tools

- **Environment:** Cisco Packet Tracer
- **Network devices:** One hub
- **Connected devices:** PC, laptop and server

## Methodology

1. Connect the PC, laptop and server to the hub.

![topology](01-topology.png)

2. Run `arp -a` on all three devices before communication.

![pc arp empty](02-pc-arp-empty.png)
![laptop arp empty](03-laptop-arp-empty.png)
![server arp empty](04-server-arp-empty.png)

3. Generate communication between the PC and server.
4. Check the ARP tables again on the PC, server and laptop.

![pc arp](05-pc-arp.png)
![server arp](06-server-arp.png)
![laptop arp](07-laptop-arp.png)

## Findings and Evidence

All three devices initially had empty ARP tables. After PC-to-server communication, the PC and server each learned the other's MAC address. The laptop's ARP table remained empty.

## Key Takeaways

- A hub forwards incoming frames to every connected port.
- A device retains MAC-address mappings mainly for hosts it communicates with directly.
- Non-target devices do not automatically gain an ARP entry for the communication pair.
- A hub does not maintain a forwarding table like a switch.
