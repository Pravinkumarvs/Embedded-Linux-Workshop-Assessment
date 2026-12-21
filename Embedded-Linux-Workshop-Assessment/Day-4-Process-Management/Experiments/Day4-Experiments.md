# Day 4 - Process Management: Experiments

Source: Day 4 of the assessment (Tasks 1 to 4). Safety: identify owner and purpose before stopping a process; never terminate kernel threads or kill a process only because it uses high CPU or memory.

## Experiment 4.1: User process using most CPU and memory (Task 1)

**Requirements (from the assessment):**

- Find the user process with highest CPU and memory; record username, PID, CPU %, memory % and command; check whether needed.

**Theory:** ps --sort orders processes by CPU or memory. Normal user accounts have UID 1000 or higher.

**Commands:**

```bash
ps -eo uid,user,pid,pcpu,pmem,comm --sort=-pcpu | awk '$1>=1000' | head -n 5
ps -eo uid,user,pid,pcpu,pmem,comm --sort=-pmem | awk '$1>=1000' | head -n 5
top
ps -o pid,args -p <PID>
```

**What each command does:**

- `ps -eo uid,user,pid,pcpu,pmem,comm --sort=-pcpu | awk '$1>=1000' | head -n 5`: top user processes by CPU
- `ps -eo uid,user,pid,pcpu,pmem,comm --sort=-pmem | awk '$1>=1000' | head -n 5`: top user processes by memory
- `top`: live view; press q to exit
- `ps -o pid,args -p <PID>`: full command of the chosen process

**Expected result (description only, not a real output):** A list of user processes with their CPU and memory percentages.

**Verification procedure:** Check the PID in the list matches the values shown by top.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 4.2: Kernel threads (Task 2)

**Requirements (from the assessment):**

- Identify kernel threads; find the one with highest CPU; observe memory; record name, PID, CPU and memory; explain why they must not be terminated manually.

**Theory:** Kernel threads have PPID 2 (kthreadd). They run in kernel space and are managed by the kernel.

**Commands:**

```bash
ps -eo pid,ppid,comm,pcpu,pmem --sort=-pcpu | awk 'NR==1 || $2==2' | head -n 6
free -h
grep -E 'MemTotal|MemAvailable|Slab' /proc/meminfo
```

**What each command does:**

- `ps -eo pid,ppid,comm,pcpu,pmem --sort=-pcpu | awk 'NR==1 || $2==2' | head -n 6`: kernel threads sorted by CPU
- `free -h`: overall memory
- `grep -E 'MemTotal|MemAvailable|Slab' /proc/meminfo`: kernel memory information

**Expected result (description only, not a real output):** Kernel threads with PPID 2, and memory figures.

**Verification procedure:** Confirm the top entries have PPID 2.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 4.3: Managing less important processes (Task 3)

**Requirements (from the assessment):**

- Identify unnecessary background applications; stop them gracefully; reduce CPU priority of less important tasks; verify before and after.

**Theory:** nice ranges from -20 to 19; higher means lower CPU priority. kill sends SIGTERM, which lets a program close cleanly. kill -9 is not used unless a program will not stop.

**Commands:**

```bash
top -b -n 1 | head -n 15
ps -o pid,ni,pcpu,comm -p <PID>
sudo renice -n 10 -p <PID>
kill <PID>
top -b -n 1 | head -n 15
```

**What each command does:**

- `top -b -n 1 | head -n 15`: snapshot before the change
- `ps -o pid,ni,pcpu,comm -p <PID>`: shows the nice value of the chosen process
- `sudo renice -n 10 -p <PID>`: lowers the CPU priority of a background task
- `kill <PID>`: stops an unnecessary application gracefully
- `top -b -n 1 | head -n 15`: snapshot after the change

**Expected result (description only, not a real output):** The chosen process has a higher nice value or is stopped, and the CPU figures change.

**Verification procedure:** Compare the before and after snapshots.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


## Experiment 4.4: Observation report (Task 4)

**Requirements (from the assessment):**

- Record highest CPU user process and PID and %; highest memory user process and PID and %; highest CPU kernel thread, PID and CPU; kernel memory information; process optimised and method; before and after comparison.

**Theory:** This experiment collects the results of Experiments 4.1 to 4.3.

**Commands:**

```bash
(no new commands)
```

**What each command does:**

- `(no new commands)`: use the values recorded in the earlier experiments

**Expected result (description only, not a real output):** A written report built from the earlier outputs.

**Verification procedure:** Check each value against its screenshot.

**Actual output:** [Actual output pending - to be pasted after execution]

**Screenshot:** [Screenshot pending - actual terminal output to be added after execution]

**Observation:** Pending.

**Result:** Pending.


