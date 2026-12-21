# Day 3 - Service Management: Experiments

Source: Day 3 of the assessment (Tasks 1 to 5). Safety: do not blindly disable essential services; check dependencies first; use a VM or test system.

## Experiment 3.1: User-level services (Task 1)

**Requirements (from the assessment):**

- List user services; identify required ones; enable and start them; verify status.

**Theory:** systemctl --user manages the services of the logged-in user. --now starts the service immediately.

**Commands:**

```bash
systemctl --user list-unit-files --type=service --no-pager
systemctl --user enable --now <service-name>.service
systemctl --user status <service-name>.service --no-pager
systemctl --user is-enabled <service-name>.service
```

**What each command does:**

- `systemctl --user list-unit-files --type=service --no-pager`: lists user service unit files
- `systemctl --user enable --now <service-name>.service`: enables and starts one selected service (replace the name)
- `systemctl --user status <service-name>.service --no-pager`: shows the state
- `systemctl --user is-enabled <service-name>.service`: shows enabled or disabled

**Expected result (description only, not a real output):** The chosen services are enabled and active. The student records which services were chosen and why.

**Verification procedure:** Use is-active to confirm each service is running.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 3.2: System services: disable unnecessary ones (Task 2)

**Requirements (from the assessment):**

- List system service unit files; identify unnecessary services; check status; disable and stop them; verify inactive and disabled.

**Theory:** disable stops boot-time start; disable --now also stops the running service. Check reverse dependencies before disabling.

**Commands:**

```bash
systemctl list-unit-files --type=service --no-pager
systemctl list-dependencies --reverse <service-name>.service
sudo systemctl disable --now <service-name>.service
systemctl is-enabled <service-name>.service
systemctl is-active <service-name>.service
```

**What each command does:**

- `systemctl list-unit-files --type=service --no-pager`: lists all system service unit files
- `systemctl list-dependencies --reverse <service-name>.service`: shows which units depend on the service
- `sudo systemctl disable --now <service-name>.service`: disables and stops one unnecessary service
- `systemctl is-enabled <service-name>.service`: should show disabled
- `systemctl is-active <service-name>.service`: should show inactive

**Expected result (description only, not a real output):** The chosen service reports disabled and inactive. Essential services (SSH, networking, login, storage) are not changed.

**Verification procedure:** Run is-enabled and is-active for each disabled service.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 3.3: Running and listening services (Task 3)

**Requirements (from the assessment):**

- Use ss or nmap; record port, protocol, service name, process and whether each service is required.

**Theory:** A listening socket waits for incoming connections. ss -tulnp lists TCP/UDP listeners and their process. sudo shows processes owned by other users.

**Commands:**

```bash
sudo ss -tulnp
```

**What each command does:**

- `sudo ss -tulnp`: lists listening TCP and UDP sockets with process names

**Expected result (description only, not a real output):** Rows with Netid, State, Local Address:Port and Process columns.

**Verification procedure:** Count the listening entries and match each to a service.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 3.4: CUPS, cron and atd (Task 4)

**Requirements (from the assessment):**

- For cups, cron and atd: check if installed, check status, decide if needed, disable and stop if not needed, verify final status.

**Theory:** cups is the printing service. cron runs scheduled jobs. atd runs one-time jobs; its package is named at. Keep cron if any scheduled job is used.

**Commands:**

```bash
dpkg -s cups | grep '^Status'
dpkg -s cron | grep '^Status'
dpkg -s at | grep '^Status'
systemctl status cups.service cron.service atd.service --no-pager
crontab -l
ls /etc/cron.d
sudo systemctl disable --now <service-name>.service
systemctl is-enabled cups.service cron.service atd.service
```

**What each command does:**

- `dpkg -s cups | grep '^Status'`: checks cups is installed
- `dpkg -s cron | grep '^Status'`: checks cron is installed
- `dpkg -s at | grep '^Status'`: checks atd (package at) is installed
- `systemctl status cups.service cron.service atd.service --no-pager`: shows the three service states
- `crontab -l`: shows the user's scheduled jobs
- `ls /etc/cron.d`: lists system cron jobs
- `sudo systemctl disable --now <service-name>.service`: disables a service that is not needed; also check cups.socket and cups.path if cups is active
- `systemctl is-enabled cups.service cron.service atd.service`: final enablement check

**Expected result (description only, not a real output):** Each service has a recorded decision (keep or disable) and a final state.

**Verification procedure:** Compare the final is-enabled output with the decisions recorded.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 3.5: Final verification and saved output (Task 5)

**Requirements (from the assessment):**

- Save output of failed services, running system services, installed system unit files, user-level services and listening sockets.

**Theory:** tee shows the output and writes it to a file at the same time.

**Commands:**

```bash
mkdir -p ~/day3
systemctl --failed --no-pager | tee ~/day3/failed_services.txt
systemctl list-units --type=service --state=running --no-pager | tee ~/day3/running_services.txt
systemctl list-unit-files --type=service --no-pager | tee ~/day3/system_unit_files.txt
systemctl --user list-units --type=service --no-pager | tee ~/day3/user_services.txt
sudo ss -tulnp | tee ~/day3/listening_sockets.txt
ls -l ~/day3
```

**What each command does:**

- `mkdir -p ~/day3`: creates the output folder
- `systemctl --failed --no-pager | tee ~/day3/failed_services.txt`: failed services
- `systemctl list-units --type=service --state=running --no-pager | tee ~/day3/running_services.txt`: running services
- `systemctl list-unit-files --type=service --no-pager | tee ~/day3/system_unit_files.txt`: installed system unit files
- `systemctl --user list-units --type=service --no-pager | tee ~/day3/user_services.txt`: user-level services
- `sudo ss -tulnp | tee ~/day3/listening_sockets.txt`: listening sockets and processes
- `ls -l ~/day3`: confirms the five files

**Expected result (description only, not a real output):** Five text files in ~/day3 with the captured output.

**Verification procedure:** `wc -l ~/day3/*.txt` should list five files.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


