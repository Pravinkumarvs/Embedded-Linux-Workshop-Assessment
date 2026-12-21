# Troubleshooting

- **`groupadd: group 'x' already exists`** - the group is already there. Check with `getent group x` and continue.
- **`useradd: user 'x' already exists`** - the account exists. The script skips it. Do not reset its password.
- **`chpasswd` fails** - check the password line format is `user:password` and the user exists.
- **`Permission denied` on credential file** - correct. Use `sudo` to read it, and do not display its contents.
- **`apt` lock error** - another package process is running. Wait, then retry. Do not delete lock files.
- **`dpkg -s` says not installed** - the package is absent. Use `apt show` for metadata.
- **`systemctl` unit not found** - check the exact name with `systemctl list-unit-files`.
- **Service restarts after disabling** - check for a `.socket` or `.path` unit with `systemctl list-units --all 'NAME*'`.
- **`renice: Permission denied`** - lowering nice values needs sudo; raising them is allowed for your own processes.
- **Terminal lost after a permission change** - restore the file from the backup or use `sudo chmod` on the single file.
