# Technical Documentation for Termux CLI Manager

## Architecture Overview

The Termux CLI Manager is a Python-based tool that provides comprehensive management of AI CLI tools (Gemini and Qwen) on Android Termux environments. It addresses platform-specific compatibility issues through targeted patching and configuration fixes.

### Core Components

1. **Main Manager Script** (`termux_cli_manager.py`) - Central control hub
2. **Patch Scripts** - Auto-generated JavaScript files for persistent patching
3. **Configuration System** - JSON-based user preferences and state management
4. **Logging Framework** - File-based operation tracking
5. **Dependency Manager** - Automated dependency checking and installation

## Detailed Technical Implementation

### Node-gyp Fix for Android

**Problem**: Native Node.js modules fail to compile on Termux due to node-gyp not recognizing the Android platform.

**Solution**: 
```python
def fix_node_gyp_on_android():
    """Creates ~/.gyp/include.gypi with android_ndk_path variable"""
    gyp_dir = Path.home() / ".gyp"
    gypi_file = gyp_dir / "include.gypi"
    gypi_content = "{ 'variables': { 'android_ndk_path': '' } }"
    
    gyp_dir.mkdir(exist_ok=True)
    gypi_file.write_text(gypi_content + "\n")
```

This creates the necessary configuration file that satisfies node-gyp's requirements for Android builds.

### Gemini CLI Patching System

#### Target Files
- `@google/gemini-cli/node_modules/@joshua.litt/get-ripgrep/dist/downloadRipGrep.js`
- `@google/gemini-cli/node_modules/@lvce-editor/ripgrep/src/downloadRipGrep.js`
- `@google/gemini-cli/node_modules/@lvce-editor/ripgrep/dist/downloadRipGrep.js`

#### Patching Process

1. **Platform Recognition**:
   ```javascript
   case 'android':
       console.info('Using system ripgrep from PATH on Android');
       return 'system-installed';
   ```

2. **Early Return Logic**:
   ```javascript
   export const downloadRipGrep = async (overrideBinPath) => {
       const target = getTarget();
       if (target === 'system-installed') {
           console.info('Skipping ripgrep download, using rg from PATH');
           return;
       }
       // ... rest of original function
   }
   ```

3. **Auto-Patch Script** (`gemini-auto-patch.js`):
   ```javascript
   import fs from 'fs';
   import path from 'path';
   
   // Locate and patch downloadRipGrep.js
   const ripgrepFile = path.join(GEMINI_DIR, 'node_modules', '@joshua.litt', 'get-ripgrep', 'dist', 'downloadRipGRep.js');
   
   // Apply patches if not already applied
   if (!fs.existsSync(ripgrepFile)) process.exit(0);
   let c = fs.readFileSync(ripgrepFile, 'utf-8');
   if (c.includes('system-installed') || c.includes("case 'android'")) process.exit(0);
   
   // Apply platform recognition patch
   c = c.replace(/default:\n\s*throw new VError\('Unknown platform: ' \+ platform\);\n\s*}/, 
                "case 'android':\n            console.info('Using system ripgrep from PATH on Android');\n            return 'system-installed';\n        default:\n            console.warn('Unknown platform: ' + platform + ' — falling back to system-installed');\n            return 'system-installed';\n    }");
   
   // Apply early return patch
   c = c.replace('export const downloadRipGrep = async (overrideBinPath) => {',
                'export const downloadRipGrep = async (overrideBinPath) => {\n    const target = getTarget();\n    if (target === \'system-installed\') {\n        console.info(\'Skipping ripgrep download, using rg from PATH\');\n        return;\n    }\n');
   
   fs.writeFileSync(ripgrepFile, c, 'utf-8');
   console.log('[GeminiPatch] ✅ Applied');
   ```

### Qwen CLI Patching System

#### Approach
Instead of patching existing files, Qwen uses a wrapper approach:

1. **Wrapper Creation** (`qwen-rg-wrapper.js`):
   ```javascript
   // qwen-rg-wrapper.js (auto-created)
   import { spawn } from 'child_process';
   import { existsSync } from 'fs';
   const rgCmd = 'rg';
   export function runRipgrep(args = [], options = {}) {
     return spawn(rgCmd, args, { stdio: 'inherit', ...options });
   }
   ```

