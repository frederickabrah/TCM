#!/data/data/com.termux/files/usr/bin/bash
# Termux CLI Manager Setup Script

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print functions
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running on Termux
check_termux() {
    if [ ! -d "/data/data/com.termux" ]; then
        print_error "This script is intended for Termux on Android."
        print_error "Please run this script in Termux environment."
        exit 1
    fi
    print_success "Termux environment detected"
}

# Update package lists
update_packages() {
    print_info "Updating package lists..."
    pkg update -y
    if [ $? -eq 0 ]; then
        print_success "Package lists updated"
    else
        print_error "Failed to update package lists"
        exit 1
    fi
}

# Install dependencies
install_dependencies() {
    print_info "Installing required dependencies..."
    
    # List of required packages
    packages=("python" "nodejs" "npm" "ripgrep")
    
    # Install packages
    pkg install -y "${packages[@]}"
    
    if [ $? -eq 0 ]; then
        print_success "Dependencies installed successfully"
    else
        print_error "Failed to install dependencies"
        exit 1
    fi
}

# Download the main script
    download_script() {
        print_info "Downloading Termux CLI Manager..."
        
        # Determine download URL
        DOWNLOAD_URL="https://raw.githubusercontent.com/frederickabrah/TCM/main/termux_cli_manager.py"
        
        # Download the script
        if command -v curl > /dev/null; then
            curl -O "$DOWNLOAD_URL"
        elif command -v wget > /dev/null; then
            wget "$DOWNLOAD_URL"
        else
            print_error "Neither curl nor wget found. Please install one of them."
            exit 1
        fi

# Make script executable
make_executable() {
    print_info "Making script executable..."
    chmod +x termux_cli_manager.py
    
    if [ $? -eq 0 ]; then
        print_success "Script is now executable"
    else
        print_error "Failed to make script executable"
        exit 1
    fi
}

# Optional: Move to PATH directory
move_to_path() {
    print_info "Moving script to ~/.local/bin for easy access..."
    
    # Create directory if it doesn't exist
    mkdir -p ~/.local/bin
    
    # Move the script
    mv termux_cli_manager.py ~/.local/bin/tcm
    
    if [ $? -eq 0 ]; then
        print_success "Script moved to ~/.local/bin/tcm"
        print_info "You can now run the tool with: tcm"
    else
        print_error "Failed to move script to PATH"
        print_info "You can still run the tool with: python3 termux_cli_manager.py"
    fi
}

# Verify installation
verify_installation() {
    print_info "Verifying installation..."
    
    if [ -f "~/.local/bin/tcm" ]; then
        # Test the command
        ~/.local/bin/tcm --help > /dev/null 2>&1
        if [ $? -eq 0 ]; then
            print_success "Installation verified successfully"
            return 0
        fi
    elif [ -f "termux_cli_manager.py" ]; then
        # Test the script
        python3 termux_cli_manager.py --help > /dev/null 2>&1
        if [ $? -eq 0 ]; then
            print_success "Installation verified successfully"
            return 0
        fi
    fi
    
    print_warning "Could not verify installation. You may need to check the installation manually."
}

# Main setup function
main() {
    print_info "Starting Termux CLI Manager Setup..."
    
    # Check environment
    check_termux
    
    # Update packages
    update_packages
    
    # Install dependencies
    install_dependencies
    
    # Download script
    download_script
    
    # Make executable
    make_executable
    
    # Ask user if they want to move to PATH
    echo
    print_info "Would you like to move the script to ~/.local/bin for easy access? (y/N)"
    read -r response
    if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
        move_to_path
    else
        print_info "Script will remain in the current directory"
        print_info "You can run it with: python3 termux_cli_manager.py"
    fi
    
    # Verify installation
    verify_installation
    
    # Final instructions
    echo
    print_success "Setup completed!"
    echo
    print_info "Quick start commands:"
    echo "  - Interactive mode: python3 termux_cli_manager.py"
    if [ -f "~/.local/bin/tcm" ]; then
        echo "  - Interactive mode: tcm"
    fi
    echo "  - Install both CLIs: python3 termux_cli_manager.py --do-everything"
    echo "  - Get help: python3 termux_cli_manager.py --help"
    echo
    print_info "For detailed usage instructions, see the README.md file."
}

# Run main function
main "$@"