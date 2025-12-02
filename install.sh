#!/bin/bash

echo "Checking dependencies for BashCord..."

deps=("curl" "jq")
missing=0

for dep in "${deps[@]}"; do
    if command -v "$dep" &> /dev/null; then
        echo -e "\033[0;32m[OK]\033[0m $dep is installed."
    else
        echo -e "\033[0;31m[MISSING]\033[0m $dep is not installed."
        missing=1
    fi
done

if [[ $missing -eq 1 ]]; then
    echo "Please install missing dependencies using your package manager (apt, brew, pacman, etc)"
    exit 1
else
    echo "All set, you can now use BashCord."
fi
