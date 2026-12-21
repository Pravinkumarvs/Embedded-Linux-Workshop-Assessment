# Task 2: Correct file permissions

## Commands

```bash
chmod 600 <confidential-file>
chmod 644 <text-file>
chmod 700 <private-directory>
chmod go-w <file-path>
stat -c '%a %n' <file-path>
```

## Notes

- `600`: owner read and write only. `644`: owner read and write, others read. `700`: owner only, for directories.
- `go-w`: removes write permission for group and others.
- Change single files, not whole directories, unless you have checked the result.
