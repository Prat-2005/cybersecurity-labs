# Cargo Manifest

## Objective

Use Bash arrays and command-line arguments to display the inventory for a selected cargo bay.

## Setup and Tools

- **Environment:** Bash
- **Platform:** LabEx
- **Script:** [cargo_manifest.sh](cargo_manifest.sh)
- **Valid arguments:** `forward`, `midship`, `aft`

## Methodology

1. Make the script executable:

   ```bash
   chmod +x cargo_manifest.sh
   ```

2. Run it without an argument to test missing-input handling:

   ```bash
   ./cargo_manifest.sh
   ```

3. Run it with `midship` to display the selected inventory:

   ```bash
   ./cargo_manifest.sh midship
   ```

4. Confirm that missing and invalid arguments are rejected with a clear message.

## Findings and Evidence

With no argument, the script reported that a cargo bay must be specified.

With `midship`, it listed:

1. Food Supplies
2. Water Containers
3. Medical Equipment

![Cargo manifest output](01-output.png)

## Key Takeaways

- `$#` checks whether command-line arguments were provided.
- `$1` represents the first argument passed to a script.
- Bash arrays store multiple related values under one variable.
- `${array[@]}` expands every item in an array.
- Input validation prevents unsupported bay names from producing inventory output.
