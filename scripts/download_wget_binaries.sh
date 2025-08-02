#!/bin/bash

# Script to download wget binaries for all platforms

echo "Downloading wget binaries for Clona..."

# Create directories if they don't exist
mkdir -p assets/bin/win
mkdir -p assets/bin/mac
mkdir -p assets/bin/linux

# Linux binary
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "Copying Linux wget binary..."
    if command -v wget &> /dev/null; then
        cp $(which wget) assets/bin/linux/wget
        chmod +x assets/bin/linux/wget
        echo "✓ Linux wget binary copied"
    else
        echo "✗ wget not found on system. Please install it first: sudo apt-get install wget"
    fi
fi

# macOS binary
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Copying macOS wget binary..."
    if command -v wget &> /dev/null; then
        cp $(which wget) assets/bin/mac/wget
        chmod +x assets/bin/mac/wget
        echo "✓ macOS wget binary copied"
    else
        echo "✗ wget not found on system. Please install it first: brew install wget"
    fi
fi

# Windows binary - download from external source
echo ""
echo "For Windows binary:"
echo "1. Download wget.exe from: https://eternallybored.org/misc/wget/"
echo "2. Place it in: assets/bin/win/wget.exe"
echo ""

# Download GPL license
echo "Downloading GPL license..."
curl -o assets/bin/GPL-LICENSE.txt https://www.gnu.org/licenses/gpl-3.0.txt 2>/dev/null || \
wget -O assets/bin/GPL-LICENSE.txt https://www.gnu.org/licenses/gpl-3.0.txt 2>/dev/null || \
echo "Please manually download GPL license from https://www.gnu.org/licenses/gpl-3.0.txt"

echo ""
echo "Done! Remember to:"
echo "1. Add Windows wget.exe manually"
echo "2. Include GPL-LICENSE.txt in your distribution"
echo "3. Test the binaries on each platform"