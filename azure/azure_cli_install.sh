#!/usr/bin/env bash


<<COMMENT

  Summary:
  The following code will install the Azure command line interface.

  Note: Pass through the current subscription when running the command.

  To configure:
    az account set --subscription $(SUBSCRIPTION)
    az login --allow-no-subscriptions

COMMENT


if [ -f /etc/os-release ]; then
    . /etc/os-release
    case "$ID" in
        ubuntu|debian)
            echo "Detected Ubuntu/Debian based system."
            sudo apt update
            sudo apt install -y python3-pip
            ;;
        fedora)
            echo "Detected Fedora based system."
            sudo dnf install -y python3-pip
            ;;
        arch)
            echo "Detected Arch Linux based system."
            sudo pacman -Syu --noconfirm python-pip
            ;;
        *)
            echo "Unsupported operating system: $ID"
            ;;
    esac
else
    echo "Cannot detect operating system."
fi

sudo pip3 install azure-cli

az login --use-device-code