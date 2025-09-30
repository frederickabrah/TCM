"""
Test idempotence of patching functions
"""
import tempfile
import shutil
from pathlib import Path
from unittest.mock import patch, MagicMock

def test_idempotence():
    """Test that patching functions are idempotent"""
    # Create a temporary directory to work with
    with tempfile.TemporaryDirectory() as temp_dir:
        temp_path = Path(temp_dir)
        
        # Create a mock NPM structure
        gemini_dir = temp_path / "node_modules" / "@google" / "gemini-cli"
        gemini_dir.mkdir(parents=True)
        
        # Create a mock downloadRipGrep.js file
        ripgrep_file = gemini_dir / "node_modules" / "@joshua.litt" / "get-ripgrep" / "dist" / "downloadRipGrep.js"
        ripgrep_file.parent.mkdir(parents=True)
        
        original_content = '''export const getTarget = () => {
  const platform = os.platform();
  switch (platform) {
    case 'win32':
      return 'x86_64-pc-windows-msvc';
    case 'darwin':
      return 'x86_64-apple-darwin';
    case 'linux':
      return 'x86_64-unknown-linux-musl';
    default:
      throw new VError('Unknown platform: ' + platform);
  }
}

export const downloadRipGrep = async (overrideBinPath) => {
  // Download logic here
};
'''
        ripgrep_file.write_text(original_content)
        
        # Temporarily update the module path
        import sys
        original_path = sys.path[:]
        sys.path.insert(0, str(Path(__file__).parent.parent))
        
        try:
            # Import the module
            import termux_cli_manager_fixed as tcm
            
            # Patch the global paths temporarily
            original_gemini_dir = tcm.GEMINI_DIR
            tcm.GEMINI_DIR = gemini_dir
            tcm.GEMINI_RIPGREP_CANDIDATES = [ripgrep_file]
            
            # Test patching once
            result1 = tcm.patch_gemini_download_ripgrep(dry_run=False)
            
            # Read the patched content
            content_after_first_patch = ripgrep_file.read_text()
            
            # Verify it was patched
            assert "case 'android':" in content_after_first_patch
            assert "patched-by-termux_cli_manager" in content_after_first_patch
            
            # Test patching again (should be idempotent)
            result2 = tcm.patch_gemini_download_ripgrep(dry_run=False)
            
            # Read the content after second patch
            content_after_second_patch = ripgrep_file.read_text()
            
            # Verify content is the same (idempotent)
            assert content_after_first_patch == content_after_second_patch
            
            # Restore original paths
            tcm.GEMINI_DIR = original_gemini_dir
            
        finally:
            # Restore original path
            sys.path[:] = original_path