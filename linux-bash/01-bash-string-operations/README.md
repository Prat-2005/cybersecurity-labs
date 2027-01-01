# String Processor

## Objective

Practice Bash string operations, including length calculation, substring extraction, character replacement and prefix/suffix trimming.

## Setup and Tools

- **Environment:** Bash
- **Platform:** LabEx
- **Script:** [string_processor.sh](string_processor.sh)
- **Test input:** `@Alice_Russel_45`

## Methodology

1. Make the script executable and run it:

   ```bash
   chmod +x string_processor.sh
   ./string_processor.sh
   ```

2. Enter `@Alice_Russel_45` when prompted.
3. Apply Bash parameter expansion to calculate and transform the username.

| Operation              | Bash expression | Result             |
| ---------------------- | --------------- | ------------------ |
| Original username      | `$user`         | `@Alice_Russel_45` |
| Character length       | `${#user}`      | `16`               |
| First three characters | `${user::3}`    | `@Al`              |
| Replace underscores    | `${user//_/-}`  | `@Alice-Russel-45` |
| Trim longest prefix    | `${user##*_}`   | `45`               |
| Trim longest suffix    | `${user%%_*}`   | `@Alice`           |

## Findings and Evidence

The script successfully displayed the original and transformed username values.

![String processor output](01-output.png)

## Key Takeaways

- `${#variable}` calculates a string's character length.
- `${variable::length}` extracts substring in the given string.
- `${variable//old/new}` replaces matching characters or substrings.
- `#` removes the shortest matching prefix, while `##` removes the longest matching prefix.
- `%` removes the shortest matching suffix, while `%%` removes the longest matching suffix.
