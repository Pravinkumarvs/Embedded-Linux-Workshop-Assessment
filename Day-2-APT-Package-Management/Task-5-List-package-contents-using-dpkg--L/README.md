# Task 5: List package contents using dpkg -L

Marks: 15

## Commands

```bash
dpkg -L tree
dpkg -L tree | grep -E '/bin/|/doc|/man'
```

## Notes

- `dpkg -L PKG`: lists every file installed by the package.
- The grep line filters the executable, documentation and manual page paths.
