# Task 3: Check and correct ownership

## Commands

```bash
find /home -xdev \( -nouser -o -nogroup \) 2>/dev/null
stat -c '%U %G %n' <file-path>
sudo chown <user> <file-path>
sudo chgrp <group> <file-path>
stat -c '%U %G %n' <file-path>
```

## Notes

- `-nouser` and `-nogroup` find files with no matching account or group.
- `chown` changes the owner. `chgrp` changes the group.
- Check the result with `stat` after each change.
