# =============================================================================
# shared.py
# Shared utilities
# =============================================================================
import sys
import os

_PREFIX = "[sisyphus]"

def fatal(msg: str) -> None:
    print(f"\033[31m{_PREFIX} FATAL: {msg}\033[0m", file=sys.stderr, flush=True)
    sys.exit(1)

def warn(msg: str) -> None:
    print(f"\033[33m{_PREFIX} WARN: {msg}\033[0m", flush=True)

def log(msg: str) -> None:
    print(f"\033[34m{_PREFIX} INFO: {msg}\033[0m", flush=True)

def load_dotenv(dotenv_path=".env"):
    """Reads a .env file and sets environment variables.
    
    Raises FileNotFoundError if the file does not exist.
    """
    if not os.path.exists(dotenv_path):
        raise FileNotFoundError(f"Configuration file not found at: {os.path.abspath(dotenv_path)}")
        
    with open(dotenv_path, "r") as file:
        for line in file:
            line = line.strip()
            
            # Skip empty lines and comments
            if not line or line.startswith("#"):
                continue
                
            if "=" in line:
                key, value = line.split("=", 1)
                key = key.strip()
                value = value.strip()
                
                # Strip surrounding quotes
                if (value.startswith('"') and value.endswith('"')) or \
                   (value.startswith("'") and value.endswith("'")):
                    value = value[1:-1]
                
                os.environ[key] = value
              
