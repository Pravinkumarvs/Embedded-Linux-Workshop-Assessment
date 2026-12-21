#!/bin/bash
# check_tree.sh - checks the tree package and asks before installing it
PKG=tree

if dpkg -s "$PKG" 2>/dev/null | grep -q '^Status: install ok installed'; then
    echo "$PKG is already installed."
    exit 0
fi

echo "$PKG is not installed."
read -r -p "Install $PKG now? [y/n]: " ans

case "$ans" in
    [Yy]|[Yy][Ee][Ss])
        if ! sudo apt install -y "$PKG"; then
            echo "Installation failed."
            exit 1
        fi
        if dpkg -s "$PKG" 2>/dev/null | grep -q '^Status: install ok installed'; then
            echo "Installation verified."
        else
            echo "Verification failed."
            exit 1
        fi
        ;;
    [Nn]|[Nn][Oo])
        echo "Installation cancelled."
        exit 0
        ;;
    *)
        echo "Invalid input. Nothing was installed."
        exit 2
        ;;
esac
