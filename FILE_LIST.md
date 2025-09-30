# Termux CLI Manager - Complete File List

## Core Files
1. `termux_cli_manager.py` - Main management script
2. `VERSION.json` - Version tracking file

## Documentation
3. `README.md` - Basic usage instructions
4. `USAGE_GUIDE.md` - Comprehensive usage guide
5. `TECHNICAL_DOCS.md` - Technical documentation
6. `PACKAGE.md` - Packaging information

## Installation Scripts
7. `setup.sh` - Complete setup script
8. `install.sh` - Quick install script

## Configuration Directory
9. `~/.termux_cli_manager/config.json` - User configuration (created on first run)
10. `~/.termux_cli_manager/manager.log` - Log file (created on first run)

## Auto-Patch Scripts (created dynamically)
11. `~/gemini-auto-patch.js` - Auto-patch script for Gemini CLI
12. `~/qwen-auto-patch.js` - Auto-patch script for Qwen CLI
13. `~/.gyp/include.gypi` - Node-gyp fix file (created when needed)

## Patch Files (created dynamically)
14. `qwen-rg-wrapper.js` - Ripgrep wrapper for Qwen CLI (created when needed)

## Summary

This project provides a complete solution for managing Gemini CLI and Qwen CLI on Termux/Android environments. It addresses platform-specific compatibility issues through targeted patching and configuration fixes, while providing an easy-to-use interface for installation, updating, and maintenance of both tools.