# Day 5 - File Permissions and Security Auditing: Experiments

Source: Day 5 of the assessment (Tasks 1 to 6). Safety: use a VM; back up /etc/profile; do not apply recursive permission changes under /home without verification; check file purpose first.

## Experiment 5.1: Finding insecure files under /home (Task 1)

**Requirements (from the assessment):**

- Find files writable by everyone; files readable by everyone where inappropriate; files with 777; files writable by group; home directories accessible to other users; record paths and permissions.

**Theory:** -perm -0002 finds files writable by others. 777 gives full access to everyone. World-readable files are not automatically insecure; their content and purpose decide this.

**Commands:**

```bash
find /home -xdev -type f -perm -0002 2>/dev/null
find /home -xdev -perm 777 2>/dev/null
find /home -xdev -perm -0020 2>/dev/null
find /home -xdev -type f \( -name 'id_*' -o -name '*.key' -o -name '*.pem' \) -perm -0004 2>/dev/null
ls -ld /home/*
stat -c '%A %U %G %n' <file-path>
```

**What each command does:**

- `find /home -xdev -type f -perm -0002 2>/dev/null`: files writable by others
- `find /home -xdev -perm 777 2>/dev/null`: files and directories with 777
- `find /home -xdev -perm -0020 2>/dev/null`: files writable by their group
- `find /home -xdev -type f \( -name 'id_*' -o -name '*.key' -o -name '*.pem' \) -perm -0004 2>/dev/null`: key-like files readable by everyone
- `ls -ld /home/*`: home directory permissions
- `stat -c '%A %U %G %n' <file-path>`: permissions of a suspicious file

**Expected result (description only, not a real output):** Lists of insecure paths with their permissions.

**Verification procedure:** Use stat on each path listed.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 5.2: Correcting file permissions (Task 2)

**Requirements (from the assessment):**

- Confidential files accessible only by owner; normal text files readable; private directories not accessible to others; remove unnecessary write permissions; verify.

**Theory:** 600 gives read and write to the owner only. 644 gives the owner read and write and others read. 700 gives a directory full access to its owner only. go-w removes write for group and others.

**Commands:**

```bash
chmod 600 <confidential-file>
chmod 644 <text-file>
chmod 700 <private-directory>
chmod go-w <file-path>
stat -c '%a %n' <file-path>
```

**What each command does:**

- `chmod 600 <confidential-file>`: owner-only access
- `chmod 644 <text-file>`: owner read/write, others read
- `chmod 700 <private-directory>`: owner-only directory
- `chmod go-w <file-path>`: removes write for group and others
- `stat -c '%a %n' <file-path>`: verifies the new mode

**Expected result (description only, not a real output):** Each file shows the mode it was set to.

**Verification procedure:** Run stat after each chmod. Apply to single files, not recursively under /home.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 5.3: Ownership and group ownership (Task 3)

**Requirements (from the assessment):**

- Identify files with wrong user or group; correct owner and group where necessary; verify.

**Theory:** chown changes the owner and chgrp changes the group. -nouser and -nogroup find files without a matching account or group.

**Commands:**

```bash
find /home -xdev \( -nouser -o -nogroup \) 2>/dev/null
stat -c '%U %G %n' <file-path>
sudo chown <user> <file-path>
sudo chgrp <group> <file-path>
```

**What each command does:**

- `find /home -xdev \( -nouser -o -nogroup \) 2>/dev/null`: finds orphaned files
- `stat -c '%U %G %n' <file-path>`: shows owner and group
- `sudo chown <user> <file-path>`: changes owner
- `sudo chgrp <group> <file-path>`: changes group

**Expected result (description only, not a real output):** Owner and group shown correctly after correction.

**Verification procedure:** Run stat before and after each change.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 5.4: ACL review (Task 4)

**Requirements (from the assessment):**

- Display ACL entries; identify extra user or group permissions; remove an unnecessary entry only after confirming; verify the final ACL.

**Theory:** An ACL adds permissions for named users or groups. A + in ls -l output shows an ACL is set. setfacl -x removes one entry.

**Commands:**

```bash
getfacl <file-path>
sudo setfacl -x u:<user> <file-path>
getfacl <file-path>
```

**What each command does:**

- `getfacl <file-path>`: displays ACL entries
- `sudo setfacl -x u:<user> <file-path>`: removes one user entry (only if not required)
- `getfacl <file-path>`: verifies the final ACL

**Expected result (description only, not a real output):** ACL output before and after the change.

**Verification procedure:** Compare the two getfacl outputs.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 5.5: Default umask and /etc/profile (Task 5)

**Requirements (from the assessment):**

- Display the current umask; explain its effect; decide if suitable; update /etc/profile if required (back up first); verify in a new login shell.

**Theory:** umask removes bits from 666 for files and 777 for directories. 022 gives 644 files and 755 directories; 077 gives 600 files and 700 directories. It does not change existing files.

**Commands:**

```bash
umask
grep -n umask /etc/profile
sudo cp /etc/profile /etc/profile.bak
sudo nano /etc/profile
bash -lc umask
```

**What each command does:**

- `umask`: shows the current umask
- `grep -n umask /etc/profile`: finds the umask line
- `sudo cp /etc/profile /etc/profile.bak`: backs up the file before editing
- `sudo nano /etc/profile`: edit only if a change is needed
- `bash -lc umask`: checks the umask in a new login shell

**Expected result (description only, not a real output):** Original and final umask values recorded with the reason.

**Verification procedure:** Run bash -lc umask after any change.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 5.6: Final security audit report (Task 6)

**Requirements (from the assessment):**

- Report insecure files; original and corrected permissions; original and corrected ownership; ACL changes; original and final umask; verification results.

**Theory:** The report summarises Experiments 5.1 to 5.5.

**Commands:**

```bash
mkdir -p ~/day5
nano ~/day5/audit_report.txt
```

**What each command does:**

- `mkdir -p ~/day5`: creates the folder
- `nano ~/day5/audit_report.txt`: writes the report

**Expected result (description only, not a real output):** A written audit report.

**Verification procedure:** Check every item in the requirement list is present.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


