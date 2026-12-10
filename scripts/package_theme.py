#!/usr/bin/env python3
"""Multi-theme validator and .ndtheme packager driven by ninebot-themes.json.

Also keeps root theme.json synced to the first theme in ninebot-themes.json
(matching NinebotDash-Theme-EVA) so both root Git imports and subpath imports work.

Usage:
  python3 scripts/package_theme.py              # Validate & package all themes in ninebot-themes.json
  python3 scripts/package_theme.py goku         # Validate & package only themes/goku
  python3 scripts/package_theme.py themes/goku  # Also accepts relative path
"""

from __future__ import annotations

import json
import shutil
import struct
import subprocess
import sys
import zipfile
from pathlib import Path
from typing import Tuple

ROOT = Path(__file__).resolve().parent.parent
INDEX_PATH = ROOT / "ninebot-themes.json"
ROOT_MANIFEST_PATH = ROOT / "theme.json"
DIST_DIR = ROOT / "dist"
RGBA_BUDGET_BYTES = 24 * 1024 * 1024


def image_dimensions(path: Path) -> Tuple[int, int]:
    """Read PNG or JPEG dimensions using only the Python standard library."""
    data = path.read_bytes()
    if data[:8] == b"\x89PNG\r\n\x1a\n":
        w, h = struct.unpack(">II", data[16:24])
        return int(w), int(h)
    if data[:2] == b"\xff\xd8":
        i = 2
        n = len(data)
        while i < n:
            if data[i] != 0xFF:
                i += 1
                continue
            while i < n and data[i] == 0xFF:
                i += 1
            if i >= n:
                break
            marker = data[i]
            i += 1
            if marker in (0xD8, 0xD9):
                continue
            if i + 2 > n:
                break
            seg_len = struct.unpack(">H", data[i : i + 2])[0]
            if marker in (0xC0, 0xC1, 0xC2, 0xC3, 0xC5, 0xC6, 0xC7, 0xC9, 0xCA, 0xCB, 0xCD, 0xCE, 0xCF):
                h, w = struct.unpack(">HH", data[i + 3 : i + 7])
                return int(w), int(h)
            i += seg_len
    raise ValueError(f"Unsupported image format: {path}")


def check_swift_syntax(entry_file: Path) -> None:
    swiftc = shutil.which("swiftc")
    if not swiftc:
        return
    res = subprocess.run([swiftc, "-parse", str(entry_file)], capture_output=True, text=True)
    if res.returncode != 0:
        raise SystemExit(f"[ERROR] Swift syntax check failed for {entry_file}:\n{res.stderr}")


def sync_root_manifest(first_rel_dir: str) -> None:
    theme_dir = (ROOT / first_rel_dir).resolve()
    manifest = json.loads((theme_dir / "theme.json").read_text(encoding="utf-8"))
    prefix = first_rel_dir.strip("/") + "/"
    root_manifest = {
        **manifest,
        "entryFile": prefix + manifest["entryFile"],
        "preview": prefix + manifest["preview"],
        "assets": [prefix + p for p in manifest.get("assets", [])],
    }
    ROOT_MANIFEST_PATH.write_text(
        json.dumps(root_manifest, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    print(f"[SYNC] Updated root theme.json -> {first_rel_dir}")


def validate_and_package_theme(rel_dir: str) -> Path:
    theme_dir = (ROOT / rel_dir).resolve()
    manifest_path = theme_dir / "theme.json"
    if not manifest_path.is_file():
        raise SystemExit(f"[ERROR] Missing theme.json in {rel_dir}")

    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    theme_id = manifest["id"]
    entry_file = theme_dir / manifest["entryFile"]
    if not entry_file.is_file():
        raise SystemExit(f"[ERROR] [{theme_id}] Missing entryFile: {entry_file}")

    check_swift_syntax(entry_file)

    preview = theme_dir / manifest["preview"]
    if not preview.is_file():
        raise SystemExit(f"[ERROR] [{theme_id}] Missing preview: {preview}")

    total_rgba = 0
    files_to_pack: list[tuple[Path, str]] = [
        (manifest_path, "theme.json"),
        (entry_file, manifest["entryFile"]),
        (preview, manifest["preview"]),
    ]

    pw, ph = image_dimensions(preview)
    total_rgba += pw * ph * 4

    for rel in manifest.get("assets", []):
        asset_path = theme_dir / rel
        if not asset_path.is_file():
            raise SystemExit(f"[ERROR] [{theme_id}] Missing asset: {asset_path}")
        w, h = image_dimensions(asset_path)
        total_rgba += w * h * 4
        files_to_pack.append((asset_path, rel))

    mib = total_rgba / (1024 * 1024)
    print(f"[CHECK] [{theme_id}] Decoded RGBA memory: {mib:.2f} MiB / 24.00 MiB")
    if total_rgba > RGBA_BUDGET_BYTES:
        raise SystemExit(f"[ERROR] [{theme_id}] Asset RGBA memory ({mib:.2f} MiB) exceeds 24 MiB limit!")

    DIST_DIR.mkdir(parents=True, exist_ok=True)
    out_path = DIST_DIR / f"{manifest['name']}-{manifest['version']}.ndtheme"
    with zipfile.ZipFile(out_path, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for src, arcname in files_to_pack:
            zf.write(src, arcname=arcname)

    print(f"[OK] [{theme_id}] Packaged {out_path.relative_to(ROOT)} ({out_path.stat().st_size / 1024:.1f} KiB)")
    return out_path


def main() -> None:
    if not INDEX_PATH.is_file():
        raise SystemExit(f"[ERROR] Missing multi-theme index: {INDEX_PATH}")
    index = json.loads(INDEX_PATH.read_text(encoding="utf-8"))
    all_themes: list[str] = index.get("themes", [])
    if not all_themes:
        raise SystemExit("[ERROR] ninebot-themes.json has no entries under 'themes'")

    sync_root_manifest(all_themes[0])

    targets = all_themes
    if len(sys.argv) > 1:
        requested = set(sys.argv[1:])
        targets = [
            t for t in all_themes
            if t in requested or Path(t).name in requested
        ]
        if not targets:
            raise SystemExit(f"[ERROR] No matching themes found for {sorted(requested)} in {all_themes}")

    for rel_dir in targets:
        validate_and_package_theme(rel_dir)


if __name__ == "__main__":
    main()
