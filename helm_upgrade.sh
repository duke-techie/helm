#!/bin/bash
# Get current appVersion
c_v=$(awk '/^appVersion:/ {print $2}' ./duke/Chart.yaml)

echo "Current application version: $c_v"

# Ask user for new version
read -p "Enter version you want to upgrade: " u

# Validate input
if [[ -z "$u" ]]; then
    echo "Error: Version cannot be empty"
    exit 1
fi

# Update appVersion in Chart.yaml
sed -i "s/^appVersion:.*/appVersion: $u/" ./duke/Chart.yaml

# Upgrade Helm release
helm upgrade my-duke ./duke -n duke -f ./duke/values.yaml

echo "Helm upgrade completed."

