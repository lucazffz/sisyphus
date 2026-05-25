import vitis
import os
import sys
import shutil
from pathlib import Path

XSA = Path(os.environ.get("SIS_XSA", "sisyphus.xsa")).resolve()
PLATFORM = os.environ.get("SIS_PLATFORM", "platform")
WORKSPACE = Path(os.environ.get("SIS_WORKSPACE", "build")).resolve()
CPU = os.environ.get("SIS_CPU", "ps7_cortexa9_0")
OS_NAME = os.environ.get("SIS_OS_NAME", "standalone")
DOMAIN = os.environ.get("SIS_DOMAIN", "standalone_domain")
FORCE = os.environ.get("SIS_FORCE", "0") == "1"
LOG = os.environ.get("SIS_LOG", "[Sisyphus]")

def log(msg):
    print(f"{LOG} {msg}", flush=True)

def platform_xpfm() -> Path:
    return WORKSPACE / PLATFORM / "export" / PLATFORM / f"{PLATFORM}.xpfm"


def create_platform(client):
    # Force .repo.yaml to be populated before platform creation.
    # On a fresh workspace, empyro create_bsp fails with "Couldnt find
    # the src directory for empty_application" because Vitis hasn't
    # written the repo index yet when it calls empyro internally.
    # xilinx_vitis = os.environ.get("XILINX_VITIS", "")
    # if xilinx_vitis:
    #     client.set_repo(path=f"{xilinx_vitis}/data/embeddedsw")

    platform = client.create_platform_component(
        name=PLATFORM,
        hw_design=str(XSA),
        os=OS_NAME,
        cpu=CPU,
        domain_name=DOMAIN,
    )

    # Configure BSP libraries on the domain
    platform = client.get_component(name=PLATFORM)
    bsp = platform.get_domain(name=DOMAIN)
    bsp.set_lib("xilffs")
    bsp.set_config("lib", "XILFFS_use_lfn", "1", lib_name="xilffs")
    # bsp.set_config("lib", "use_find", "1", lib_name="xilffs")


def build_platform(client):
    platform = client.get_component(name=PLATFORM)
    platform.build()


def main():
    WORKSPACE.mkdir(parents=True, exist_ok=True)
    client = vitis.create_client()
    client.set_workspace(WORKSPACE)

    try:
        match sys.argv[1]:
            case "create":
                if not XSA.exists():
                    print(f"[ERROR] XSA not found", file=sys.stderr, flush=True)
                    sys.exit(1)
                create_platform(client)
            case "build":
                build_platform(client)
    finally:
        vitis.dispose()


if __name__ == "__main__":
    main()
