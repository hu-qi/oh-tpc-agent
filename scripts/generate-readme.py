#!/usr/bin/env python3
"""Generate README.md and README_zh.md from templates."""

import argparse
from pathlib import Path


def render_template(template_path: Path, **kwargs) -> str:
    template = template_path.read_text()
    for key, value in kwargs.items():
        template = template.replace(f"{{{{{key}}}}}", str(value))
    return template


def main():
    parser = argparse.ArgumentParser(description="Generate README.md and README_zh.md")
    parser.add_argument("--pkgname", required=True)
    parser.add_argument("--pkgver", required=True)
    parser.add_argument("--upstream-url", required=True)
    parser.add_argument("--license", required=True)
    parser.add_argument("--pkgdesc", default="")
    parser.add_argument("--depends", nargs="*", default=[])
    parser.add_argument(
        "--archs", nargs="*", default=["armeabi-v7a", "arm64-v8a", "x86_64"]
    )
    parser.add_argument(
        "--output-dir", default=".", help="Directory to write README files"
    )
    args = parser.parse_args()

    script_dir = Path(__file__).parent
    template_dir = script_dir.parent / "templates"
    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    archs_comma = "、".join(args.archs)
    depends_str = "、".join(args.depends) if args.depends else "无"

    kwargs = {
        "pkgname": args.pkgname,
        "pkgver": args.pkgver,
        "upstream_url": args.upstream_url,
        "license_spdx": args.license,
        "pkgdesc": args.pkgdesc or f"{args.pkgname} library",
        "archs_comma": archs_comma,
        "depends_str": depends_str,
    }

    for template_name, output_name in [
        ("README.md.tpl", "README.md"),
        ("README_zh.md.tpl", "README_zh.md"),
    ]:
        content = render_template(template_dir / template_name, **kwargs)
        (output_dir / output_name).write_text(content)
        print(f"Generated {output_dir / output_name}")


if __name__ == "__main__":
    main()
