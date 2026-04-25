#!/usr/bin/env bash


<<COMMENT

  Summary:
    Install the GCP SDK tool.

  Reference:
    - https://cloud.google.com/sdk/docs/install#deb
  
COMMENT


if [ -f /etc/os-release ]; then
    . /etc/os-release
    case "$ID" in
        ubuntu|debian)
            echo "Detected Ubuntu/Debian based system."
            echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main" | sudo tee -a /etc/apt/sources.list.d/google-cloud-sdk.list
            sudo apt-get install -y apt-transport-https ca-certificates gnupg
            curl https://packages.cloud.google.com/apt/doc/apt-key.gpg | sudo apt-key --keyring /usr/share/keyrings/cloud.google.gpg add -
            sudo apt-get update && sudo apt-get install -y google-cloud-sdk
            ;;
        fedora)
            echo "Detected Fedora based system."
            sudo dnf install -y dnf-plugins-core
            sudo tee -a /etc/yum.repos.d/google-cloud-sdk.repo << EOM
[google-cloud-sdk]
name=Google Cloud SDK
baseurl=https://packages.cloud.google.com/yum/repos/cloud-sdk-el7-x86_64
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://packages.cloud.google.com/yum/doc/yum-key.gpg https://packages.cloud.google.com/yum/doc/rpm-package-key.gpg
EOM
            sudo dnf install -y google-cloud-sdk
            ;;
        arch)
            echo "Detected Arch Linux based system."
            sudo pacman -Syu --noconfirm curl
            curl -O https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-485.0.0-linux-x86_64.tar.gz
            tar -xf google-cloud-sdk-485.0.0-linux-x86_64.tar.gz
            ./google-cloud-sdk/install.sh
            source ./google-cloud-sdk/path.bash.inc
            ;;
        *)
            echo "Unsupported operating system: $ID"
            ;;
    esac
else
    echo "Cannot detect operating system."
fi

gcloud auth login