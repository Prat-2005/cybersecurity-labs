# Security Monitor (Simulation)

## Objective

Build a menu-driven Bash script that repeats until the user selects the exit option.

## Setup and Tools

- **Environment:** Bash
- **Platform:** LabEx
- **Script:** [security_monitor.sh](security_monitor.sh)

## Methodology

1. Make the script executable and run it:

   ```bash
   chmod +x security_monitor.sh
   ./security_monitor.sh
   ```

2. Select option `1` to run a simulated check of five security components.
3. Select option `2` to display how many times the menu has been accessed.
4. Select option `3` to exit the loop and end the script.
5. Observe how invalid menu selections are handled.

## Findings and Evidence

The system-check option simulated component checks from 1 through 5 and reported completion.

The monitoring count began at one and changed with repeated menu selections.

![Menu and simulated system check](01-menu-and-check.png)

Selecting option `3` displayed an exit message and stopped the script.

![Security monitor exit](02-exit.png)

## Key Takeaways

- A `while` loop keeps a command-line interface active until a condition changes.
- A `for` loop repeats a fixed sequence of operations.
- A counter variable can track menu activity.
- Menu validation should return an error for unsupported choices.
