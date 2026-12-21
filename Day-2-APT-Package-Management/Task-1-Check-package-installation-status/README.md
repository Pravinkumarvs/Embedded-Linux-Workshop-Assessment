# Task 1: Check package installation status

Marks: 15

## Commands

```bash
dpkg -s tree | grep '^Status'
command -v tree
```

## Notes

- `dpkg -s PKG`: shows package status. `Status: install ok installed` means the package is present.
- `command -v tree`: shows the path of the command if it exists.
