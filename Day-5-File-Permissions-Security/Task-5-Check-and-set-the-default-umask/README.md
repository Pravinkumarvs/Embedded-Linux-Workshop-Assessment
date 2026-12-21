# Task 5: Check and set the default umask

## Commands

```bash
umask
grep -n umask /etc/profile
sudo cp /etc/profile /etc/profile.bak
sudo nano /etc/profile
bash -lc umask
```

## Notes

- `umask` shows the mask for new files. 022 gives 644 files and 755 directories. 077 gives 600 and 700.
- Back up `/etc/profile` before editing it.
- `bash -lc umask`: starts a login shell so you can check the umask after the change.
