import vitis
import os
import sys
import shutil
from pathlib import Path

XSA = Path(os.environ.get("SISYPUS_XSA", "sisyphus.xsa")).resolve()
PLATFORM = os.environ.get("SISYPHUS_PLATFORM", "zed_platform")
BUILD = Path(os.environ.get("SISYPHUS_BUILD", "build")).resolve()
CPU = os.environ.get("SISYPHUS_CPU", "ps7_cortexa9_0")
OS_NAME = os.environ.get("SISYPHUS_OS_NAME", "standalone")
DOMAIN = os.environ.get("SISYPHUS_DOMAIN", "standalone_domain")
FORCE = os.environ.get("SISYPHUS_FORCE", "0") == "1"
TARGET = os.environ.get("SISYPHUS_TARGET", "create")

PLATFORM_DIR = BUILD / PLATFORM


def log(msg):
    print(f"[BUILD] {msg}", flush=True)


def die(msg):
    print(f"[ERROR] {msg}", file=sys.stderr, flush=True)
    sys.exit(1)


def platform_xpfm() -> Path:
    return BUILD / PLATFORM / "export" / PLATFORM / f"{PLATFORM}.xpfm"


def create_platform(client):
    clean_platform()

    log(f"Creating platform '{PLATFORM}' from {XSA}")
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
    log("Building platform...")
    platform = client.get_component(name=PLATFORM)
    platform.build()


def clean_platform():
    if PLATFORM_DIR.exists():
        shutil.rmtree(PLATFORM_DIR)
        log(f"Removed {PLATFORM}")


# def build_app(client):
#     xpfm = platform_xpfm()
#     if not xpfm.exists():
#         die(f"Platform export not found: {xpfm}")

#     app_dir = WORKSPACE / APP
#     if app_dir.exists():
#         shutil.rmtree(app_dir)

#     log(f"Creating app '{APP}'")
#     comp = client.create_app_component(
#         name=APP,
#         platform=str(xpfm),
#         domain=DOMAIN,
#         template="empty_application",
#     )

#     comp = client.get_component(name=APP)

#     # Import all .c and .h from src/
#     src_files = [f.name for f in SRC_DIR.glob("*.c")] + [
#         f.name for f in SRC_DIR.glob("*.h")
#     ]

#     if not src_files:
#         die(f"No source files found in {SRC_DIR}")

#     log(f"Importing sources: {src_files}")
#     comp.import_files(from_loc=str(SRC_DIR), files=src_files)

#     log("Building app...")
#     status = comp.build()


def main():
    if TARGET == "clean":
        clean_platform()
        return

    BUILD.mkdir(parents=True, exist_ok=True)

    client = vitis.create_client()
    client.set_workspace(path=str(BUILD))

    try:
        match TARGET:
            case "create":
                if not XSA.exists():
                    die(f"XSA not found: {XSA}")
                create_platform(client)
            case "build":
                build_platform(client)
    finally:
        vitis.dispose()

if __name__ == "__main__":
    main()
