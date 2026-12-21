# Task 1: Find insecure files under /home

## Commands

```bash
find /home -xdev -type f -perm -0002 2>/dev/null
find /home -xdev -perm 777 2>/dev/null
find /home -xdev -perm -0020 2>/dev/null
find /home -xdev -type f \( -name 'id_*' -o -name '*.key' -o -name '*.pem' \) -perm -0004 2>/dev/null
ls -ld /home/*
stat -c '%A %U %G %n' <file-path>
```

## Notes

- `-perm -0002`: writable by others. `-perm 777`: full access for everyone.
- `-perm -0020`: writable by the group.
- Readable files are not automatically insecure. Check the content and purpose.
- `ls -ld /home/*`: shows whether other users can enter each home directory.
