# Task 7: Additional package operations and removal

Marks: 15

## Commands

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

## Notes

- `apt list --upgradable`: lists tree only if a newer version exists.
- `apt remove PKG`: removes the program but keeps its configuration files.
- After removal, the status should be `deinstall ok config-files`, `command -v` prints nothing, and `ls` reports no such file.