2. **Index Injection**:
   ```javascript
   import { runRipgrep } from "../../qwen-rg-wrapper.js";
   global.runRipgrep = runRipgrep;
   import './src/gemini.js';
   ```

3. **Auto-Patch Script** (`qwen-auto-patch.js`):
   ```javascript
   import fs from 'fs';
   import path from 'path';
   
   const indexFile = path.join(QWEN_DIR, 'dist', 'index.js');
   if (!fs.existsSync(indexFile)) process.exit(0);
   let c = fs.readFileSync(indexFile, 'utf-8');
   if (c.includes('qwen-rg-wrapper')) process.exit(0);
   
   c = c.replace("import './src/gemini.js';", 
                `import { runRipgrep } from "../../qwen-rg-wrapper.js";
   global.runRipgrep = runRipgrep;
   import './src/gemini.js';`);
   
   fs.writeFileSync(indexFile, c, 'utf-8');
   console.log('[QwenPatch] ✅ Applied');
   ```

## Auto-Patching Mechanism

### Implementation

1. **Postinstall Hooks**:
   The scripts add themselves as postinstall hooks in package.json:
   ```json
   {
     "scripts": {
       "postinstall": "node /data/data/com.termux/files/home/gemini-auto-patch.js"
     }
   }
   ```

2. **Idempotent Design**:
   All patches check if they've already been applied before making changes:
   ```javascript
   if (c.includes('system-installed') || c.includes("case 'android'")) process.exit(0);
   ```

3. **Survival Strategy**:
   - Patches are applied during installation
   - Auto-patch scripts are triggered after every npm install/update
   - Files are backed up with .bak extension before modification

## Configuration System

### File Location
`~/.termux_cli_manager/config.json`

### Structure
```json
{
  "last_gemini_version": "0.5.5",
  "last_qwen_version": "0.0.12",
  "ripgrep_method": "system",
  "auto_patch_enabled": true
}
```

### Usage
```python
def load_config():
    """Load configuration from file"""
    if CONFIG_FILE.exists():
        try:
            with open(CONFIG_FILE, 'r') as f:
                return json.load(f)
        except Exception as e:
            echo(f"[warn] Failed to load config: {e}", "yellow")
            return {}
    return {}

def save_config(config):
    """Save configuration to file"""
    try:
        CONFIG_DIR.mkdir(exist_ok=True)
        with open(CONFIG_FILE, 'w') as f:
            json.dump(config, f, indent=2)
        return True
    except Exception as e:
        echo(f"[error] Failed to save config: {e}", "red")
        return False
```

## Logging Framework

### File Location
`~/.termux_cli_manager/manager.log`

### Implementation
```python
def setup_logging(verbose=False):
    """Setup logging to file and console"""
    CONFIG_DIR.mkdir(exist_ok=True)
    
    level = logging.DEBUG if verbose else logging.INFO
    logging.basicConfig(
        level=level,
        format="%(asctime)s [%(levelname)s] %(message)s",
        handlers=[
            logging.FileHandler(LOG_FILE)
        ]
    )

def echo(s="", color=None):
    """Print with optional color and log to file"""
    # ... color handling ...
    print(s)
    # Also log to file
    logging.info(s)
```

## Error Handling and Recovery

### Installation Failures
```python
try:
    npm_install_global(GEMINI_PKG, version)
    install_success = True
except Exception as e:
    echo(f"[warn] npm install failed: {e}", "yellow")
    echo("[info] Retrying with --ignore-scripts flag...", "blue")
    try:
        npm_install_global(GEMINI_PKG, version, ignore_scripts=True)
        install_success = True
    except Exception as e2:
        echo(f"[error] npm install failed even with --ignore-scripts: {e2}", "red")
        return False
```

