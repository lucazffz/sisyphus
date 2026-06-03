# =============================================================================
# create_platform.py
# Creates the Vitis platform component and configures BSP libraries.
#
# Usage:
#   vitis -s scripts/create_platform.py <xsa_path> <platform_workspace>
# =============================================================================
import vitis
import os
import sys
from pathlib import Path

if len(sys.argv) < 3:
    print(f"Usage: vitis -s {sys.argv[0]} <xsa_path> <platform_workspace>", file=sys.stderr, flush=True)
    sys.exit(1)

# workspace and platform are assumed to have the same name
XSA       = Path(sys.argv[1]).resolve()
WORKSPACE = Path(sys.argv[2]).resolve()
PLATFORM  = WORKSPACE.name
CPU          = os.environ.get("CPU", "ps7_cortexa9_0")
OS_NAME      = os.environ.get("OS", "standalone")
DOMAIN       = os.environ.get("DOMAIN", "standalone_domain")

if not XSA.exists():
    print(f"[ERROR] XSA not found at {XSA}", file=sys.stderr, flush=True)
    sys.exit(1)

WORKSPACE.mkdir(parents=True, exist_ok=True)
client = vitis.create_client()
client.set_workspace(WORKSPACE)

try:
    client.create_platform_component(
        name=PLATFORM,
        hw_design=str(XSA),
        os=OS_NAME,
        cpu=CPU,
        domain_name=DOMAIN,
    )

    platform = client.get_component(name=PLATFORM)
    bsp = platform.get_domain(name=DOMAIN)
    bsp.set_lib("xilffs")
    bsp.set_config("lib", "XILFFS_use_lfn", "1", lib_name="xilffs")
    # bsp.set_config("lib", "use_find", "1", lib_name="xilffs")
finally:
    vitis.dispose()
