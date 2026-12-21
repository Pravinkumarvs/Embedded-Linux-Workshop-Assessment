# Day 2 - APT Package Management: Experiments

Source: Day 2 of the assessment (Tasks 1 to 7). The advanced challenges are not marked and are not included here.

## Experiment 2.1: Installation status and confirmation (Tasks 1 and 2)

**Requirements (from the assessment):**

- Check whether tree is installed and show a message.
- If not installed, ask for confirmation; install only on yes; cancel on no; handle invalid input; verify the install.

**Theory:** dpkg -s shows the package status. 'Status: install ok installed' means present.

**Commands:**

```bash
dpkg -s tree | grep '^Status'
./check_tree.sh
```

**What each command does:**

- `dpkg -s tree | grep '^Status'`: shows the installation status
- `./check_tree.sh`: runs the confirmation script (Scripts/check_tree.sh)

**Expected result (description only, not a real output):** A message saying tree is installed, or a prompt that cancels on n and rejects invalid input.

**Verification procedure:** Re-run `dpkg -s tree | grep '^Status'` after any install.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 2.2: Package information with apt show (Task 3)

**Requirements (from the assessment):**

- Identify package name, version, architecture, maintainer, package size, installed size, description and dependencies.

**Theory:** apt show reads metadata from the package lists. Download-Size is the .deb size; Installed-Size is the disk space used.

**Commands:**

```bash
sudo apt update
apt show tree
```

**What each command does:**

- `sudo apt update`: refreshes the package lists (changes only the local index)
- `apt show tree`: displays the package metadata

**Expected result (description only, not a real output):** Fields such as Package, Version, Architecture, Maintainer, Installed-Size and Depends.

**Verification procedure:** Check each required field is present in the output.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 2.3: Repository information with apt policy (Task 4)

**Requirements (from the assessment):**

- Identify installed version, candidate version, repository and priority; explain the difference between installed and candidate versions.

**Theory:** The candidate is the version apt would install or upgrade to. The pin number in apt policy controls which version apt picks.

**Commands:**

```bash
apt policy tree
```

**What each command does:**

- `apt policy tree`: shows installed and candidate versions and the repository source

**Expected result (description only, not a real output):** Installed:, Candidate: lines and a version table with repository entries.

**Verification procedure:** Compare the Installed and Candidate lines.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 2.4: Package files with dpkg -L (Task 5)

**Requirements (from the assessment):**

- Identify the executable, documentation directory and manual page location.

**Theory:** dpkg -L lists the files recorded when the package was installed.

**Commands:**

```bash
dpkg -L tree
dpkg -L tree | grep -E '/bin/|/doc|/man'
```

**What each command does:**

- `dpkg -L tree`: lists all installed files
- `dpkg -L tree | grep -E '/bin/|/doc|/man'`: filters the executable, documentation and manual page paths

**Expected result (description only, not a real output):** A path to the executable, a documentation directory and a manual page file.

**Verification procedure:** Check each filtered path exists with `ls`.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 2.5: Package ownership with dpkg -S (Task 6)

**Requirements (from the assessment):**

- Identify the package that owns /usr/bin/tree; explain why ownership lookup is useful; verify the file exists.

**Theory:** dpkg -S finds the installed package that owns a file path. It helps troubleshooting and clean removal.

**Commands:**

```bash
dpkg -S /usr/bin/tree
ls -l /usr/bin/tree
```

**What each command does:**

- `dpkg -S /usr/bin/tree`: shows the package that owns the file
- `ls -l /usr/bin/tree`: confirms the file exists

**Expected result (description only, not a real output):** tree: /usr/bin/tree and an executable file entry.

**Verification procedure:** `ls -l /usr/bin/tree` should show the file.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 2.6: Version, updates, removal and final verification (Task 7)

**Requirements (from the assessment):**

- Display version and details; check for an update; list installed files; identify the package of an executable; remove tree; verify removal.

**Theory:** apt remove deletes the program files but keeps configuration. The status then becomes deinstall ok config-files.

**Commands:**

```bash
dpkg -s tree | grep -E '^(Package|Version|Status)'
apt list --upgradable 2>/dev/null | grep tree
dpkg -L tree | wc -l
dpkg -S $(command -v tree)
sudo apt remove tree
dpkg -s tree | grep '^Status'
command -v tree
ls /usr/bin/tree
```

**What each command does:**

- `dpkg -s tree | grep -E '^(Package|Version|Status)'`: shows version and status
- `apt list --upgradable 2>/dev/null | grep tree`: lists tree if an upgrade is available (empty means none)
- `dpkg -L tree | wc -l`: counts the installed files
- `dpkg -S $(command -v tree)`: finds the owning package of the command
- `sudo apt remove tree`: removes the package
- `dpkg -s tree | grep '^Status'`: should show deinstall ok config-files
- `command -v tree`: should print nothing after removal
- `ls /usr/bin/tree`: should report that the file does not exist

**Expected result (description only, not a real output):** Status becomes deinstall ok config-files; command -v prints nothing; ls reports no such file.

**Verification procedure:** Run the last three commands after removal.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


