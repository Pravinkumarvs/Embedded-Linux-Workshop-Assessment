# Task 2: Create 100 user accounts

Marks: 20

## Commands

```bash
mkdir -p ~/day1 && cd ~/day1
nano create_dept_users.sh
chmod 700 create_dept_users.sh
sudo ./create_dept_users.sh
```

## Notes

- `nano create_dept_users.sh`: create the script file and paste the script from this folder.
- `chmod 700`: only the owner can read, write and run the script.
- `sudo ./create_dept_users.sh`: creates the users with home directory, /bin/bash shell and the department as primary group. Existing users are skipped.

## Script

`create_dept_users.sh` is in this folder.
