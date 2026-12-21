# Viva Questions and Answers

Answers are short study notes. They are not part of the practical record.

## Day 1
1. **useradd vs usermod?** useradd creates an account; usermod changes an existing one.
2. **Primary vs supplementary group?** Primary is stored in /etc/passwd and owns new files; supplementary is in /etc/group.
3. **Why -m?** It creates the home directory from /etc/skel.
4. **Purpose of -g?** Sets the primary group; the group must exist.
5. **Why OpenSSL?** openssl rand gives strong random values for unique passwords.
6. **chage -d 0?** Sets the last change date to day 0, so the password must change at next login.
7. **Where are hashes?** /etc/shadow, readable only by root.
8. **usermod -G without -a?** Replaces the supplementary group list.
9. **Check UID and GID?** `id user` or `getent passwd user`.
10. **Users in a group?** `getent group name`; primary members via the passwd GID field.

## Day 2
1. **APT vs DPKG?** DPKG works on local .deb files; APT downloads and resolves dependencies.
2. **apt update vs apt upgrade?** update refreshes lists; upgrade installs newer versions.
3. **apt install vs apt remove?** install adds the package; remove deletes it but keeps config.
4. **Purpose of apt show?** Shows package metadata.
5. **What does apt policy show?** Installed and candidate versions, repositories and priorities.
6. **Installed vs candidate?** Installed is on the system; candidate is what apt would install.
7. **Purpose of dpkg -L?** Lists files installed by a package.
8. **Purpose of dpkg -S?** Finds the package owning a file.
9. **Find the package for a command?** `dpkg -S $(command -v name)`.
10. **remove vs purge?** Purge also deletes configuration files.
11. **Installing an installed package?** apt reports it is already the newest version.
12. **Check full installation?** `dpkg -s pkg` shows `install ok installed`.

## Day 3
1. **start vs enable?** start runs now; enable runs at boot.
2. **disable vs disable --now?** The second also stops the running service.
3. **systemctl vs systemctl --user?** System manager vs the logged-in user's manager.
4. **List running services?** `systemctl list-units --type=service --state=running`.
5. **List failed services?** `systemctl --failed`.
6. **ss vs nmap?** ss shows local sockets; nmap probes ports from the network.
7. **Listening port?** A port a process is waiting on for incoming connections.
8. **Purpose of CUPS?** Printer and print queue management (port 631).
9. **cron vs atd?** cron runs repeating jobs; atd runs one-time jobs.
10. **Check if enabled?** `systemctl is-enabled unit`.
11. **Which process uses a port?** `sudo ss -tulnp`.
12. **Why check dependencies?** Other units may need the service.

## Day 4
1. **Process?** A running program with a PID.
2. **Process vs thread?** Threads share a process's memory; processes do not.
3. **PID?** Process identifier.
4. **ps vs top?** ps is a snapshot; top updates continuously.
5. **top vs htop?** htop is interactive and easier to read; top is installed by default.
6. **Highest CPU process?** `ps --sort=-pcpu`.
7. **Highest memory process?** `ps --sort=-pmem`.
8. **Kernel threads?** Kernel-managed threads with PPID 2.
9. **kworker?** Kernel worker thread for deferred work.
10. **kswapd0?** Kernel swap daemon that frees memory.
11. **kill vs kill -9?** kill sends SIGTERM and allows cleanup; kill -9 cannot be caught.
12. **nice vs renice?** nice starts with a priority; renice changes a running process.
13. **Nice range?** -20 (highest priority) to 19 (lowest).
14. **Processes of a user?** `ps -u username`.
15. **Why not kill kernel threads?** Doing so can crash or destabilise the system.

## Day 5
1. **chmod vs chown?** chmod changes permissions; chown changes owner.
2. **Purpose of chgrp?** Changes the group owner.
3. **Meaning of 777?** Read, write and execute for owner, group and others.
4. **600, 644, 755?** Owner-only; owner read/write and others read; owner full and others read/execute.
5. **Purpose of find?** Search files by name, type, owner or permissions.
6. **find -perm -0002?** Files writable by others.
7. **getfacl vs setfacl?** getfacl shows ACLs; setfacl changes them.
8. **What is umask?** A mask that removes permission bits from new files.
9. **umask 022 vs 077?** 022 gives 644/755; 077 gives 600/700.
10. **Does umask change existing files?** No.
11. **Purpose of /etc/profile?** System-wide login shell setup.
12. **Why careful with recursive changes?** They can affect many files, including ones that should stay unchanged.
