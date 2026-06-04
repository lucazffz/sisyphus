# =============================================================================
# build_platform.py
# Builds the Vitis platform component.
#
# Usage:
#   vitis -s scripts/build_platform.py <platform_workspace>
# =============================================================================
import vitis
import sys
from shared import *
from pathlib import Path

if len(sys.argv) < 2:
    print(f"Usage: vitis -s {sys.argv[0]} <platform_workspace>", file=sys.stderr, flush=True)
    sys.exit(1)

# workspace and platform are assumed to have the same name
WORKSPACE = Path(sys.argv[1]).resolve()
PLATFORM  = WORKSPACE.name

WORKSPACE.mkdir(parents=True, exist_ok=True)
client = vitis.create_client()
client.set_workspace(WORKSPACE)

try:
    log(f"Building platform '{PLATFORM}'")
    platform = client.get_component(name=PLATFORM)
    platform.build()
    log("Platform built successfully")
finally:
    vitis.dispose()
