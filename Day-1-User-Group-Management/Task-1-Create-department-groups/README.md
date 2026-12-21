# Task 1: Create department groups

Marks: 10

## Commands

```bash
sudo groupadd developers
sudo groupadd testers
sudo groupadd devops
sudo groupadd support
sudo groupadd hr
sudo groupadd finance
sudo groupadd sales
sudo groupadd marketing
sudo groupadd designers
sudo groupadd analysts

getent group developers testers devops support hr finance sales marketing designers analysts
```

## Notes

- `sudo groupadd NAME`: creates a group. Needs root, so sudo is used.
- `getent group ...`: reads the group database and shows each group with its GID.
