#!/bin/bash

# Make the script executable inside the container
set -e

# Install font dependencies if they're not already installed
apt-get update && apt-get install -y fontconfig xfonts-utils

# Create fonts directory if it doesn't exist
mkdir -p /usr/share/fonts/truetype/custom

# Copy fonts from mounted volume to system fonts directory (if present)
if [ -d /custom-fonts ] && compgen -G "/custom-fonts/*" > /dev/null; then
	echo "Installing custom fonts from /custom-fonts"
	cp -rf /custom-fonts/* /usr/share/fonts/truetype/custom/
else
	echo "No custom fonts found in /custom-fonts; skipping"
fi

# Update font cache
fc-cache -f -v

# Start the original entrypoint
exec /app/ds/run-document-server.sh