# Termux CLI Manager

A comprehensive manager and fixer for Gemini CLI (@google/gemini-cli) and Qwen CLI (@qwen-code/qwen-code) on Termux (Android).

## Table of Contents

- [Overview](#overview)
- [The Problem](#the-problem)
- [The Solution](#the-solution)
- [Features](#features)
- [Installation](#installation)
- [Usage](#usage)
  - [Interactive Mode](#interactive-mode)
  - [Command-Line Interface](#command-line-interface)
- [How It Works](#how-it-works)
  - [Gemini CLI Fix](#gemini-cli-fix)
  - [Qwen CLI Fix](#qwen-cli-fix)
- [Configuration](#configuration)
- [Logging](#logging)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)

## Overview

This tool provides a unified solution for managing both Gemini CLI and Qwen CLI on Termux. It handles installation, updating, uninstallation, patching, and verification of both tools, along with fixing the common Android compatibility issues they face.

## The Problem

Both `@google/gemini-cli` and `@qwen-code/qwen-code` fail to install on Termux because their ripgrep dependency doesn't recognize `android` as a platform. This results in errors like:

```
gyp: Undefined variable android_ndk_path in binding.gyp while trying to load binding.gyp
gyp ERR! stack Error: gyp failed with exit code: 1
...
VError: Unknown platform: android at getTarget (.../downloadRipGrep.js:60:13)
```

## The Solution

This manager solves these issues by:

1. **For Gemini CLI**: Modifying the `downloadRipGrep.js` file to recognize `android` as a platform and use the system-installed ripgrep
2. **For Qwen CLI**: Creating a wrapper that redirects ripgrep calls to the system-installed ripgrep
3. **Auto-patching**: Creating auto-patch scripts that survive package updates
4. **Dependency management**: Ensuring all required dependencies are installed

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

## Installation

1. Ensure you have Termux installed on your Android device
2. Install required dependencies:
   ```bash
   pkg install python nodejs npm ripgrep
   ```
3. Download the script:
   ```bash
   curl -O https://raw.githubusercontent.com/frederickabrah/TCM/main/termux_cli_manager.py
   chmod +x termux_cli_manager.py
   ```

## Usage

### Interactive Mode

Run the script without arguments to launch the interactive menu:

```bash
python3 termux_cli_manager.py
```

This will present a menu with options like:
```
1) Install Gemini
2) Update Gemini
3) Uninstall Gemini
4) Install Qwen
5) Update Qwen
6) Uninstall Qwen
7) Patch Gemini
8) Patch Qwen
9) Patch both
10) Ensure ripgrep (pkg install)
11) Rollback Gemini patches
12) Rollback Qwen patches
13) Do everything (install both -> ripgrep -> patch -> rebuild)
14) Verify installations
15) Show log file
0) Exit
```

### Command-Line Interface

You can also use command-line flags for automation:

```bash
# Install both CLIs
python3 termux_cli_manager.py --install-gemini --install-qwen

# Update both CLIs
python3 termux_cli_manager.py --update-gemini --update-qwen

# Patch both CLIs
python3 termux_cli_manager.py --patch-both

# Ensure ripgrep is installed
python3 termux_cli_manager.py --ensure-rg

# Do everything
python3 termux_cli_manager.py --do-everything

# Verify installations
python3 termux_cli_manager.py --verify

# Enable verbose logging
python3 termux_cli_manager.py --verbose --install-gemini
```

## How It Works

### Gemini CLI Fix

The script modifies the `downloadRipGrep.js` file in the Gemini CLI package to:

1. Add `android` as a recognized platform that returns `system-installed`
2. Skip the binary download process when the target is `system-installed`
3. Use the system-installed ripgrep instead

### Qwen CLI Fix

The script creates a wrapper for Qwen CLI that:

1. Creates a `qwen-rg-wrapper.js` file that spawns the system `rg` command
2. Modifies `dist/index.js` to import and use this wrapper
3. Redirects all ripgrep calls to the system-installed ripgrep

### Auto-Patching

To ensure patches survive package updates, the script:

1. Creates auto-patch scripts (`gemini-auto-patch.js` and `qwen-auto-patch.js`)
2. Adds these scripts as `postinstall` hooks in the respective `package.json` files
3. Automatically reapplies patches after each npm install/update

## Configuration

The script creates a configuration directory at `~/.termux_cli_manager/` with:

- `config.json`: User preferences and settings
- `manager.log`: Log file with detailed operation information

## Logging

All operations are logged to `~/.termux_cli_manager/manager.log`. Use the `--verbose` flag for more detailed logging.

In the interactive menu, option 15 allows you to view the log file directly.

## Troubleshooting

### Common Issues

1. **Installation fails with dependency errors**
   - Run with `--verbose` flag to see detailed error messages
   - Ensure all required dependencies are installed: `pkg install python nodejs npm ripgrep`

2. **Patching fails**
   - Check if the target files exist
   - Verify permissions on the files
   - Use rollback options to restore original files

3. **Commands not found after installation**
   - Verify the installation with the verification option
   - Check if the global npm bin directory is in your PATH

### Log Analysis

Check the log file for detailed error information:
```bash
cat ~/.termux_cli_manager/manager.log
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Testing

The script includes a comprehensive test suite in the `tests/` directory:

```bash
# Run all tests
python -m pytest tests/ -v

# Run specific test
python -m pytest tests/test_syntax.py
```

The test suite includes:
- Syntax verification (`test_syntax.py`)
- Dry-run functionality tests (`test_dry_run_patch.py`)
- Idempotence verification (`test_idempotence.py`)

## Author

Created by Frederick Abraham as an open-source solution for the community.

## Acknowledgments

- Thanks to the Gemini and Qwen development teams for creating these amazing CLI tools
- Inspired by various community efforts to make CLI tools work on Android