#!/usr/bin/env python3
"""Slice a 4x2 Son Goku 8-form sprite sheet into NinebotDash transparent PNG assets.

Usage:
    python3 scripts/slice_goku_sheet.py /path/to/goku_4x2_sheet.jpg
    python3 scripts/slice_goku_sheet.py --placeholder
"""

from __future__ import annotations

import argparse
import math
import struct
import subprocess
import zlib
from pathlib import Path
from typing import Tuple

ROOT = Path(__file__).resolve().parent.parent
THEME_DIR = ROOT / "themes" / "goku"
ASSETS_DIR = THEME_DIR / "assets"
PREVIEW_PATH = THEME_DIR / "preview.jpg"

TARGET_SIZE: Tuple[int, int] = (600, 720)  # 8 * 600 * 720 * 4 ~= 13.8 MiB (< 24 MiB limit)
PREVIEW_SIZE: Tuple[int, int] = (960, 540)

STAGES = [
    ("goku_stage_1.png", "KID", (56, 189, 248), (250, 204, 21)),
    ("goku_stage_2.png", "BASE", (34, 197, 94), (134, 239, 172)),
    ("goku_stage_3.png", "SSJ1", (250, 204, 21), (254, 240, 138)),
    ("goku_stage_4.png", "SSJ2", (234, 179, 8), (96, 165, 250)),
    ("goku_stage_5.png", "SSJ3", (249, 115, 22), (253, 224, 71)),
    ("goku_stage_6.png", "SSG", (220, 38, 38), (251, 113, 133)),
    ("goku_stage_7.png", "SSB", (6, 182, 212), (56, 189, 248)),
    ("goku_stage_8.png", "UI", (226, 232, 240), (167, 139, 250)),
]


def _write_png_rgba(path: Path, width: int, height: int, rgba_bytes: bytes) -> None:
    """Write an RGBA PNG using only the Python standard library."""
    def chunk(tag: bytes, data: bytes) -> bytes:
        return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF)

    stride = width * 4
    raw = bytearray()
    for y in range(height):
        raw.append(0)
        raw.extend(rgba_bytes[y * stride : (y + 1) * stride])

    ihdr = struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0)
    png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", ihdr) + chunk(b"IDAT", zlib.compress(bytes(raw), 6)) + chunk(b"IEND", b"")
    path.write_bytes(png)


def generate_placeholders_stdlib() -> None:
    """Generate clean aura-glow placeholder PNGs + preview.jpg without requiring Pillow."""
    ASSETS_DIR.mkdir(parents=True, exist_ok=True)
    tw, th = TARGET_SIZE
    cx, cy = tw * 0.5, th * 0.52

    for idx, (filename, _code, primary, secondary) in enumerate(STAGES):
        buf = bytearray(tw * th * 4)
        pr, pg, pb = primary
        sr, sg, sb = secondary
        for y in range(th):
            dy = y - cy
            row_off = y * tw * 4
            for x in range(tw):
                dx = x - cx
                dist = math.hypot(dx, dy)
                r, g, b, a = 0, 0, 0, 0
                # Soft radial ki aura
                if dist < 240.0:
                    t = 1.0 - dist / 240.0
                    a = int(155 * t * t)
                    r, g, b = pr, pg, pb
                # Stylized martial silhouette (head + torso)
                head_d = math.hypot(dx, y - (cy - 125.0))
                if head_d < 54.0:
                    r, g, b, a = sr, sg, sb, 235
                elif y >= int(cy - 65) and y <= th - 18:
                    half_w = 56.0 + (y - (cy - 65.0)) * 0.16
                    if abs(dx) < half_w:
                        r, g, b, a = pr, pg, pb, 225
                # Stage tier horizontal energy bars on chest
                if abs(dx) < 38.0 and 0 <= (y - int(cy + 10)) < 8 * 14:
                    bar_idx = (y - int(cy + 10)) // 14
                    if (y - int(cy + 10)) % 14 < 7 and bar_idx <= idx:
                        r, g, b, a = 255, 255, 255, 245
                off = row_off + x * 4
                buf[off] = r
                buf[off + 1] = g
                buf[off + 2] = b
                buf[off + 3] = a

        out_path = ASSETS_DIR / filename
        _write_png_rgba(out_path, tw, th, bytes(buf))
        print(f"[PLACEHOLDER] {out_path.relative_to(ROOT)} ({tw}x{th})")

    # Build 960x540 preview PNG then convert to JPEG via macOS sips
    pw, ph = PREVIEW_SIZE
    pbuf = bytearray(pw * ph * 4)
    pcx, pcy = pw * 0.56, ph * 0.52
    for y in range(ph):
        row_off = y * pw * 4
        grid_y = (y % 32 == 0)
        for x in range(pw):
            dist = math.hypot(x - pcx, y - pcy)
            glow = max(0.0, 1.0 - dist / 280.0)
            r = int(6 + 18 * glow * glow)
            g = int(10 + 135 * glow * glow)
            b = int(18 + 195 * glow * glow)
            if grid_y or (x % 32 == 0):
                r = min(255, r + 10)
                g = min(255, g + 22)
                b = min(255, b + 34)
            off = row_off + x * 4
            pbuf[off] = r
            pbuf[off + 1] = g
            pbuf[off + 2] = b
            pbuf[off + 3] = 255

    tmp_png = THEME_DIR / ".preview_tmp.png"
    _write_png_rgba(tmp_png, pw, ph, bytes(pbuf))
    subprocess.run(
        ["sips", "-s", "format", "jpeg", "-s", "formatOptions", "88", str(tmp_png), "--out", str(PREVIEW_PATH)],
        check=True,
        stdout=subprocess.DEVNULL,
    )
    tmp_png.unlink(missing_ok=True)
    print(f"[PLACEHOLDER] {PREVIEW_PATH.relative_to(ROOT)} ({pw}x{ph})")


