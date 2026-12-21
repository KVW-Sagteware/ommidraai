#!/usr/bin/env bash

set -euo pipefail

force=false
while getopts "f" opt; do
	case "$opt" in
		f) force=true ;;
		*) echo "Usage: $0 [-f] Force" >&2; exit 1 ;;
	esac
done


if [[ "$force" == true ]] || ! command -v docker >/dev/null 2>&1; then
	echo " Setting up Docker"
	echo "=="
	
	echo "Updating system..."
	echo "---"
	sudo apt update
	sudo apt upgrade -y
	echo "---"
	echo

	echo "Installing prerequisites..."
	echo "---"
	sudo apt install -y curl
	echo "---"
	echo
	
	echo "Installing Docker..."
	echo "---"
	curl -fsSL https://get.docker.com | sudo sh
	echo "---"
	echo
	
	echo "Enabling Docker..."
	echo "---"
	sudo systemctl enable --now docker
	echo "---"
	echo
	
	echo "Adding $USER to the docker group..."
	echo "---"
	sudo usermod -aG docker "$USER"
	echo "---"
	echo
	
	echo "=="
	echo
	echo "Docker installation complete!"
	echo
	echo "Docker version:"
	echo "---"
	sudo docker --version
	echo "---"
	
	echo
	echo "Docker Compose version:"
	echo "---"
	sudo docker compose version
	echo "---"
	
	echo
	echo "IMPORTANT:"
	echo "Please log out and log back in before continuing."
	echo
	echo "After logging back in, test Docker with:"
	echo "    docker run hello-world"
else
	echo "Docker already installed, skipping (use -f to force)."
fi
