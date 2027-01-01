# Access Control

## Objective

Practice conditional authentication logic and validate required username/password input.

## Setup and Tools

- **Environment:** Bash
- **Platform:** LabEx
- **Script:** [access_control.sh](access_control.sh)
- **Practice credentials:** `admin` / `linux123`

## Input Prompts

The script uses `read -p` for the username and `read -sp` for the password:

```bash
read -p "Enter username: " username
read -sp "Enter password: " password
```

- `-p` displays the prompt, then echoes the user's input as they type. It is used here for the username.
- `-s` makes input silent, so typed characters are not displayed. Combined with `-p` as `-sp`, it displays the prompt while hiding the password as it is entered.

## Methodology

1. Make the script executable and run it:

   ```bash
   chmod +x access_control.sh
   ./access_control.sh
   ```

2. Test incorrect credentials.
3. Test the administrator credentials.
4. Test guest access.
5. Test an empty username and an empty password.
6. Compare each result with the script's conditional statements.

## Findings and Evidence

The test cases produced the following outcomes:

- Incorrect username/password: access denied.
- `admin` with `linux123`: administrator authentication succeeded.
- `guest`: access was identified as restricted.
- Empty username: an error was returned immediately.
- `admin` with a blank password after keystrokes on the password field.

![Access control test cases](01-test-cases.png)
![Blank-password login result](02-test-cases.png)

## Key Takeaways

- The `-z` operator detects empty strings.
- Combined conditions can require both a username and password match.
- `read -p` displays a prompt and leaves input visible; `read -sp` displays a prompt but hides typed input.
- The credentials in this exercise are dummy practice values.
- Production systems must use secure password storage and should never keep plaintext passwords in scripts.
