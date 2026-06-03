# =============================================================================
# build_platform.py
# Builds the Vitis platform component.
# =============================================================================
import vitis
import sys
from pathlib import Path

if len(sys.argv) < 2:
    print(f"Usage: {sys.argv[0]} <platform workspace>", file=sys.stderr, flush=True)
    sys.exit(1)

# workspace and platform are assumed to have the same name
WORKSPACE = Path(sys.argv[1]).resolve()
PLATFORM  = WORKSPACE.name

WORKSPACE.mkdir(parents=True, exist_ok=True)
client = vitis.create_client()
client.set_workspace(WORKSPACE)

try:
    platform = client.get_component(name=PLATFORM)
    platform.build()
finally:
    vitis.dispose()
