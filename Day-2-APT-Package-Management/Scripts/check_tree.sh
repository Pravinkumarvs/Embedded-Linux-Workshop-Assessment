#!/bin/bash
# Checks whether the tree package is installed.
# If it is missing, the script asks before installing it.

if dpkg -s tree 2>/dev/null | grep -q "Status: install ok installed"; then
    echo "tree is already installed."
    exit 0
fi

echo "tree is not installed."
read -p "Do you want to install it now? (y/n): " answer

case "$answer" in
    y|Y|yes|YES)
        sudo apt install -y tree
        if dpkg -s tree 2>/dev/null | grep -q "Status: install ok installed"; then
            echo "tree was installed successfully."
        else
            echo "installation failed."
            exit 1
        fi
        ;;
    n|N|no|NO)
        echo "installation cancelled."
        ;;
    *)
        echo "invalid answer. nothing was installed."
        exit 2
        ;;
esac
