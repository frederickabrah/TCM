#!/bin/bash
# Quick Install Script for Termux CLI Manager

# Download and install the Termux CLI Manager

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Print functions
print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_info() {
    echo -e "${YELLOW}[INFO]${NC} $1"
}

# Check if running on Termux
if [ ! -d "/data/data/com.termux" ]; then
    print_error "This script is intended for Termux on Android."
    exit 1
fi

# Install dependencies
print_info "Installing dependencies..."
pkg update -y && pkg install -y python nodejs npm ripgrep

# Download the main script
print_info "Downloading Termux CLI Manager..."
curl -O https://raw.githubusercontent.com/frederickabrah/TCM/main/termux_cli_manager.py

# Make it executable
chmod +x termux_cli_manager.py

# Move to PATH
mkdir -p ~/.local/bin
mv termux_cli_manager.py ~/.local/bin/tcm

print_success "Termux CLI Manager installed successfully!"
print_info "You can now use the tool with: tcm"
print_info "Run 'tcm --help' for usage information."