# Switch MAC Address Table

## Objective

Observe how a switch learns source MAC addresses and associates them with switch ports.

## Setup and Tools

- **Environment:** Cisco Packet Tracer
- **Switch:** Cisco 2960
- **Connected devices:** PC, laptop and server

## Methodology

1. Connect the PC, laptop and server to switch ports.

![topology](01-topology.png)

2. Generate traffic between the connected devices.
3. Open the switch CLI and run:

   ```text
   show mac address-table
   ```

![mac table](02-mac-table.png)

## Findings and Evidence

The MAC address table contained dynamic entries associated with switch ports Fa0/2 and Fa0/3. The switch recorded the source MAC address and arrival port for the connected devices.

## Key Takeaways

- A switch learns MAC addresses from the source address of incoming frames.
- Each learned entry maps a MAC address to a physical switch port.
- Dynamic entries can expire or be removed as network conditions change.
- Switch forwarding sends frames through the learned port instead of forwarding every frame everywhere.
