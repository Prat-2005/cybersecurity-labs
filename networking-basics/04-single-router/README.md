# Connecting Two Networks with a Router

## Objective

Connect two IP networks through one router and observe routing plus ARP table behavior.

## Setup and Tools

- **Environment:** Cisco Packet Tracer
- **Router:** Cisco 1941
- **Connected devices:** PC-P and PC-R

| Device | IP address | Subnet mask | Default gateway |
|---|---|---|---|
| PC-P | 192.168.1.2 | 255.255.255.0 | 192.168.1.1 |
| PC-R | 15.2.2.2 | 255.0.0.0 | 15.2.2.1 |
| Router G0/0 | 192.168.1.1 | 255.255.255.0 | - |
| Router G0/1 | 15.2.2.1 | 255.0.0.0 | - |

![Topology](01-topology.png)

## Methodology

1. Configure static IP addresses and matching gateways on both PCs.

![PC-P settings](02-pc-p-config.png)
![PC-R settings](03-pc-r-config.png)

2. Run `show ip arp` on the router before cross-network communication.

![Router ARP before](04-router-arp-before.png)

3. Run `arp -a` on each PC and verify that each learned its gateway address.

![PC-P ARP](05-pc-p-arp.png)
![PC-R ARP](06-pc-r-arp.png)

4. Generate traffic between the networks, then run `show ip arp` again.

![Router ARP after](07-router-arp-after.png)

5. Run `show interfaces` and inspect the router's GigabitEthernet interfaces.

![GigabitEthernet 0/0 interface](08-route-interfaces-1.png)
![GigabitEthernet 0/1 interface](08-route-interfaces-2.png)
![Serial interfaces](08-route-interfaces-3.png)
![Additional serial interface status](08-route-interfaces-4.png)

## Findings and Evidence

Before cross-network traffic, the router ARP table showed its configured interfaces. After communication, both PCs appeared in the router's ARP table. Each PC retained an ARP entry for its local gateway rather than the remote PC.

The `show interfaces` output reports GigabitEthernet0/0 (`192.168.1.1/24`) and GigabitEthernet0/1 (`15.2.2.1/8`) as up/up. The serial interfaces shown are administratively down; they are not used in this two-LAN topology.

## Key Takeaways

- A router interface participates in the subnet attached to that interface.
- ARP operates within a local network segment.
- A PC sends remote-network traffic to its default gateway using the gateway's MAC address.
- Routers use routing information to forward the packet from one network to the other.
- `show interfaces` helps confirm interface addressing and link/protocol status.
