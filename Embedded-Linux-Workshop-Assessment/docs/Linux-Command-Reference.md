# Linux Command Reference

Commands used in the five-day practical, grouped by day.

## Day 1 - Users and groups
- `groupadd NAME` - create a group.
- `useradd -m -s /bin/bash -g GROUP USER` - create user with home, shell and primary group.
- `chpasswd` - set passwords from `user:password` lines on standard input.
- `chage -d 0 USER` - force password change at next login.
- `chage -M 90 USER` - maximum password age of 90 days.
- `chage -l USER` - show password aging.
- `passwd -S USER` - show password status (P, L or NP).
- `getent group NAME` / `getent passwd USER` - read account databases.
- `id -gn USER` - primary group name.

## Day 2 - Packages
- `apt update` - refresh package lists.
- `apt show PKG` - package metadata.
- `apt policy PKG` - installed and candidate versions.
- `apt list --upgradable` - packages with a newer version.
- `apt remove PKG` - remove, keep configuration.
- `dpkg -s PKG` - installed status.
- `dpkg -L PKG` - files installed by the package.
- `dpkg -S PATH` - package owning a path.
- `command -v NAME` - where a command is found.

## Day 3 - Services
- `systemctl list-unit-files --type=service` - unit file states.
- `systemctl enable --now UNIT` / `disable --now UNIT` - enable/disable and start/stop.
- `systemctl is-enabled UNIT` / `is-active UNIT` - state checks.
- `systemctl list-dependencies --reverse UNIT` - units that depend on this one.
- `systemctl --failed` - failed units.
- `systemctl --user ...` - the same commands for user services.
- `ss -tulnp` - listening TCP/UDP sockets with process names.

## Day 4 - Processes
- `ps -eo uid,user,pid,pcpu,pmem,comm --sort=-pcpu` - processes sorted by CPU.
- `top` / `top -b -n 1` - live or one-time process view.
- `free -h` and `/proc/meminfo` - memory information.
- `ps -o pid,ni,pcpu,comm -p PID` - nice value of a process.
- `renice -n N -p PID` - change nice value.
- `kill PID` - sends SIGTERM (graceful). `kill -9` is a last resort.

## Day 5 - Permissions
- `find PATH -perm MODE` - find by permission.
- `stat -c '%a %U %G %n' FILE` - mode, owner, group.
- `chmod`, `chown`, `chgrp` - change mode, owner, group.
- `getfacl` / `setfacl -x u:NAME FILE` - ACL view and removal.
- `umask` - default permission mask; `bash -lc umask` checks a login shell.
- `/etc/profile` - system-wide login shell settings (back up first).
