#!/bin/bash
# Creates the ten department groups and the 100 workshop users.
# Run with sudo on the VM or test system only.
# Passwords are generated with openssl and saved in a root-only file.

if [ "$(id -u)" -ne 0 ]; then
    echo "Please run this script with sudo."
    exit 1
fi

CRED_FILE=/root/onboarding_credentials.txt
GROUPS="developers testers devops support hr finance sales marketing designers analysts"
PREFIXES="dev test ops sup hr fin sales mkt des ana"

touch "$CRED_FILE"
chmod 600 "$CRED_FILE"

created=0
skipped=0
failed=0
index=0

for grp in $GROUPS; do
    index=$((index + 1))
    pre=$(echo $PREFIXES | cut -d' ' -f$index)

    if getent group "$grp" > /dev/null; then
        echo "group $grp already exists"
    elif groupadd "$grp"; then
        echo "created group $grp"
    else
        echo "could not create group $grp"
        failed=$((failed + 1))
        continue
    fi

    for n in 01 02 03 04 05 06 07 08 09 10; do
        user="$pre$n"

        if id "$user" > /dev/null 2>&1; then
            echo "user $user already exists, skipping"
            skipped=$((skipped + 1))
            continue
        fi

        pass=$(openssl rand -base64 12)

        if useradd -m -s /bin/bash -g "$grp" "$user" \
            && echo "$user:$pass" | chpasswd \
            && chage -d 0 "$user" \
            && chage -M 90 "$user"; then
            echo "$user:$pass" >> "$CRED_FILE"
            echo "created user $user"
            created=$((created + 1))
        else
            echo "could not create user $user"
            userdel -r "$user" > /dev/null 2>&1
            failed=$((failed + 1))
        fi
    done
done

echo "finished: created=$created skipped=$skipped failed=$failed"

if [ "$failed" -ne 0 ]; then
    exit 1
fi
