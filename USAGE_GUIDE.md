# Comprehensive Usage Guide for Termux CLI Manager

## Table of Contents
- [Installation Guide](#installation-guide)
- [Basic Usage](#basic-usage)
- [Interactive Mode](#interactive-mode)
- [Command-Line Interface](#command-line-interface)
- [Advanced Usage Examples](#advanced-usage-examples)
- [Troubleshooting](#troubleshooting)
- [Maintenance](#maintenance)

## Installation Guide

### Prerequisites
Before using the Termux CLI Manager, ensure you have Termux installed on your Android device and the required dependencies:

```bash
# Update package lists
pkg update -y

# Install required dependencies
pkg install python nodejs npm ripgrep
```

### Installing the Manager Script
Download the script to your home directory:

```bash
curl -O https://raw.githubusercontent.com/frederickabrah/TCM/main/termux_cli_manager.py
chmod +x termux_cli_manager.py
```

For convenience, you can also move it to a directory in your PATH:

```bash
mv termux_cli_manager.py ~/.local/bin/tcm
```

## Basic Usage

### First Run
When you first run the script, it will check for dependencies and create the necessary configuration directory:

```bash
python3 termux_cli_manager.py
```

You'll see the interactive menu with all available options.

### Quick Start
To quickly install and patch both CLI tools:

```bash
python3 termux_cli_manager.py --do-everything
```

This command will:
1. Install both Gemini and Qwen CLI
2. Ensure ripgrep is installed
3. Apply all necessary patches
4. Rebuild any necessary components

## Interactive Mode

The interactive mode provides a user-friendly menu system for managing your CLI tools:

```bash
python3 termux_cli_manager.py
```

### Menu Options Explained

1. **Install Gemini** - Installs the Gemini CLI with version selection
2. **Update Gemini** - Updates Gemini to the latest version or selected version
3. **Uninstall Gemini** - Completely removes Gemini CLI
4. **Install Qwen** - Installs the Qwen CLI with version selection
5. **Update Qwen** - Updates Qwen to the latest version or selected version
6. **Uninstall Qwen** - Completely removes Qwen CLI
7. **Patch Gemini** - Applies patches to fix Android compatibility issues for Gemini
8. **Patch Qwen** - Applies patches to fix Android compatibility issues for Qwen
9. **Patch both** - Applies patches to both CLI tools
10. **Ensure ripgrep** - Installs or verifies ripgrep installation
11. **Rollback Gemini patches** - Removes all patches and restores original files for Gemini
12. **Rollback Qwen patches** - Removes all patches and restores original files for Qwen
13. **Do everything** - Complete installation and setup process for both tools
14. **Verify installations** - Checks if both CLI tools are working correctly
15. **Show log file** - Displays the contents of the log file
16. **Fix node-gyp** - Applies fix for node-gyp Android compilation issues
17. **Check for updates** - Checks for updates to the Termux CLI Manager itself
0. **Exit** - Exits the program

## Command-Line Interface

The CLI mode allows for automation and scripting:

### Installation Commands
```bash
# Install only Gemini CLI
python3 termux_cli_manager.py --install-gemini

# Install only Qwen CLI
python3 termux_cli_manager.py --install-qwen

# Install both CLIs
python3 termux_cli_manager.py --install-gemini --install-qwen

# Install specific versions
python3 termux_cli_manager.py --install-gemini --install-qwen --verbose
```

### Update Commands
```bash
# Update only Gemini CLI
python3 termux_cli_manager.py --update-gemini

# Update only Qwen CLI
python3 termux_cli_manager.py --update-qwen

# Update both CLIs
python3 termux_cli_manager.py --update-gemini --update-qwen
```

### Uninstallation Commands
```bash
# Uninstall only Gemini CLI
python3 termux_cli_manager.py --uninstall-gemini

# Uninstall only Qwen CLI
python3 termux_cli_manager.py --uninstall-qwen

# Uninstall both CLIs
python3 termux_cli_manager.py --uninstall-gemini --uninstall-qwen
```

### Patching Commands
```bash
# Patch only Gemini CLI
python3 termux_cli_manager.py --patch-gemini

# Patch only Qwen CLI
python3 termux_cli_manager.py --patch-qwen

# Patch both CLIs
python3 termux_cli_manager.py --patch-both

# Ensure ripgrep is installed
python3 termux_cli_manager.py --ensure-rg

# Fix node-gyp issues
python3 termux_cli_manager.py --fix-node-gyp
```

### Verification and Maintenance
```bash
# Verify both installations
python3 termux_cli_manager.py --verify

# Rollback patches for Gemini
python3 termux_cli_manager.py --rollback-gemini

# Rollback patches for Qwen
python3 termux_cli_manager.py --rollback-qwen

# Enable verbose logging
python3 termux_cli_manager.py --verbose --install-gemini
```

### Combination Commands
```bash
# Install both CLIs with verbose output
python3 termux_cli_manager.py --install-gemini --install-qwen --verbose

# Update and patch both CLIs
python3 termux_cli_manager.py --update-gemini --update-qwen --patch-both

# Full maintenance cycle
python3 termux_cli_manager.py --do-everything --verbose
```

## Advanced Usage Examples

### Example 1: Setting Up a New Environment
```bash
# Ensure all dependencies are installed
pkg update -y && pkg install python nodejs npm ripgrep

# Download and make executable
curl -O https://raw.githubusercontent.com/frederickabrah/TCM/main/termux_cli_manager.py
chmod +x termux_cli_manager.py

# Install and configure everything
python3 termux_cli_manager.py --do-everything --verbose
```

### Example 2: Updating with Version Selection
```bash
# Update Gemini to a specific version
python3 termux_cli_manager.py --update-gemini

# When prompted, select the desired version from the list
# The script will show available versions and ask for your choice
```

### Example 3: Automated Script for Regular Maintenance
Create a bash script for regular maintenance:

```bash
#!/data/data/com.termux/files/usr/bin/bash
# maintenance.sh

echo "Starting Termux CLI Maintenance..."

# Update both CLIs
python3 ~/termux_cli_manager.py --update-gemini --update-qwen

# Verify installations
python3 ~/termux_cli_manager.py --verify

# Apply patches if needed
python3 ~/termux_cli_manager.py --patch-both

echo "Maintenance complete!"
```

Make it executable and run:
```bash
chmod +x maintenance.sh
./maintenance.sh
```

### Example 4: Troubleshooting Installation Issues
If you encounter installation issues:

```bash
# Enable verbose logging to see detailed output
python3 termux_cli_manager.py --verbose --install-gemini

# If installation fails, try with --ignore-scripts flag
python3 termux_cli_manager.py --install-gemini --verbose

# Check the log file for detailed error information
python3 termux_cli_manager.py --show-log
```

### Example 5: Rolling Back Changes
If you need to undo changes:

```bash
# Rollback patches for both tools
python3 termux_cli_manager.py --rollback-gemini --rollback-qwen

# Or use the interactive menu to select rollback options
python3 termux_cli_manager.py
# Then select options 11 and 12
```

### Example 6: Custom Installation Script
For automated deployment in containers or new devices:

```bash
#!/data/data/com.termux/files/usr/bin/bash
# setup.sh

# Install dependencies
pkg update -y
pkg install -y python nodejs npm ripgrep

# Download manager
curl -O https://raw.githubusercontent.com/frederickabrah/TCM/main/termux_cli_manager.py
chmod +x termux_cli_manager.py

# Install and patch both CLIs
python3 termux_cli_manager.py --install-gemini --install-qwen --patch-both --fix-node-gyp --ensure-rg

# Verify installation
python3 termux_cli_manager.py --verify

echo "Setup complete! You can now use gemini and qwen commands."
```

## Troubleshooting

### Common Issues and Solutions

#### Issue 1: Installation Fails with Dependency Errors
```bash
# Solution: Run with verbose output to see detailed errors
python3 termux_cli_manager.py --verbose --install-gemini

# If that fails, try installing with --ignore-scripts
python3 termux_cli_manager.py --install-gemini --verbose
```

#### Issue 2: Commands Not Found After Installation
```bash
# Solution: Verify installation and check PATH
python3 termux_cli_manager.py --verify

# Check if global npm bin is in PATH
echo $PATH | grep -o "/data/data/com.termux/files/usr/bin"
```

#### Issue 3: Patching Fails
```bash
# Solution: Check log file for details
python3 termux_cli_manager.py --show-log

# Try manual rollback and re-patch
python3 termux_cli_manager.py --rollback-gemini --patch-gemini
```

#### Issue 4: Node-gyp Compilation Errors
```bash
# Solution: Apply node-gyp fix and retry
python3 termux_cli_manager.py --fix-node-gyp --install-gemini
```

### Log Analysis
The log file at `~/.termux_cli_manager/manager.log` contains detailed information about all operations:

```bash
# View recent log entries
tail -n 50 ~/.termux_cli_manager/manager.log

# Search for errors
grep -i "error" ~/.termux_cli_manager/manager.log

# View all log entries from today
grep "$(date +%Y-%m-%d)" ~/.termux_cli_manager/manager.log
```

## Maintenance

### Regular Maintenance Tasks

1. **Update CLIs Regularly**:
   ```bash
   python3 termux_cli_manager.py --update-gemini --update-qwen
   ```

2. **Verify Installations**:
   ```bash
   python3 termux_cli_manager.py --verify
   ```

3. **Check Log Files**:
   ```bash
   python3 termux_cli_manager.py --show-log
   ```

### Backup and Recovery

The script automatically creates backups of modified files with a `.bak` extension. If you need to manually restore a file:

```bash
# Example for restoring a patched file
cp /data/data/com.termux/files/usr/lib/node_modules/@google/gemini-cli/node_modules/@joshua.litt/get-ripgrep/dist/downloadRipGrep.js.bak \
   /data/data/com.termux/files/usr/lib/node_modules/@google/gemini-cli/node_modules/@joshua.litt/get-ripgrep/dist/downloadRipGrep.js
```

### Configuration Management

The configuration file at `~/.termux_cli_manager/config.json` stores user preferences. You can manually edit it if needed:

```json
{
  "last_gemini_version": "0.5.5",
  "last_qwen_version": "0.0.12",
  "ripgrep_method": "system",
  "auto_patch_enabled": true
}
```

### Updating the Manager Script

To update the manager script itself:

```bash
# Backup current version
cp termux_cli_manager.py termux_cli_manager.py.backup

# Download new version
curl -O https://raw.githubusercontent.com/frederickabrah/TCM/main/termux_cli_manager.py
chmod +x termux_cli_manager.py

# Verify it works
python3 termux_cli_manager.py --help
```

## Best Practices

1. **Regular Updates**: Keep both CLI tools updated for the latest features and security fixes
2. **Log Monitoring**: Regularly check logs for any issues or warnings
3. **Backup Configuration**: Keep a backup of your configuration file
4. **Test After Updates**: Always verify installations after updates
5. **Use Verbose Mode**: When troubleshooting, use `--verbose` flag for detailed output

This comprehensive guide should help you effectively use the Termux CLI Manager to install, update, and maintain both Gemini and Qwen CLI tools on your Android device.

YOU COULD SPONSOR THIS TOOL BY BUYING ME A COFFEE OR BUY ME THE SUGAY FOR THE COFFE JUST SAYING THOUGH  

I WILL REALLY APPRECIATE
