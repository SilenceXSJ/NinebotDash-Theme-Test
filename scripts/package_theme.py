#!/usr/bin/env python3
"""Validate themes/goku and package dist/Goku-<version>.ndtheme for NinebotDash."""

from __future__ import annotations

import json
import struct
import zipfile
from pathlib import Path
from typing import Tuple

ROOT = Path(__file__).resolve().parent.parent
THEME_DIR = ROOT / "themes" / "goku"
MANIFEST_PATH = THEME_DIR / "theme.json"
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


def validate_and_package() -> Path:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    entry_file = THEME_DIR / manifest["entryFile"]
    if not entry_file.is_file():
        raise SystemExit(f"Missing entryFile: {entry_file}")

    preview = THEME_DIR / manifest["preview"]
    if not preview.is_file():
        raise SystemExit(f"Missing preview: {preview} (run scripts/slice_goku_sheet.py first)")

    total_rgba = 0
    files_to_pack: list[tuple[Path, str]] = [
        (MANIFEST_PATH, "theme.json"),
        (entry_file, manifest["entryFile"]),
        (preview, manifest["preview"]),
    ]

    pw, ph = image_dimensions(preview)
    total_rgba += pw * ph * 4

    for rel in manifest.get("assets", []):
        asset_path = THEME_DIR / rel
        if not asset_path.is_file():
            raise SystemExit(f"Missing asset: {asset_path} (run scripts/slice_goku_sheet.py first)")
        w, h = image_dimensions(asset_path)
        total_rgba += w * h * 4
        files_to_pack.append((asset_path, rel))

    mib = total_rgba / (1024 * 1024)
    print(f"[CHECK] Total decoded RGBA memory: {mib:.2f} MiB / 24.00 MiB")
    if total_rgba > RGBA_BUDGET_BYTES:
        raise SystemExit(f"Asset RGBA memory ({mib:.2f} MiB) exceeds NinebotDash 24 MiB limit!")

    DIST_DIR.mkdir(parents=True, exist_ok=True)
    out_path = DIST_DIR / f"{manifest['name']}-{manifest['version']}.ndtheme"
    with zipfile.ZipFile(out_path, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for src, arcname in files_to_pack:
            zf.write(src, arcname=arcname)

    print(f"[OK] Packaged {out_path.relative_to(ROOT)} ({out_path.stat().st_size / 1024:.1f} KiB)")
    return out_path


if __name__ == "__main__":
    validate_and_package()
