# Day 1 - User and Group Management: Experiments

Source: Day 1 of the Five-Day Embedded Linux Workshop assessment (Tasks 1 to 6). Viva questions are in docs/Viva-Questions.md.

## Experiment 1.1: Creating department groups (Task 1)

**Requirements (from the assessment):**

- Create the ten groups: developers, testers, devops, support, hr, finance, sales, marketing, designers, analysts.

**Theory:** A group has a numeric GID stored in /etc/group. Groups must exist before users are created with -g.

**Commands:**

```bash
sudo groupadd developers
getent group developers testers devops support hr finance sales marketing designers analysts
```

**What each command does:**

- `sudo groupadd developers`: creates the developers group (repeat for the other nine names)
- `getent group developers testers devops support hr finance sales marketing designers analysts`: lists the groups and their GIDs

**Expected result (description only, not a real output):** Ten group lines in the form name:x:GID:, with no groupadd error.

**Verification procedure:** Count the output lines of getent; the count should be 10.

**Actual output:** see the Day 1 record and `Screenshots/`.

**Screenshot:** `Screenshots/d1_e1_groups.png`

**Observation:** getent lists developers (GID 1001) through analysts (GID 1010). No groupadd error appears. The sudo password prompt appears after the getent line, so the groupadd lines were entered together and sudo asked for the password once.

**Result:** Pass. Ten groups created with GIDs 1001 to 1010.


## Experiment 1.2: Creating 100 user accounts (Tasks 2 and 3)

**Requirements (from the assessment):**

- Ten users per department with the naming convention in the assessment (dev01-dev10, test01-test10, ops01-ops10, sup01-sup10, hr01-hr10, fin01-fin10, sales01-sales10, mkt01-mkt10, des01-des10, ana01-ana10).
- Each user has a home directory, /bin/bash shell, correct primary group and automatic UID.
- Generate a separate random password per user with OpenSSL; do not hardcode or display passwords.

**Theory:** useradd -m creates the home directory from /etc/skel, -s sets the shell, -g sets the primary group. The UID is chosen automatically. openssl rand -base64 12 gives a random password for each account, and chpasswd sets it from standard input so it is not shown.

**Commands:**

```bash
mkdir -p ~/day1 && cd ~/day1
nano create_dept_users.sh
chmod 700 create_dept_users.sh
sudo ./create_dept_users.sh
```

**What each command does:**

- `mkdir -p ~/day1 && cd ~/day1`: creates and enters the working directory
- `nano create_dept_users.sh`: creates the script file (paste the script from Scripts/create_dept_users.sh)
- `chmod 700 create_dept_users.sh`: lets only the owner read, write and run the script
- `sudo ./create_dept_users.sh`: creates groups and users, skips existing ones, and prints a summary

**Expected result (description only, not a real output):** A summary of created=100 skipped=0 failed=0 on a clean first run. No passwords printed.

**Verification procedure:** Run `getent passwd | grep -cE '^(dev|test|ops|sup|hr|fin|sales|mkt|des|ana)[0-9]{2}:'`; the count should be 100.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 1.3: Password storage and protection (Task 3)

**Requirements (from the assessment):**

- Passwords stored in a file accessible only to root.
- Passwords are not displayed on the terminal or in logs.

**Theory:** Password hashes are in /etc/shadow (root-only). The script keeps initial passwords in /root/onboarding_credentials.txt with mode 600.

**Commands:**

```bash
sudo ls -l /root/onboarding_credentials.txt /etc/shadow
sudo wc -l /root/onboarding_credentials.txt
ls -l /root/onboarding_credentials.txt
```

**What each command does:**

- `sudo ls -l /root/onboarding_credentials.txt /etc/shadow`: shows owner and permissions of the credential file and shadow file
- `sudo wc -l /root/onboarding_credentials.txt`: counts lines; should equal the number of accounts created
- `ls -l /root/onboarding_credentials.txt`: run without sudo; a normal user should get Permission denied

