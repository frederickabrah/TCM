# Termux CLI Manager - Directory Structure

```
/data/data/com.termux/files/home/fix/
├── termux_cli_manager.py          # Main application script
├── setup.sh                       # Complete setup script
├── install.sh                     # Quick install script
├── gemini-manager.sh              # Legacy Gemini manager (reference)
├── termux_cli_ffix.py             # Legacy fix script (reference)
├── README.md                      # Basic project information
├── USAGE_GUIDE.md                 # Comprehensive usage guide
├── TECHNICAL_DOCS.md              # Technical documentation
├── PACKAGE.md                     # Packaging information
├── PROJECT_SUMMARY.md             # Project summary
├── FILE_LIST.md                   # Complete file list
├── VERSION.json                   # Version tracking
├── package.json                   # Project metadata
├── LICENSE                        # MIT License
├── termux_cli_manager.bak         # Backup files
├── termux_cli_manager.py.backup   # Backup files
├── termux_cli_manager.py.bak      # Backup files
├── termux_cli_manager.py.bak.bak  # Backup files
├── .qwen/                         # Project metadata directory
│   └── PROJECT_SUMMARY.md         # Development progress tracking
```

## Configuration Directory (Created on First Run)
```
~/.termux_cli_manager/
├── config.json                    # User configuration
├── manager.log                    # Operation logs
```

## Auto-Created Files (During Operation)
```
~/                                                 # User home directory
├── gemini-auto-patch.js                          # Auto-patch script for Gemini
├── qwen-auto-patch.js                            # Auto-patch script for Qwen
├── .gyp/                                         # Node-gyp configuration directory
│   └── include.gypi                              # Node-gyp fix file
└── .npm/_logs/                                   # npm log directory (if exists)
```

## Node Modules Directories (Created by npm)
```
/data/data/com.termux/files/usr/lib/node_modules/
├── @google/
│   └── gemini-cli/                               # Gemini CLI installation
│       ├── node_modules/
│       │   ├── @joshua.litt/
│       │   │   └── get-ripgrep/
│       │   │       └── dist/
│       │   │           └── downloadRipGrep.js    # Patched file
│       │   └── @lvce-editor/
│       │       └── ripgrep/                      # Alternative ripgrep module
│       └── package.json                          # Package file (patched)
└── @qwen-code/
    └── qwen-code/                                # Qwen CLI installation
        ├── dist/
        │   └── index.js                          # Patched file
        ├── qwen-rg-wrapper.js                    # Created wrapper file
        └── package.json                          # Package file (patched)
```

This directory structure shows how the Termux CLI Manager organizes its files and interacts with the system to provide a complete solution for managing AI CLI tools on Android Termux.