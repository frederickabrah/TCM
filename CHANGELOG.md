# Changelog

## [1.0.0] - 2025-10-01

### Fixed
- **Variable ordering**: Fixed variable-order issue where `GEMINI_AUTOPATCH = CONFIG_DIR / "gemini-auto-patch.js"` was defined before `CONFIG_DIR` was defined (cited in fileciteturn2file5)
- **Syntax corruption**: Fixed places where tokens merged producing invalid Python syntax (cited in fileciteturn2file18)
- **String escaping**: Fixed broken string escaping in JavaScript template strings embedded as Python strings (cited in fileciteturn2file18 fileciteturn2file7)
- **Duplicate functions**: Consolidated multiple versions of the same functions to single, well-tested implementations (cited in fileciteturn2file16 fileciteturn2file5)
- **Postinstall merging**: Fixed inconsistent API usage by keeping one clear function for merging and using JSON parsing instead of naive string replace (cited in fileciteturn2file13)
- **Autopatch logic**: Completed incomplete autopatch/wrapper write logic ensuring generated JS files run without syntax errors (cited in fileciteturn2file10)
- **Robust patching**: Replaced fragile string pattern matching with robust sequence using safe regex with escapes (cited in fileciteturn2file18)
- **Dry-run support**: Fixed incomplete dry-run support & inconsistent parameter passing (cited in requirements)
- **Command execution**: Improved security by preferring `subprocess.run([...], shell=False)` with argument lists and sanitizing inputs
- **Build flow**: Hardened the build ripgrep flow with proper detection, temp dir usage, and fail-safe rollback
- **Verification**: Added robust verification steps after patching to ensure expected output

### Added
- **Idempotence**: Every operation now checks if it's already applied and skips if so, using `// patched-by-termux_cli_manager` markers
- **Dry-run with diffs**: `--dry-run` now simulates everything and shows unified diffs using Python's difflib
- **Logging**: Implemented RotatingFileHandler with DEBUG mode and structured logs
- **Test suite**: Added comprehensive test suite including syntax, dry-run, and idempotence tests