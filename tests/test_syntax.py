"""
Test file compilation of termux_cli_manager_fixed.py
"""
import pytest
import subprocess
import sys
from pathlib import Path

def test_syntax():
    """Test that the script compiles without syntax errors"""
    result = subprocess.run([sys.executable, "-m", "py_compile", 
                            str(Path(__file__).parent.parent / "termux_cli_manager_fixed.py")])
    assert result.returncode == 0, "termux_cli_manager_fixed.py does not compile"