#!/usr/bin/env python3
"""Generate HPKBUILD from template based on source analysis.

Usage:
    python3 generate-hpkbuild.py \\
        --pkgname libwebsockets \\
        --pkgver 4.3.3 \\
        --source "https://github.com/warmcat/libwebsockets/archive/refs/tags/v4.3.3.tar.gz" \\
        --upstream-url "https://github.com/warmcat/libwebsockets" \\
        --license MIT \\
        --build-system cmake \\
        --depends openssl \\
        --cmake-options "BUILD_SHARED_LIBS=OFF" "LWS_WITH_SSL=ON"
"""

import sys
import json
import argparse
from pathlib import Path


def load_template(template_name: str, template_dir: Path) -> str:
    template_path = template_dir / template_name
    if not template_path.exists():
        print(f"Template not found: {template_path}", file=sys.stderr)
        sys.exit(1)
    return template_path.read_text()


def generate_hpkbuild(
    pkgname: str,
    pkgver: str,
    source_url: str,
    upstream_url: str,
    license_spdx: str,
    build_system: str,
    pkgdesc: str = "",
    depends: list = None,
    cmake_options: list = None,
    configure_options: str = "",
    archs: list = None,
    has_patch: bool = False,
    patch_name: str = "",
    contributor: str = "oh-tpc-agent",
) -> str:
    script_dir = Path(__file__).parent
    template_dir = script_dir.parent / "templates"

    template_map = {
        "cmake": "hpkbuild-cmake.sh",
        "make": "hpkbuild-make.sh",
        "autotools": "hpkbuild-make.sh",
    }

    template_name = template_map.get(build_system)
    if not template_name:
        print(f"Unsupported build system: {build_system}", file=sys.stderr)
        sys.exit(1)

    template = load_template(template_name, template_dir)

    archs = archs or ["armeabi-v7a", "arm64-v8a", "x86_64"]
    depends = depends or []
    cmake_options = cmake_options or []

    builddir = f"{pkgname}-{pkgver}"
    packagename = f"{builddir}.tar.gz"

    if not pkgdesc:
        pkgdesc = f"{pkgname} - adapted for OpenHarmony"

    archs_bash = " ".join(f'"{a}"' for a in archs)
    depends_bash = " ".join(f'"{d}"' for d in depends)
    license_bash = f'"{license_spdx}"'

    cmake_opts_str = " ".join(f"-D{o}" for o in cmake_options) if cmake_options else ""

    if has_patch and patch_name:
        patch_section = f"patchflag=true"
        patch_apply = f"""if $patchflag; then
        cd $builddir
        patch -p1 < ../{patch_name}
        cd "$OLDPWD"
        patchflag=false
    fi"""
    else:
        patch_section = ""
        patch_apply = "true"

    result = template
    replacements = {
        "{{pkgname}}": pkgname,
        "{{pkgver}}": pkgver,
        "{{source_url}}": source_url,
        "{{upstream_url}}": upstream_url,
        "{{license_bash}}": license_bash,
        "{{archs_bash}}": archs_bash,
        "{{depends_bash}}": depends_bash,
        "{{pkgdesc}}": pkgdesc,
        "{{builddir}}": builddir,
        "{{packagename}}": packagename,
        "{{cmake_options}}": cmake_opts_str,
        "{{configure_options}}": configure_options,
        "{{contributor}}": contributor,
        "{{patch_section}}": patch_section,
        "{{patch_apply}}": patch_apply,
    }

    for placeholder, value in replacements.items():
        result = result.replace(placeholder, value)

    return result


def main():
    parser = argparse.ArgumentParser(description="Generate HPKBUILD from template")
    parser.add_argument("--pkgname", required=True, help="Package name")
    parser.add_argument("--pkgver", required=True, help="Package version")
    parser.add_argument("--source", required=True, help="Source tarball URL")
    parser.add_argument("--upstream-url", required=True, help="Upstream repository URL")
    parser.add_argument("--license", required=True, help="SPDX license identifier")
    parser.add_argument(
        "--build-system", required=True, choices=["cmake", "make", "autotools"]
    )
    parser.add_argument("--pkgdesc", default="", help="Package description")
    parser.add_argument("--depends", nargs="*", default=[], help="Lycium dependencies")
    parser.add_argument(
        "--cmake-options",
        nargs="*",
        default=[],
        help="CMake options (without -D prefix)",
    )
    parser.add_argument("--configure-options", default="", help="Configure options")
    parser.add_argument(
        "--archs", nargs="*", default=["armeabi-v7a", "arm64-v8a", "x86_64"]
    )
    parser.add_argument(
        "--has-patch", action="store_true", help="Include patch section"
    )
    parser.add_argument("--patch-name", default="", help="Patch filename")
    parser.add_argument(
        "--contributor", default="oh-tpc-agent", help="Contributor name"
    )
    parser.add_argument(
        "--output", default=None, help="Output file path (default: stdout)"
    )

    args = parser.parse_args()

    output = generate_hpkbuild(
        pkgname=args.pkgname,
        pkgver=args.pkgver,
        source_url=args.source,
        upstream_url=args.upstream_url,
        license_spdx=args.license,
        build_system=args.build_system,
        pkgdesc=args.pkgdesc,
        depends=args.depends,
        cmake_options=args.cmake_options,
        configure_options=args.configure_options,
        archs=args.archs,
        has_patch=args.has_patch,
        patch_name=args.patch_name,
        contributor=args.contributor,
    )

    if args.output:
        Path(args.output).write_text(output)
        print(f"HPKBUILD written to {args.output}")
    else:
        print(output)


if __name__ == "__main__":
    main()
