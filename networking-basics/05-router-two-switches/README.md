# Router with Two Switches

## Objective

Build two separate LANs, connect each LAN to a switch, and join the networks through a router.

## Setup and Tools

- **Environment:** Cisco Packet Tracer
- **Router:** Cisco 1941
- **Switches:** Cisco 2960
- **Network 1:** `192.168.1.0/24`
- **Network 2:** `10.0.0.0/8`

## Methodology

1. Build Network 1 with three PCs and Network 2 with three laptops.
2. Place one switch in each network.
3. Configure a router interface for each network.
4. Set IP addresses and matching default gateways on end devices.
5. Inspect ARP entries on selected devices.
6. Ping hosts in both networks and verify the replies.
7. On the router, run `show ip arp` and `show ip interface brief` to review learned address mappings and interface status.

![topology](01-topology.png)

PC-A and Laptop-C demonstrated ARP behavior on their local network segments.

![pc a arp](02-pc-a-arp.png)
![laptop c arp](03-laptop-c-arp.png)

Ping tests confirmed communication with hosts in both network ranges.

![ping network 1](04-ping-network-1.png)
![ping network 2](05-ping-network-2.png)

The router command output provides additional evidence of learned ARP mappings and the configured LAN interfaces:

![Router ARP table](06-route-arp.png)
![Router interface brief](07-route-interface-brief.png)

## Findings and Evidence

The router ARP table contains entries on both LAN interfaces: `192.168.1.1` and `192.168.1.10` on GigabitEthernet0/0, and `10.0.0.3` and `10.0.0.10` on GigabitEthernet0/1. The interface brief shows GigabitEthernet0/0 (`192.168.1.10`) and GigabitEthernet0/1 (`10.0.0.10`) as up/up. Ping replies were received in both networks, confirming end-to-end connectivity.

## Key Takeaways

- Switches connect and forward frames between devices in the same LAN.
- Routers connect separate IP networks and forward packets between them.
- End devices use their default gateway for traffic outside their local subnet.
- Successful ping replies in both directions confirm IP addressing and gateway configuration are working.
- `show ip arp` maps learned IP addresses to MAC addresses and router interfaces; `show ip interface brief` quickly summarizes interface addresses and status.