def slice_sheet(sheet_path: Path) -> None:
    try:
        from PIL import Image, ImageDraw, ImageFilter
    except ModuleNotFoundError as exc:
        raise SystemExit("Slicing a 4x2 image requires Pillow: pip install pillow") from exc

    ASSETS_DIR.mkdir(parents=True, exist_ok=True)
    sheet = Image.open(sheet_path).convert("RGB")
    sw, sh = sheet.size
    col_w = sw / 4.0
    row_h = sh / 2.0
    margin_x = col_w * 0.025
    margin_y = row_h * 0.025

    def remove_dark_backdrop(cell: Image.Image) -> Image.Image:
        rgba = cell.convert("RGBA")
        px = rgba.load()
        w, h = rgba.size
        corners = [px[2, 2][:3], px[w - 3, 2][:3], px[2, h - 3][:3], px[w - 3, h - 3][:3]]
        bg_luma = sum(max(c) for c in corners) / 4.0
        t_low = max(16, int(bg_luma + 6))
        t_high = max(58, t_low + 36)
        for y in range(h):
            for x in range(w):
                r, g, b, _ = px[x, y]
                peak = max(r, g, b)
                sat = peak - min(r, g, b)
                energy = peak + int(sat * 0.45)
                if energy <= t_low:
                    alpha = 0
                elif energy >= t_high:
                    alpha = 255
                else:
                    alpha = int(255 * (energy - t_low) / (t_high - t_low))
                px[x, y] = (r, g, b, alpha)
        alpha_band = rgba.getchannel("A").filter(ImageFilter.GaussianBlur(radius=0.8))
        rgba.putalpha(alpha_band)
        return rgba

    def fit_to_target(img: Image.Image) -> Image.Image:
        bbox = img.getbbox()
        if bbox:
            img = img.crop(bbox)
        tw, th = TARGET_SIZE
        pad_x = int(tw * 0.04)
        pad_top = int(th * 0.03)
        scale = min((tw - 2 * pad_x) / max(1, img.width), (th - pad_top) / max(1, img.height))
        nw = max(1, int(round(img.width * scale)))
        nh = max(1, int(round(img.height * scale)))
        resized = img.resize((nw, nh), Image.Resampling.LANCZOS)
        canvas = Image.new("RGBA", TARGET_SIZE, (0, 0, 0, 0))
        canvas.paste(resized, ((tw - nw) // 2, th - nh), resized)
        return canvas

    outputs = []
    for idx, (filename, _code, _p, _s) in enumerate(STAGES):
        row = idx // 4
        col = idx % 4
        box = (
            int(round(col * col_w + margin_x)),
            int(round(row * row_h + margin_y)),
            int(round((col + 1) * col_w - margin_x)),
            int(round((row + 1) * row_h - margin_y)),
        )
        fitted = fit_to_target(remove_dark_backdrop(sheet.crop(box)))
        out_path = ASSETS_DIR / filename
        fitted.save(out_path, "PNG", optimize=True)
        outputs.append(fitted)
        print(f"[OK] {out_path.relative_to(ROOT)} ({fitted.width}x{fitted.height})")

    bg = Image.new("RGBA", PREVIEW_SIZE, (6, 10, 18, 255))
    draw = ImageDraw.Draw(bg)
    w, h = PREVIEW_SIZE
    for x in range(0, w, 32):
        draw.line([(x, 0), (x, h)], fill=(18, 42, 66, 90), width=1)
    for y in range(0, h, 32):
        draw.line([(0, y), (w, y)], fill=(18, 42, 66, 90), width=1)
    hero = outputs[6]
    hero_h = int(h * 0.88)
    hero_w = int(hero.width * (hero_h / hero.height))
    hero_resized = hero.resize((hero_w, hero_h), Image.Resampling.LANCZOS)
    bg.paste(hero_resized, (int(w * 0.54 - hero_w * 0.5), h - hero_h), hero_resized)
    bg.convert("RGB").save(PREVIEW_PATH, "JPEG", quality=88, optimize=True)
    print(f"[OK] {PREVIEW_PATH.relative_to(ROOT)} ({w}x{h})")


def main() -> None:
    parser = argparse.ArgumentParser(description="Slice 4x2 Goku 8-form sprite sheet for NinebotDash.")
    parser.add_argument("sheet", nargs="?", type=Path, help="Path to 4x2 8-form sprite sheet image")
    parser.add_argument("--placeholder", action="store_true", help="Generate test placeholders without Pillow")
    args = parser.parse_args()

    if args.placeholder:
        generate_placeholders_stdlib()
    elif args.sheet:
        if not args.sheet.is_file():
            raise SystemExit(f"Sprite sheet not found: {args.sheet}")
        slice_sheet(args.sheet)
    else:
        parser.error("Provide a 4x2 sprite sheet path or pass --placeholder.")


if __name__ == "__main__":
    main()
