# Termux CLI Manager Package

A comprehensive manager and fixer for Gemini CLI (@google/gemini-cli) and Qwen CLI (@qwen-code/qwen-code) on Termux (Android).

## Package Contents

- `termux_cli_manager.py` - Main management script
- `README.md` - Basic usage instructions
- `USAGE_GUIDE.md` - Comprehensive usage guide
- `TECHNICAL_DOCS.md` - Technical documentation
- `setup.sh` - Automated installation script
- `LICENSE` - MIT License

## Installation

### Method 1: Quick Installation (Recommended)
```bash
# Download and run the setup script
curl -O https://raw.githubusercontent.com/frederickabrah/TCM/main/setup.sh
chmod +x setup.sh
./setup.sh
```

### Method 2: Manual Installation
```bash
# Install dependencies
pkg update -y
pkg install python nodejs npm ripgrep

# Download the main script
curl -O https://raw.githubusercontent.com/frederickabrah/TCM/main/termux_cli_manager.py
chmod +x termux_cli_manager.py

# (Optional) Move to a directory in your PATH
mv termux_cli_manager.py ~/.local/bin/tcm
```

### Method 3: Git Clone
```bash
# Clone the repository
git clone https://github.com/frederickabrah/TCM.git
cd TCM

# Make the script executable
chmod +x termux_cli_manager.py

# (Optional) Move to a directory in your PATH
mv termux_cli_manager.py ~/.local/bin/tcm
```

## Usage

After installation, you can use the tool in two ways:

### Interactive Mode
```bash
python3 termux_cli_manager.py
```

### Command-Line Mode
```bash
# Install both CLIs
python3 termux_cli_manager.py --install-gemini --install-qwen

# Update both CLIs
python3 termux_cli_manager.py --update-gemini --update-qwen

# Patch both CLIs
python3 termux_cli_manager.py --patch-both

# Do everything at once
python3 termux_cli_manager.py --do-everything
```

## Features

- ✅ Install, update, and uninstall both Gemini CLI and Qwen CLI
- ✅ Automatic patching to fix Android compatibility issues
- ✅ Interactive menu and CLI flags support
- ✅ Backup system to preserve original files
- ✅ Auto-patch scripts that survive updates
- ✅ Dependency checking and installation
- ✅ File-based logging for troubleshooting
- ✅ Configuration file support
- ✅ Version selection for installations
- ✅ Verification of installations
- ✅ Rollback capabilities
- ✅ Auto-update mechanism for the tool itself

## Requirements

- Termux installed on Android device
- Internet connection for downloading packages
- Approximately 100MB of free storage space

## Support

For issues, bug reports, or feature requests, please create an issue on the GitHub repository.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.