**Expected result (description only, not a real output):** Credential file shows -rw------- owned by root; a normal user cannot read it.

**Verification procedure:** `sudo stat -c '%a %U %G %n' /root/onboarding_credentials.txt` should show 600 root root.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 1.4: Forced password change at first login (Task 4)

**Requirements (from the assessment):**

- Each new user must change the temporary password at first login.
- The temporary password cannot be kept as the permanent password.
- Password expiry must be configured.

**Theory:** chage -d 0 marks the password as expired so it must be changed at the next login. chage -M 90 sets a 90-day maximum password age. passwd rejects a new password identical to the current one.

**Commands:**

```bash
sudo chage -l dev01
sudo chage -l sales01
sudo passwd -S dev01
```

**What each command does:**

- `sudo chage -l dev01`: shows the password aging settings for dev01
- `sudo chage -l sales01`: same check for a user in another department
- `sudo passwd -S dev01`: shows password status (P means a usable password is set)

**Expected result (description only, not a real output):** 'Last password change' says the password must be changed; maximum age is 90 days.

**Verification procedure:** Check the Last password change and Maximum lines for two accounts.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 1.5: Verification and reporting (Task 5)

**Requirements (from the assessment):**

- All 10 groups exist; all 100 users exist; each group has exactly 10 users; each user has the correct primary group, home directory and shell; valid password status; first-login change configured.
- Generate a report of usernames and departments.

**Theory:** A primary group is the GID in the fourth field of /etc/passwd. getent reads the account databases. passwd -S shows P (usable), L (locked) or NP (no password).

**Commands:**

```bash
for g in developers testers devops support hr finance sales marketing designers analysts; do ... done
getent passwd | grep -cE '^(dev|test|ops|sup|hr|fin|sales|mkt|des|ana)[0-9]{2}:'
getent passwd dev01 sales01 ana10
mkdir -p ~/day1
for u in ...; do echo "$u $(id -gn $u)"; done | tee ~/day1/user_report.txt
```

**What each command does:**

- `for g in developers testers devops support hr finance sales marketing designers analysts; do ... done`: counts users whose primary group is each department
- `getent passwd | grep -cE '^(dev|test|ops|sup|hr|fin|sales|mkt|des|ana)[0-9]{2}:'`: counts the 100 generated accounts
- `getent passwd dev01 sales01 ana10`: shows home directory and shell for sample users
- `mkdir -p ~/day1`: creates the report folder
- `for u in ...; do echo "$u $(id -gn $u)"; done | tee ~/day1/user_report.txt`: writes usernames and primary groups to a report file

**Expected result (description only, not a real output):** Each department shows 10 primary members; the count is 100; the report has 100 lines.

**Verification procedure:** `wc -l ~/day1/user_report.txt` should print 100.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 1.6: Re-run safety and error handling (Task 6)

**Requirements (from the assessment):**

- Detect existing users and groups before creating them.
- Re-running must not reset existing passwords.
- Show a summary of created, skipped and failed accounts.
- Handle errors without reporting success.

**Theory:** The script checks getent group and id before creating anything. Existing accounts keep their password. The script exits with status 1 on any failure; $? must be read immediately after the command.

**Commands:**

```bash
sudo chage -l dev01 | head -n 3
sudo wc -l /root/onboarding_credentials.txt
sudo ./create_dept_users.sh
echo "Exit status: $?"
```

**What each command does:**

- `sudo chage -l dev01 | head -n 3`: record the password change line before the second run
- `sudo wc -l /root/onboarding_credentials.txt`: record the line count before the second run
- `sudo ./create_dept_users.sh`: second run; existing accounts should show SKIP
- `echo "Exit status: $?"`: shows the exit status of the script

**Expected result (description only, not a real output):** All accounts marked SKIP; summary created=0 skipped=100 failed=0; exit status 0; password line and line count unchanged.

**Verification procedure:** Compare the values before and after the second run.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