### Rollback System
```python
def rollback_gemini_patches():
    """Rollback all Gemini patches"""
    echo("Rolling back Gemini patches...", "blue")
    
    # Restore original downloadRipGrep.js from backup if exists
    for candidate in GEMINI_RIPGREP_CANDIDATES:
        bak_file = candidate.with_suffix(candidate.suffix + ".bak")
        if bak_file.exists():
            shutil.copy2(bak_file, candidate)
            echo(f"[rollback] Restored {candidate} from backup", "green")
    
    # Remove auto-patch script
    if GEMINI_AUTOPATCH.exists():
        GEMINI_AUTOPATCH.unlink()
        echo(f"[rollback] Removed {GEMINI_AUTOPATCH}", "green")
    
    # Remove postinstall hook
    remove_postinstall_hook(GEMINI_DIR, GEMINI_AUTOPATCH)
    
    echo("[ok] Gemini rollback completed", "green")
```

## Dependency Management

### Checking Dependencies
```python
def check_dependencies():
    """Check if required dependencies are installed"""
    deps = ["node", "npm", "python3"]
    missing = []
    
    for dep in deps:
        if not shutil.which(dep):
            missing.append(dep)
    
    if missing:
        echo(f"[warn] Missing dependencies: {', '.join(missing)}", "yellow")
        # ... installation prompt ...
```

### Automatic Installation
```python
def ensure_system_ripgrep(auto_install=True):
    """Ensure ripgrep is installed via pkg"""
    rg = shutil.which("rg")
    if rg:
        echo(f"[ok] ripgrep found at {rg}", "green")
        return True
    echo("[warn] ripgrep not found in PATH.", "yellow")
    if not auto_install:
        return False
    ans = input("Install ripgrep via `pkg install ripgrep` now? [Y/n]: ").strip().lower() or "y"
    if ans.startswith("y"):
        try:
            run("pkg update -y", check=False)
            run("pkg install -y ripgrep", check=True)
        except Exception as e:
            echo(f"[error] Installing ripgrep failed: {e}", "red")
            return False
        return bool(shutil.which("rg"))
```

## Version Management

### Fetching Available Versions
```python
def fetch_available_versions(pkg_name):
    """Fetch available versions from npm registry"""
    try:
        result = run(f"npm view {pkg_name} versions --json", capture=True, check=True)
        versions = json.loads(result.stdout)
        if isinstance(versions, list):
            return versions[::-1]  # Return latest first
        else:
            return [str(versions)]
    except Exception as e:
        logging.warning(f"Failed to fetch versions for {pkg_name}: {e}")
        return []
```

### Interactive Selection
```python
def select_version(pkg_name, current_version=None):
    """Interactive version selection"""
    echo(f"Fetching available versions for {pkg_name}...", "blue")
    versions = fetch_available_versions(pkg_name)
    
    # ... display versions ...
    
    choice = input(f"\nSelect version (1-{min(10, len(versions))}) or press Enter for latest: ").strip()
    
    # ... process choice ...
```

## Security Considerations

### File Permissions
- All created files use default secure permissions
- Backup files preserve original permissions
- Executable scripts are set with appropriate permissions

### Path Validation
- All file operations use Path objects for safety
- Critical paths are defined as constants
- No user input is directly used in file operations without validation

## Performance Optimizations

### Caching
- Version information is fetched only when needed
- Configuration is loaded once per session
- File existence checks are minimized

### Idempotent Operations
- All patching operations check if already applied
- Installation checks if already installed
- Backup operations check if backup already exists

## Testing and Validation

### Verification Functions
```python
def verify_gemini():
    """Verify Gemini installation"""
    echo("Verifying Gemini installation...", "blue")
    try:
        result = run("gemini --version", capture=True)
        if result.returncode == 0:
            echo(f"[ok] Gemini version: {result.stdout.strip()}", "green")
            return True
        else:
            echo(f"[error] Gemini verification failed: {result.stderr}", "red")
            return False
    except Exception as e:
        echo(f"[error] Gemini verification failed: {e}", "red")
        return False
```

## Extensibility

### Adding New CLI Tools
To add support for new CLI tools:

1. Define constants for package name and paths
2. Create specific patching functions
3. Add menu options and CLI flags
4. Implement verification functions
5. Add rollback functions

### Plugin Architecture
The modular design allows for easy extension:

- Each CLI tool has its own section of functions
- Patching logic is isolated per tool
- Configuration is tool-agnostic
- Logging is centralized