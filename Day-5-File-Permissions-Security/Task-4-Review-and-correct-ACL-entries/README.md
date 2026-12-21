# Task 4: Review and correct ACL entries

## Commands

```bash
getfacl <file-path>
sudo setfacl -x u:<user> <file-path>
getfacl <file-path>
```

## Notes

- `getfacl`: shows the ACL entries of a file.
- `setfacl -x u:USER FILE`: removes the ACL entry for one user. Only use it when the entry is not needed.
