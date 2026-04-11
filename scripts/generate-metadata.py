#!/usr/bin/env python3
"""Generate README.OPENSOURCE, hnp.json, and SHA512SUM."""

import json
import hashlib
import argparse
from pathlib import Path


def generate_readme_opensource(
    pkgname, license_spdx, pkgver, owner, upstream_url, pkgdesc
):
    data = {
        "Name": pkgname,
        "License": license_spdx,
        "License File": "LICENSE",
        "Version Number": pkgver,
        "Owner": owner,
        "Upstream URL": upstream_url,
        "Description": pkgdesc,
    }
    return json.dumps(data, ensure_ascii=False, indent=2)


def generate_hnp_json(pkgname, pkgver):
    data = {
        "type": "hnp-config",
        "name": pkgname,
        "version": pkgver,
        "install": {},
    }
    return json.dumps(data, ensure_ascii=False, indent=2)


def compute_sha512(url: str) -> str:
    import urllib.request
    import tempfile

    hasher = hashlib.sha512()
    try:
        with tempfile.NamedTemporaryFile(delete=True) as tmp:
            urllib.request.urlretrieve(url, tmp.name)
            with open(tmp.name, "rb") as f:
                for chunk in iter(lambda: f.read(8192), b""):
                    hasher.update(chunk)
    except Exception as e:
        print(f"Warning: Could not download {url}: {e}", file=__import__("sys").stderr)
        return ""
    return hasher.hexdigest()


def main():
    parser = argparse.ArgumentParser(description="Generate metadata files")
    parser.add_argument("--pkgname", required=True)
    parser.add_argument("--pkgver", required=True)
    parser.add_argument("--upstream-url", required=True)
    parser.add_argument("--license", required=True)
    parser.add_argument("--owner", default="oh-tpc-agent")
    parser.add_argument("--pkgdesc", default="")
    parser.add_argument(
        "--source-url", default="", help="Source tarball URL for SHA512"
    )
    parser.add_argument("--output-dir", default=".")
    parser.add_argument(
        "--skip-sha512", action="store_true", help="Skip SHA512 computation"
    )
    args = parser.parse_args()

    output_dir = Path(args.output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    readme_opensource = generate_readme_opensource(
        args.pkgname,
        args.license,
        args.pkgver,
        args.owner,
        args.upstream_url,
        args.pkgdesc or f"{args.pkgname} library",
    )
    (output_dir / "README.OPENSOURCE").write_text(readme_opensource + "\n")
    print(f"Generated {output_dir / 'README.OPENSOURCE'}")

    hnp = generate_hnp_json(args.pkgname, args.pkgver)
    (output_dir / "hnp.json").write_text(hnp + "\n")
    print(f"Generated {output_dir / 'hnp.json'}")

    if not args.skip_sha512 and args.source_url:
        sha = compute_sha512(args.source_url)
        if sha:
            (output_dir / "SHA512SUM").write_text(
                f"{sha}  {args.pkgname}-{args.pkgver}.tar.gz\n"
            )
            print(f"Generated {output_dir / 'SHA512SUM'}")
    else:
        (output_dir / "SHA512SUM").write_text("")
        print(
            f"Generated {output_dir / 'SHA512SUM'} (empty, --skip-sha512 or no source-url)"
        )


if __name__ == "__main__":
    main()
