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
from shared import *
from pathlib import Path

if len(sys.argv) < 3:
    print(f"Usage: vitis -s {sys.argv[0]} <platform_workspace>", file=sys.stderr, flush=True)
    sys.exit(1)

script_dir = os.path.dirname(os.path.abspath(__file__))
load_dotenv(f"{script_dir}/../../.env")

# workspace and platform are assumed to have the same name
XSA       = Path(sys.argv[1]).resolve()
WORKSPACE = Path(sys.argv[2]).resolve()
PLATFORM  = WORKSPACE.name

# panics if unable to get env var
CPU          = os.environ["CPU"]
OS_NAME      = os.environ["OS"]
DOMAIN       = os.environ["DOMAIN"]

if not XSA.exists():
    fatal(f"XSA not found at {XSA}")

WORKSPACE.mkdir(parents=True, exist_ok=True)
client = vitis.create_client()
client.set_workspace(WORKSPACE)

try:
    log(f"Creating platform '{PLATFORM}' (cpu={CPU}, os={OS_NAME})")
    client.create_platform_component(
        name=PLATFORM,
        hw_design=str(XSA),
        os=OS_NAME,
        cpu=CPU,
        domain_name=DOMAIN,
    )

    platform = client.get_component(name=PLATFORM)
    bsp = platform.get_domain(name=DOMAIN)
    log("Configuring BSP libraries")
    bsp.set_lib("xilffs")
    bsp.set_config("lib", "XILFFS_use_lfn", "1", lib_name="xilffs")
    # bsp.set_config("lib", "use_find", "1", lib_name="xilffs")
    log("Platform created successfully")
finally:
    vitis.dispose()
