# Direct PC-to-PC Connection

## Objective

Connect two PCs directly and observe successful communication and ARP table population.

## Setup and Tools

- **Environment:** Cisco Packet Tracer
- **PC-X:** `11.1.1.2`, subnet mask `255.0.0.0`
- **PC-Y:** `11.1.1.3`, subnet mask `255.0.0.0`

## Methodology

1. Connect PC-X to PC-Y and configure both PCs in the same network.

![topology](01-topology.png)
![pc x ipconfig](02-pc-x-ipconfig.png)
![pc y ipconfig](03-pc-y-ipconfig.png)

2. Run `arp -a` on both PCs before sending traffic.

![arp empty](04-arp-empty.png)

3. Ping each PC from the other and verify replies.

![ping from x](05-ping-from-x.png)
![ping from y](06-ping-from-y.png)

4. Run `arp -a` again and compare the updated entries.

![pc x arp](07-pc-x-arp.png)
![pc y arp](08-pc-y-arp.png)

## Findings and Evidence

Both PCs initially had empty ARP tables. After the ping tests, all replies were successful and each PC learned the other's MAC address.

## Key Takeaways

- Devices in the same IP subnet can communicate directly without a router.
- ARP resolves an IPv4 address to a MAC address on the local network.
- ARP entries are created after communication rather than necessarily being present at startup.
